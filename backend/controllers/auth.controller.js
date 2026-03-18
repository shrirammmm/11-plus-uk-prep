const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { validationResult } = require('express-validator');
const db = require('../db');

const SALT_ROUNDS = 12;

function signToken(payload) {
    return jwt.sign(payload, process.env.JWT_SECRET, {
        expiresIn: process.env.JWT_EXPIRES_IN || '7d',
    });
}

// ── POST /api/auth/register
exports.register = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const { email, password } = req.body;

        const existing = await db.query('SELECT id FROM parents WHERE email = $1', [email]);
        if (existing.rows.length > 0) {
            return res.status(409).json({ error: 'Email already registered' });
        }

        const password_hash = await bcrypt.hash(password, SALT_ROUNDS);
        const result = await db.query(
            `INSERT INTO parents (email, password_hash) VALUES ($1, $2) RETURNING id, email, role, created_at`,
            [email, password_hash]
        );
        const user = result.rows[0];

        // Auto-assign Free plan
        const freePlan = await db.query(`SELECT id FROM plans WHERE name = 'Free'`);
        if (freePlan.rows.length > 0) {
            await db.query(
                `INSERT INTO user_subscriptions (parent_id, plan_id, is_active) VALUES ($1, $2, TRUE)`,
                [user.id, freePlan.rows[0].id]
            );
        }

        const token = signToken({ id: user.id, role: user.role });
        return res.status(201).json({ token, user });
    } catch (err) { next(err); }
};

// ── POST /api/auth/login
exports.login = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const { email, password } = req.body;
        const result = await db.query(
            `SELECT id, email, password_hash, role FROM parents WHERE email = $1`,
            [email]
        );
        if (result.rows.length === 0) {
            return res.status(401).json({ error: 'Invalid credentials' });
        }

        const parent = result.rows[0];
        const valid = await bcrypt.compare(password, parent.password_hash);
        if (!valid) return res.status(401).json({ error: 'Invalid credentials' });

        const token = signToken({ id: parent.id, role: parent.role });
        return res.json({
            token,
            user: { id: parent.id, email: parent.email, role: parent.role },
        });
    } catch (err) { next(err); }
};

// ── POST /api/auth/student-login  (4-digit PIN)
exports.studentLogin = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const { studentId, pin } = req.body;

        const result = await db.query(
            `SELECT id, first_name, pin_hash FROM students WHERE id = $1`,
            [studentId]
        );
        if (result.rows.length === 0) {
            return res.status(404).json({ error: 'Student not found' });
        }

        const student = result.rows[0];
        if (!student.pin_hash) {
            return res.status(400).json({ error: 'PIN not set for this student. Ask your parent to set one.' });
        }

        const valid = await bcrypt.compare(String(pin), student.pin_hash);
        if (!valid) return res.status(401).json({ error: 'Incorrect PIN' });

        // Student-scoped JWT — cannot access parent endpoints
        const token = signToken({ id: student.id, role: 'student', studentId: student.id });
        return res.json({
            token,
            student: { id: student.id, firstName: student.first_name },
        });
    } catch (err) { next(err); }
};

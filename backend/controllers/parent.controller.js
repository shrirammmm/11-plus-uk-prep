const bcrypt = require('bcryptjs');
const { validationResult } = require('express-validator');
const db = require('../db');

const SALT_ROUNDS = 12;

// GET /api/parents/me
exports.getMe = async (req, res, next) => {
    try {
        const result = await db.query(
            `SELECT id, email, role, stripe_customer_id, created_at FROM parents WHERE id = $1`,
            [req.user.id]
        );
        if (!result.rows[0]) return res.status(404).json({ error: 'Parent not found' });
        res.json(result.rows[0]);
    } catch (err) { next(err); }
};

// GET /api/parents/students
exports.getStudents = async (req, res, next) => {
    try {
        const result = await db.query(
            `SELECT id, first_name, target_exam_year,
              CASE WHEN pin_hash IS NOT NULL THEN true ELSE false END AS has_pin,
              created_at
       FROM students WHERE parent_id = $1 ORDER BY created_at`,
            [req.user.id]
        );
        res.json(result.rows);
    } catch (err) { next(err); }
};

// POST /api/parents/students
exports.addStudent = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const { firstName, targetExamYear } = req.body;
        const result = await db.query(
            `INSERT INTO students (parent_id, first_name, target_exam_year)
       VALUES ($1, $2, $3) RETURNING id, first_name, target_exam_year, created_at`,
            [req.user.id, firstName, targetExamYear || null]
        );
        res.status(201).json(result.rows[0]);
    } catch (err) { next(err); }
};

// DELETE /api/parents/students/:studentId
exports.deleteStudent = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        // Verify the student belongs to this parent before deleting
        const check = await db.query(
            `SELECT id FROM students WHERE id = $1 AND parent_id = $2`,
            [req.params.studentId, req.user.id]
        );
        if (!check.rows[0]) return res.status(404).json({ error: 'Student not found' });

        await db.query(`DELETE FROM students WHERE id = $1`, [req.params.studentId]);
        res.status(204).send();
    } catch (err) { next(err); }
};

// POST /api/parents/students/:studentId/set-pin
exports.setStudentPin = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const { studentId } = req.params;
        const { pin } = req.body;

        // Verify ownership
        const check = await db.query(
            `SELECT id FROM students WHERE id = $1 AND parent_id = $2`,
            [studentId, req.user.id]
        );
        if (!check.rows[0]) return res.status(404).json({ error: 'Student not found' });

        const pin_hash = await bcrypt.hash(String(pin), SALT_ROUNDS);
        await db.query(
            `UPDATE students SET pin_hash = $1, pin_set_at = NOW() WHERE id = $2`,
            [pin_hash, studentId]
        );

        res.json({ message: 'PIN set successfully' });
    } catch (err) { next(err); }
};

// GET /api/parents/subscription
exports.getSubscription = async (req, res, next) => {
    try {
        const result = await db.query(
            `SELECT us.id, us.plan_id, us.is_active, us.start_date, us.end_date,
              p.name AS plan_name, p.price, p.access_level
       FROM user_subscriptions us
       JOIN plans p ON p.id = us.plan_id
       WHERE us.parent_id = $1
       ORDER BY us.created_at DESC
       LIMIT 1`,
            [req.user.id]
        );
        res.json(result.rows[0] || null);
    } catch (err) { next(err); }
};

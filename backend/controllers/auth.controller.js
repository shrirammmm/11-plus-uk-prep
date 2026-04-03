// backend/controllers/auth.controller.js
const bcrypt   = require('bcryptjs')
const jwt      = require('jsonwebtoken')
const crypto   = require('crypto')
const { validationResult } = require('express-validator')
const db       = require('../db')
const emailSvc = require('../services/email.service')

const SALT_ROUNDS = 12

function signToken(payload) {
    return jwt.sign(payload, process.env.JWT_SECRET, {
        expiresIn: process.env.JWT_EXPIRES_IN || '7d',
    })
}

// ── POST /api/auth/register ───────────────────────────────────────────────────
exports.register = async (req, res, next) => {
    try {
        const errors = validationResult(req)
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() })

        const { email, password } = req.body

        const existing = await db.query('SELECT id FROM parents WHERE email = $1', [email])
        if (existing.rows.length > 0) {
            return res.status(409).json({ message: 'Email already registered' })
        }

        const password_hash = await bcrypt.hash(password, SALT_ROUNDS)

        // Generate email verification token
        const verifyToken    = crypto.randomBytes(32).toString('hex')
        const verifyTokenHash = crypto.createHash('sha256').update(verifyToken).digest('hex')
        const verifyExpiry   = new Date(Date.now() + 24 * 60 * 60 * 1000) // 24 hours

        const result = await db.query(
            `INSERT INTO parents (email, password_hash, email_verify_token, email_verify_expires, is_email_verified)
             VALUES ($1, $2, $3, $4, FALSE)
             RETURNING id, email, role, created_at`,
            [email, password_hash, verifyTokenHash, verifyExpiry]
        )
        const user = result.rows[0]

        // Auto-assign Free plan
        const freePlan = await db.query(`SELECT id FROM plans WHERE name = 'Free'`)
        if (freePlan.rows.length > 0) {
            await db.query(
                `INSERT INTO user_subscriptions (parent_id, plan_id, is_active) VALUES ($1, $2, TRUE)`,
                [user.id, freePlan.rows[0].id]
            )
        }

        // Send verification email (non-blocking — don't fail registration if email fails)
        emailSvc.sendVerificationEmail({
            to:    email,
            token: verifyToken,
        }).catch(err => console.error('[Email] Verification send failed:', err.message))

        return res.status(201).json({
            message: 'Account created! Please check your email to verify your account.',
            requiresVerification: true,
        })
    } catch (err) { next(err) }
}

// ── GET /api/auth/verify-email?token=xxx ──────────────────────────────────────
exports.verifyEmail = async (req, res, next) => {
    try {
        const { token } = req.query
        if (!token) return res.status(400).json({ message: 'Verification token is required' })

        const tokenHash = crypto.createHash('sha256').update(token).digest('hex')

        const result = await db.query(
            `SELECT id, email, role FROM parents
             WHERE email_verify_token = $1
               AND email_verify_expires > NOW()
               AND is_email_verified = FALSE`,
            [tokenHash]
        )

        if (result.rows.length === 0) {
            return res.status(400).json({ message: 'Verification link is invalid or has expired.' })
        }

        const user = result.rows[0]

        await db.query(
            `UPDATE parents
             SET is_email_verified = TRUE,
                 email_verify_token = NULL,
                 email_verify_expires = NULL
             WHERE id = $1`,
            [user.id]
        )

        // Issue JWT so they're logged in immediately after verification
        const jwtToken = signToken({ id: user.id, role: user.role })
        return res.json({
            message: 'Email verified successfully!',
            token: jwtToken,
            user: { id: user.id, email: user.email, role: user.role },
        })
    } catch (err) { next(err) }
}

// ── POST /api/auth/resend-verification ───────────────────────────────────────
exports.resendVerification = async (req, res, next) => {
    try {
        const { email } = req.body
        if (!email) return res.status(400).json({ message: 'Email is required' })

        const result = await db.query(
            `SELECT id, email FROM parents WHERE email = $1 AND is_email_verified = FALSE`,
            [email]
        )

        // Always return success to prevent email enumeration
        if (result.rows.length === 0) {
            return res.json({ message: 'If that email exists and is unverified, we sent a new link.' })
        }

        const user = result.rows[0]
        const verifyToken    = crypto.randomBytes(32).toString('hex')
        const verifyTokenHash = crypto.createHash('sha256').update(verifyToken).digest('hex')
        const verifyExpiry   = new Date(Date.now() + 24 * 60 * 60 * 1000)

        await db.query(
            `UPDATE parents
             SET email_verify_token = $1, email_verify_expires = $2
             WHERE id = $3`,
            [verifyTokenHash, verifyExpiry, user.id]
        )

        await emailSvc.sendVerificationEmail({ to: user.email, token: verifyToken })
        return res.json({ message: 'If that email exists and is unverified, we sent a new link.' })
    } catch (err) { next(err) }
}

// ── POST /api/auth/login ──────────────────────────────────────────────────────
exports.login = async (req, res, next) => {
    try {
        const errors = validationResult(req)
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() })

        const { email, password } = req.body
        const result = await db.query(
            `SELECT id, email, password_hash, role, is_email_verified FROM parents WHERE email = $1`,
            [email]
        )
        if (result.rows.length === 0) {
            return res.status(401).json({ message: 'Invalid email or password' })
        }

        const parent = result.rows[0]
        const valid  = await bcrypt.compare(password, parent.password_hash)
        if (!valid) return res.status(401).json({ message: 'Invalid email or password' })

        // Block unverified accounts
        if (!parent.is_email_verified) {
            return res.status(403).json({
                message: 'Please verify your email before logging in.',
                requiresVerification: true,
                email: parent.email,
            })
        }

        const token = signToken({ id: parent.id, role: parent.role })
        return res.json({
            token,
            user: { id: parent.id, email: parent.email, role: parent.role },
        })
    } catch (err) { next(err) }
}

// ── POST /api/auth/forgot-password ───────────────────────────────────────────
exports.forgotPassword = async (req, res, next) => {
    try {
        const { email } = req.body
        if (!email) return res.status(400).json({ message: 'Email is required' })

        const result = await db.query(
            `SELECT id, email FROM parents WHERE email = $1`,
            [email]
        )

        // Always return success — never reveal if email exists
        if (result.rows.length === 0) {
            return res.json({ message: 'If that email is registered, you\'ll receive a reset link shortly.' })
        }

        const user = result.rows[0]
        const resetToken     = crypto.randomBytes(32).toString('hex')
        const resetTokenHash = crypto.createHash('sha256').update(resetToken).digest('hex')
        const resetExpiry    = new Date(Date.now() + 60 * 60 * 1000) // 1 hour

        await db.query(
            `UPDATE parents
             SET reset_token = $1, reset_token_expires = $2
             WHERE id = $3`,
            [resetTokenHash, resetExpiry, user.id]
        )

        await emailSvc.sendPasswordResetEmail({ to: user.email, token: resetToken })
        return res.json({ message: 'If that email is registered, you\'ll receive a reset link shortly.' })
    } catch (err) { next(err) }
}

// ── POST /api/auth/reset-password ────────────────────────────────────────────
exports.resetPassword = async (req, res, next) => {
    try {
        const { token, password } = req.body
        if (!token || !password) {
            return res.status(400).json({ message: 'Token and new password are required' })
        }
        if (password.length < 8) {
            return res.status(400).json({ message: 'Password must be at least 8 characters' })
        }

        const tokenHash = crypto.createHash('sha256').update(token).digest('hex')

        const result = await db.query(
            `SELECT id FROM parents
             WHERE reset_token = $1 AND reset_token_expires > NOW()`,
            [tokenHash]
        )

        if (result.rows.length === 0) {
            return res.status(400).json({ message: 'Reset link is invalid or has expired.' })
        }

        const password_hash = await bcrypt.hash(password, SALT_ROUNDS)

        await db.query(
            `UPDATE parents
             SET password_hash = $1, reset_token = NULL, reset_token_expires = NULL
             WHERE id = $2`,
            [password_hash, result.rows[0].id]
        )

        return res.json({ message: 'Password reset successfully. You can now log in.' })
    } catch (err) { next(err) }
}

// ── POST /api/auth/student-login ─────────────────────────────────────────────
exports.studentLogin = async (req, res, next) => {
    try {
        const errors = validationResult(req)
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() })

        const { studentId, pin } = req.body
        const result = await db.query(
            `SELECT id, first_name, pin_hash FROM students WHERE id = $1`,
            [studentId]
        )
        if (result.rows.length === 0) {
            return res.status(404).json({ message: 'Student not found' })
        }

        const student = result.rows[0]
        if (!student.pin_hash) {
            return res.status(400).json({ message: 'PIN not set for this student. Ask your parent to set one.' })
        }

        const valid = await bcrypt.compare(String(pin), student.pin_hash)
        if (!valid) return res.status(401).json({ message: 'Incorrect PIN' })

        const token = signToken({ id: student.id, role: 'student', studentId: student.id })
        return res.json({
            token,
            student: { id: student.id, firstName: student.first_name },
        })
    } catch (err) { next(err) }
}

// ── POST /api/auth/verify-student-pin  (parent JWT — confirm child PIN without switching session)
exports.verifyStudentPinForParent = async (req, res, next) => {
    try {
        const errors = validationResult(req)
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() })

        const { studentId, pin } = req.body
        const parentId = req.user.id

        const result = await db.query(
            `SELECT id, pin_hash FROM students WHERE id = $1 AND parent_id = $2`,
            [studentId, parentId]
        )
        if (result.rows.length === 0) {
            return res.status(404).json({ message: 'Student not found' })
        }

        const student = result.rows[0]
        if (!student.pin_hash) {
            return res.status(400).json({ message: 'PIN not set for this student.' })
        }

        const valid = await bcrypt.compare(String(pin), student.pin_hash)
        if (!valid) return res.status(401).json({ message: 'Incorrect PIN' })

        return res.json({ ok: true })
    } catch (err) { next(err) }
}

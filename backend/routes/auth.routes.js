// backend/routes/auth.routes.js
const express    = require('express')
const router     = express.Router()
const controller = require('../controllers/auth.controller')
const { body }   = require('express-validator')
const authenticate = require('../middleware/auth')
const requireRole = require('../middleware/rbac')

const passwordRules = body('password')
    .isLength({ min: 8 }).withMessage('Password must be at least 8 characters')

// POST /api/auth/register
router.post('/register',
    body('email').isEmail().normalizeEmail(),
    passwordRules,
    controller.register
)

// GET /api/auth/verify-email?token=xxx  (clicked from email)
router.get('/verify-email', controller.verifyEmail)

// POST /api/auth/resend-verification
router.post('/resend-verification',
    body('email').isEmail().normalizeEmail(),
    controller.resendVerification
)

// POST /api/auth/login
router.post('/login',
    body('email').isEmail().normalizeEmail(),
    body('password').notEmpty(),
    controller.login
)

// POST /api/auth/forgot-password
router.post('/forgot-password',
    body('email').isEmail().normalizeEmail(),
    controller.forgotPassword
)

// POST /api/auth/reset-password
router.post('/reset-password',
    body('token').notEmpty(),
    body('password').isLength({ min: 8 }),
    controller.resetPassword
)

// POST /api/auth/student-login  (4-digit PIN)
router.post('/student-login',
    body('studentId').isInt({ min: 1 }),
    body('pin').isLength({ min: 4, max: 4 }).isNumeric(),
    controller.studentLogin
)

// POST /api/auth/verify-student-pin — parent stays logged in; unlocks parent-only UI for this session
router.post('/verify-student-pin',
    authenticate,
    requireRole('parent'),
    body('studentId').isInt({ min: 1 }),
    body('pin').isLength({ min: 4, max: 4 }).isNumeric(),
    controller.verifyStudentPinForParent
)

module.exports = router

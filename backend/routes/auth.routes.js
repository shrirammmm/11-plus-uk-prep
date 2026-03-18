const express = require('express');
const router = express.Router();
const controller = require('../controllers/auth.controller');
const { body } = require('express-validator');

const passwordRules = body('password')
    .isLength({ min: 8 }).withMessage('Password must be at least 8 characters');

// POST /api/auth/register
router.post('/register',
    body('email').isEmail().normalizeEmail(),
    passwordRules,
    controller.register
);

// POST /api/auth/login
router.post('/login',
    body('email').isEmail().normalizeEmail(),
    body('password').notEmpty(),
    controller.login
);

// POST /api/auth/student-login  (child enters 4-digit PIN from parent dashboard)
router.post('/student-login',
    body('studentId').isInt({ min: 1 }),
    body('pin').isLength({ min: 4, max: 4 }).isNumeric(),
    controller.studentLogin
);

module.exports = router;

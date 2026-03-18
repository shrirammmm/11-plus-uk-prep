const express = require('express');
const router = express.Router();
const controller = require('../controllers/parent.controller');
const authenticate = require('../middleware/auth');
const requireRole = require('../middleware/rbac');
const { body, param } = require('express-validator');

const parentOnly = [authenticate, requireRole('parent', 'admin')];

// GET  /api/parents/me
router.get('/me', ...parentOnly, controller.getMe);

// GET  /api/parents/students
router.get('/students', ...parentOnly, controller.getStudents);

// POST /api/parents/students
router.post('/students', ...parentOnly,
    body('firstName').trim().notEmpty(),
    body('targetExamYear').optional().isInt({ min: 2024, max: 2035 }),
    controller.addStudent
);

// DELETE /api/parents/students/:studentId
router.delete('/students/:studentId', ...parentOnly,
    param('studentId').isInt({ min: 1 }),
    controller.deleteStudent
);

// POST /api/parents/students/:studentId/set-pin
router.post('/students/:studentId/set-pin', ...parentOnly,
    param('studentId').isInt({ min: 1 }),
    body('pin').isLength({ min: 4, max: 4 }).isNumeric().withMessage('PIN must be exactly 4 digits'),
    controller.setStudentPin
);

// GET  /api/parents/subscription
router.get('/subscription', ...parentOnly, controller.getSubscription);

module.exports = router;

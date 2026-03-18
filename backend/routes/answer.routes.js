const express = require('express');
const router = express.Router();
const controller = require('../controllers/answer.controller');
const authenticate = require('../middleware/auth');
const requireRole = require('../middleware/rbac');
const { body, param } = require('express-validator');

const authed = [authenticate, requireRole('student', 'parent', 'admin')];

// POST /api/sessions/:id/answers  — real-time, one answer at a time
router.post('/:id/answers', ...authed,
    param('id').isInt({ min: 1 }),
    body('questionId').isInt({ min: 1 }),
    body('selectedAnswerId').optional({ nullable: true }).isInt({ min: 1 }),
    body('textAnswer').optional({ nullable: true }).isString(),
    body('timeTakenSeconds').optional().isInt({ min: 0 }),
    controller.saveAnswer
);

module.exports = router;

const express = require('express');
const router = express.Router();
const controller = require('../controllers/test.controller');
const authenticate = require('../middleware/auth');
const requireRole = require('../middleware/rbac');
const { body } = require('express-validator');

const authed = [authenticate, requireRole('student', 'parent', 'admin')];

// ── GET /api/sessions/subjects
router.get('/subjects', ...authed, controller.getSubjects);

// ── GET /api/sessions/subjects/:id/topics  (NEW)
router.get('/subjects/:id/topics', ...authed, controller.getTopicsBySubject);

// ── GET /api/sessions/topics/:id/subtopics  (NEW)
router.get('/topics/:id/subtopics', ...authed, controller.getSubtopicsByTopic);

// ── POST /api/sessions/start
router.post('/start', ...authed,
    body('studentId').isInt({ min: 1 }),
    body('subjectId').isInt({ min: 1 }),
    body('totalQuestions').isInt({ min: 1, max: 50 }),
    body('timeLimitSeconds').isInt({ min: 60 }),
    body('topicId').optional({ nullable: true }).isInt({ min: 1 }),       // NEW
    body('subtopicId').optional({ nullable: true }).isInt({ min: 1 }),    // NEW
    body('mode').optional().isIn(['practice', 'mock', 'topic_drill']),
    body('examBoard').optional().isIn(['GL', 'CEM', 'ISEB', 'Other']),
    controller.startSession
);

// ── GET /api/sessions/:id
// NOTE: This must come AFTER the named routes above to avoid /:id swallowing them
router.get('/:id', ...authed, controller.getSession);

// ── POST /api/sessions/:id/submit
router.post('/:id/submit', ...authed, controller.submitSession);

module.exports = router;

const express = require('express');
const router = express.Router();
const controller = require('../controllers/analytics.controller');
const authenticate = require('../middleware/auth');
const requireRole = require('../middleware/rbac');

const parentOnly = [authenticate, requireRole('parent', 'admin')];

// GET /api/analytics/student/:studentId
// Returns topic stats + recent sessions for the parent dashboard
router.get('/student/:studentId', ...parentOnly, controller.getStudentAnalytics);

module.exports = router;

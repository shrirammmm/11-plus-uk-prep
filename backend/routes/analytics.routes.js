const express    = require('express')
const router     = express.Router()
const controller = require('../controllers/analytics.controller')
const authenticate = require('../middleware/auth')
const requireRole  = require('../middleware/rbac')

const analyticsAccess = [authenticate, requireRole('parent', 'admin', 'student')]

// GET /api/analytics/student/:studentId
router.get('/student/:studentId', ...analyticsAccess, controller.getStudentAnalytics)

// GET /api/analytics/leaderboard
router.get('/leaderboard', ...analyticsAccess, controller.getLeaderboard)

module.exports = router

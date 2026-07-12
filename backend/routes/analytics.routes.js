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

// GET /api/analytics/mindmap/:studentId
router.get('/mindmap/:studentId', ...analyticsAccess, controller.getMindmapData)

// MODULE 4 — extended test scores
router.get('/test-scores/student-comparison', ...analyticsAccess, controller.getStudentComparison)
router.get('/test-scores/cohort', ...analyticsAccess, controller.getCohortComparison)
router.get('/test-scores/:studentId/history', ...analyticsAccess, controller.getTestScoreHistory)
router.get('/test-scores/:studentId/weekly', ...analyticsAccess, controller.getWeeklyAverage)
router.get('/test-scores/:studentId/export.csv', ...analyticsAccess, controller.exportTestScoresCSV)

module.exports = router

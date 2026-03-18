// backend/routes/history.routes.js
const express      = require('express')
const router       = express.Router()
const controller   = require('../controllers/history.controller')
const authenticate = require('../middleware/auth')
const requireRole  = require('../middleware/rbac')

const canView = [authenticate, requireRole('parent', 'admin', 'student')]

// GET /api/history/student/:studentId          — list of all sessions
router.get('/student/:studentId', ...canView, controller.getStudentHistory)

// GET /api/history/session/:sessionId/detail   — full Q&A for one session
router.get('/session/:sessionId/detail', ...canView, controller.getSessionDetail)

module.exports = router

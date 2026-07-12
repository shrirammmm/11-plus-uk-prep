const express = require('express')
const router = express.Router()
const controller = require('../controllers/assignment.controller')
const authenticate = require('../middleware/auth')
const requireRole = require('../middleware/rbac')

const access = [authenticate, requireRole('parent', 'admin', 'student')]

router.get('/', ...access, controller.getAssignmentsBySubject)
router.get('/:assignmentId/tasks', ...access, controller.getAssignmentTasks)
router.patch('/tasks/:taskId/complete', ...access, controller.markTaskComplete)
router.post('/tasks/:taskId/start', ...access, controller.startTaskSession)
router.post('/tasks/:taskId/complete-handout', ...access, controller.completeHandoutTask)

module.exports = router

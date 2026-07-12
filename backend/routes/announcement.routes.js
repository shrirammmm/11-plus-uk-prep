const express = require('express')
const router = express.Router()
const controller = require('../controllers/announcement.controller')
const authenticate = require('../middleware/auth')
const requireRole = require('../middleware/rbac')

const access = [authenticate, requireRole('parent', 'admin', 'student')]

router.get('/unread-count', ...access, controller.getUnreadCount)
router.get('/my', ...access, controller.getAnnouncements)
router.get('/:id', ...access, controller.getAnnouncementById)
router.patch('/:id/read', ...access, controller.markAsRead)

module.exports = router

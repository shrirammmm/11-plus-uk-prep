const express = require('express')
const router = express.Router()
const controller = require('../controllers/video.controller')
const authenticate = require('../middleware/auth')
const requireRole = require('../middleware/rbac')

const access = [authenticate, requireRole('parent', 'admin', 'student')]

router.get('/', ...access, controller.searchVideos)
router.get('/export/csv', ...access, controller.exportVideosCSV)
router.get('/views/:studentId', ...access, controller.getMyVideoViews)
router.post('/:videoId/view', ...access, controller.logVideoView)

module.exports = router

// Shared helpers for course-management controllers
const db = require('../db')

function getAuthIdentity(user) {
    if (!user) return null
    if (user.role === 'student') {
        return { userId: user.studentId || user.id, userRole: 'student' }
    }
    return { userId: user.id, userRole: user.role }
}

async function assertStudentAccess(req, studentId) {
    const sid = parseInt(studentId, 10)
    if (Number.isNaN(sid)) {
        const err = new Error('Invalid student id')
        err.status = 400
        throw err
    }
    const { role, id: userId, studentId: tokenStudentId } = req.user
    if (role === 'student' && Number(tokenStudentId) !== sid) {
        const err = new Error('Forbidden')
        err.status = 403
        throw err
    }
    if (role === 'parent') {
        const own = await db.query(
            `SELECT 1 FROM students WHERE id = $1 AND parent_id = $2`,
            [sid, userId]
        )
        if (own.rows.length === 0) {
            const err = new Error('Forbidden')
            err.status = 403
            throw err
        }
    }
    return sid
}

function rangeToInterval(range) {
    switch (range) {
        case '7days':    return "INTERVAL '7 days'"
        case '30days':   return "INTERVAL '30 days'"
        case '3months':  return "INTERVAL '3 months'"
        case '6months':  return "INTERVAL '6 months'"
        case '12months': return "INTERVAL '12 months'"
        default:         return null
    }
}

module.exports = { getAuthIdentity, assertStudentAccess, rangeToInterval }

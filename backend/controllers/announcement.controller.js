const db = require('../db')
const { getAuthIdentity, rangeToInterval } = require('./courseHelpers')

function buildAnnouncementFilters(query, identity) {
    const { status = 'unexpired', range = 'all', search = '' } = query
    const params = []
    const where = []

    // Target role filter
    params.push(identity.userRole)
    where.push(`(a.target_role = 'all' OR a.target_role = $${params.length})`)

    if (status === 'unexpired') {
        where.push(`(a.expires_at IS NULL OR a.expires_at > NOW())`)
    } else if (status === 'expired') {
        where.push(`(a.expires_at IS NOT NULL AND a.expires_at <= NOW())`)
    }

    const interval = rangeToInterval(range)
    if (interval) {
        where.push(`a.created_at >= NOW() - ${interval}`)
    }

    if (search && search.trim()) {
        params.push(`%${search.trim()}%`)
        where.push(`(a.title ILIKE $${params.length} OR a.content ILIKE $${params.length})`)
    }

    return { whereClause: where.join(' AND '), params }
}

exports.getAnnouncements = async (req, res, next) => {
    try {
        const identity = getAuthIdentity(req.user)
        if (!identity) return res.status(401).json({ error: 'Unauthenticated' })

        const { whereClause, params } = buildAnnouncementFilters(req.query, identity)
        params.push(identity.userId, identity.userRole)

        const uidIdx = params.length - 1
        const roleIdx = params.length

        const { rows } = await db.query(
            `SELECT
                a.id, a.title, a.content, a.priority, a.target_role,
                a.created_at, a.expires_at,
                (ar.id IS NOT NULL) AS is_read
             FROM announcements a
             LEFT JOIN announcement_reads ar
                ON ar.announcement_id = a.id
               AND ar.user_id = $${uidIdx}
               AND ar.user_role = $${roleIdx}
             WHERE ${whereClause}
             ORDER BY a.created_at DESC`,
            params
        )

        return res.json({ announcements: rows })
    } catch (err) {
        next(err)
    }
}

exports.getUnreadCount = async (req, res, next) => {
    try {
        const identity = getAuthIdentity(req.user)
        if (!identity) return res.status(401).json({ error: 'Unauthenticated' })

        const { rows } = await db.query(
            `SELECT COUNT(*)::int AS count
             FROM announcements a
             LEFT JOIN announcement_reads ar
                ON ar.announcement_id = a.id
               AND ar.user_id = $1
               AND ar.user_role = $2
             WHERE (a.target_role = 'all' OR a.target_role = $2)
               AND (a.expires_at IS NULL OR a.expires_at > NOW())
               AND ar.id IS NULL`,
            [identity.userId, identity.userRole]
        )

        return res.json({ count: rows[0]?.count || 0 })
    } catch (err) {
        next(err)
    }
}

exports.getAnnouncementById = async (req, res, next) => {
    try {
        const identity = getAuthIdentity(req.user)
        if (!identity) return res.status(401).json({ error: 'Unauthenticated' })

        const { id } = req.params
        const { rows } = await db.query(
            `SELECT a.*, (ar.id IS NOT NULL) AS is_read
             FROM announcements a
             LEFT JOIN announcement_reads ar
                ON ar.announcement_id = a.id
               AND ar.user_id = $2
               AND ar.user_role = $3
             WHERE a.id = $1
               AND (a.target_role = 'all' OR a.target_role = $3)`,
            [id, identity.userId, identity.userRole]
        )

        if (rows.length === 0) {
            return res.status(404).json({ error: 'Announcement not found' })
        }

        await db.query(
            `INSERT INTO announcement_reads (announcement_id, user_id, user_role)
             VALUES ($1, $2, $3)
             ON CONFLICT (announcement_id, user_id, user_role) DO NOTHING`,
            [id, identity.userId, identity.userRole]
        )

        return res.json({ announcement: { ...rows[0], is_read: true } })
    } catch (err) {
        next(err)
    }
}

exports.markAsRead = async (req, res, next) => {
    try {
        const identity = getAuthIdentity(req.user)
        if (!identity) return res.status(401).json({ error: 'Unauthenticated' })

        const { id } = req.params
        await db.query(
            `INSERT INTO announcement_reads (announcement_id, user_id, user_role)
             VALUES ($1, $2, $3)
             ON CONFLICT (announcement_id, user_id, user_role)
             DO UPDATE SET read_at = NOW()`,
            [id, identity.userId, identity.userRole]
        )

        return res.json({ success: true })
    } catch (err) {
        next(err)
    }
}

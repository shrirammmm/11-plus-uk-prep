const db = require('../db')
const { assertStudentAccess } = require('./courseHelpers')

function buildVideoFilters(query) {
    const {
        subject_id, topic_id, subtopic_id, video_type, name,
        page = '1', limit = '25',
    } = query

    const params = []
    const where = ['1=1']

    if (subject_id) {
        params.push(parseInt(subject_id, 10))
        where.push(`v.subject_id = $${params.length}`)
    }
    if (topic_id) {
        params.push(parseInt(topic_id, 10))
        where.push(`v.topic_id = $${params.length}`)
    }
    if (subtopic_id) {
        params.push(parseInt(subtopic_id, 10))
        where.push(`v.subtopic_id = $${params.length}`)
    }
    if (video_type && video_type !== 'all') {
        params.push(video_type)
        where.push(`v.video_type = $${params.length}`)
    }
    if (name && name.trim()) {
        params.push(`%${name.trim()}%`)
        where.push(`v.title ILIKE $${params.length}`)
    }

    const pageNum = Math.max(1, parseInt(page, 10) || 1)
    const limitNum = Math.min(100, Math.max(1, parseInt(limit, 10) || 25))
    const offset = (pageNum - 1) * limitNum

    return { whereClause: where.join(' AND '), params, pageNum, limitNum, offset }
}

exports.searchVideos = async (req, res, next) => {
    try {
        const studentId = req.query.student_id
            ? await assertStudentAccess(req, req.query.student_id)
            : null

        const { whereClause, params, pageNum, limitNum, offset } = buildVideoFilters(req.query)

        const countRes = await db.query(
            `SELECT COUNT(*)::int AS total FROM videos v WHERE ${whereClause}`,
            params
        )
        const total = countRes.rows[0]?.total || 0

        const listParams = [...params, limitNum, offset]
        const limitIdx = listParams.length - 1
        const offsetIdx = listParams.length

        let sql
        if (studentId) {
            listParams.push(studentId)
            const sidIdx = listParams.length
            sql = `
             SELECT
                v.id, v.title, v.video_type, v.video_url, v.duration_seconds,
                v.subject_id, s.name AS subject_name,
                v.topic_id, t.name AS topic_name,
                v.subtopic_id, st.name AS subtopic_name,
                vv.last_viewed_at, COALESCE(vv.view_count, 0) AS view_count
             FROM videos v
             LEFT JOIN subjects s ON s.id = v.subject_id
             LEFT JOIN topics t ON t.id = v.topic_id
             LEFT JOIN subtopics st ON st.id = v.subtopic_id
             LEFT JOIN video_views vv ON vv.video_id = v.id AND vv.student_id = $${sidIdx}
             WHERE ${whereClause}
             ORDER BY v.title
             LIMIT $${limitIdx} OFFSET $${offsetIdx}`
        } else {
            sql = `
             SELECT
                v.id, v.title, v.video_type, v.video_url, v.duration_seconds,
                v.subject_id, s.name AS subject_name,
                v.topic_id, t.name AS topic_name,
                v.subtopic_id, st.name AS subtopic_name,
                NULL::timestamptz AS last_viewed_at, 0 AS view_count
             FROM videos v
             LEFT JOIN subjects s ON s.id = v.subject_id
             LEFT JOIN topics t ON t.id = v.topic_id
             LEFT JOIN subtopics st ON st.id = v.subtopic_id
             WHERE ${whereClause}
             ORDER BY v.title
             LIMIT $${limitIdx} OFFSET $${offsetIdx}`
        }

        const { rows } = await db.query(sql, listParams)

        let watchedCount = null
        if (studentId) {
            const w = await db.query(
                `SELECT COUNT(DISTINCT video_id)::int AS c FROM video_views WHERE student_id = $1`,
                [studentId]
            )
            watchedCount = w.rows[0]?.c || 0
        }

        return res.json({
            videos: rows,
            total,
            page: pageNum,
            limit: limitNum,
            totalPages: Math.ceil(total / limitNum) || 1,
            watched_count: watchedCount,
        })
    } catch (err) {
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    }
}

exports.logVideoView = async (req, res, next) => {
    try {
        const videoId = parseInt(req.params.videoId, 10)
        const studentId = await assertStudentAccess(req, req.body.student_id)

        const { rows } = await db.query(
            `INSERT INTO video_views (student_id, video_id, last_viewed_at, view_count)
             VALUES ($1, $2, NOW(), 1)
             ON CONFLICT (student_id, video_id)
             DO UPDATE SET
                last_viewed_at = NOW(),
                view_count = video_views.view_count + 1
             RETURNING *`,
            [studentId, videoId]
        )

        return res.json({ view: rows[0] })
    } catch (err) {
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    }
}

exports.getMyVideoViews = async (req, res, next) => {
    try {
        const studentId = await assertStudentAccess(req, req.params.studentId)

        const { rows } = await db.query(
            `SELECT vv.*, v.title, v.video_type, v.duration_seconds,
                    s.name AS subject_name, t.name AS topic_name
             FROM video_views vv
             JOIN videos v ON v.id = vv.video_id
             LEFT JOIN subjects s ON s.id = v.subject_id
             LEFT JOIN topics t ON t.id = v.topic_id
             WHERE vv.student_id = $1
             ORDER BY vv.last_viewed_at DESC`,
            [studentId]
        )

        return res.json({ views: rows })
    } catch (err) {
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    }
}

exports.exportVideosCSV = async (req, res, next) => {
    try {
        const { whereClause, params } = buildVideoFilters(req.query)

        const { rows } = await db.query(
            `SELECT v.title, v.video_type, s.name AS subject, t.name AS topic,
                    st.name AS subtopic, v.duration_seconds, v.video_url
             FROM videos v
             LEFT JOIN subjects s ON s.id = v.subject_id
             LEFT JOIN topics t ON t.id = v.topic_id
             LEFT JOIN subtopics st ON st.id = v.subtopic_id
             WHERE ${whereClause}
             ORDER BY v.title`,
            params
        )

        const header = 'Title,Type,Subject,Topic,Subtopic,DurationSeconds,URL'
        const lines = rows.map((r) =>
            [r.title, r.video_type, r.subject, r.topic, r.subtopic, r.duration_seconds, r.video_url]
                .map((c) => `"${String(c ?? '').replace(/"/g, '""')}"`)
                .join(',')
        )

        res.setHeader('Content-Type', 'text/csv')
        res.setHeader('Content-Disposition', 'attachment; filename="videos.csv"')
        return res.send([header, ...lines].join('\n'))
    } catch (err) {
        next(err)
    }
}

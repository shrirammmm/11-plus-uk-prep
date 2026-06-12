// analytics.controller.js
const db = require('../db')

exports.getStudentAnalytics = async (req, res, next) => {
    try {
        const { studentId } = req.params

        const topicStatsResult = await db.query(
            `SELECT
                sts.topic_id,
                t.name                                                        AS topic_name,
                s.id                                                          AS subject_id,
                s.name                                                        AS subject_name,
                sts.total_attempted,
                sts.total_correct,
                CASE
                    WHEN sts.total_attempted > 0
                    THEN ROUND((sts.total_correct::numeric / sts.total_attempted) * 100, 1)
                    ELSE 0
                END                                                           AS accuracy_percentage
             FROM student_topic_stats sts
             JOIN topics   t ON t.id = sts.topic_id
             JOIN subjects s ON s.id = t.subject_id
             WHERE sts.student_id = $1
             ORDER BY s.name, t.name`,
            [studentId]
        )

        const recentSessionsResult = await db.query(
            `SELECT
                ps.id,
                ps.started_at,
                ps.completed_at,
                ps.total_questions,
                ps.correct_count,
                ps.score_percentage,
                ps.mode,
                sub.name AS subject_name
             FROM practice_sessions ps
             JOIN subjects sub ON sub.id = ps.subject_id
             WHERE ps.student_id = $1
               AND ps.status = 'completed'
             ORDER BY ps.completed_at DESC
             LIMIT 20`,
            [studentId]
        )

        const subjectStatsResult = await db.query(
            `SELECT
                sub.id                                                        AS subject_id,
                sub.name                                                      AS subject_name,
                COUNT(DISTINCT sts.topic_id)                                  AS topics_attempted,
                COALESCE(SUM(sts.total_attempted), 0)                         AS total_attempted,
                COALESCE(SUM(sts.total_correct),   0)                         AS total_correct,
                CASE
                    WHEN SUM(sts.total_attempted) > 0
                    THEN ROUND((SUM(sts.total_correct)::numeric / SUM(sts.total_attempted)) * 100, 1)
                    ELSE 0
                END                                                           AS accuracy_percentage
             FROM subjects sub
             LEFT JOIN topics t ON t.subject_id = sub.id
             LEFT JOIN student_topic_stats sts
                ON sts.topic_id = t.id AND sts.student_id = $1
             GROUP BY sub.id, sub.name
             ORDER BY sub.id`,
            [studentId]
        )

        const summaryResult = await db.query(
            `SELECT
                COUNT(*)                                                      AS total_sessions,
                COALESCE(AVG(score_percentage), 0)                            AS overall_accuracy,
                COALESCE(MAX(score_percentage), 0)                            AS best_score
             FROM practice_sessions
             WHERE student_id = $1 AND status = 'completed'`,
            [studentId]
        )
        const summary = summaryResult.rows[0] || {}

        return res.json({
            topicStats:      topicStatsResult.rows,
            recentSessions:  recentSessionsResult.rows,
            subject_stats:   subjectStatsResult.rows,
            total_sessions:    parseInt(summary.total_sessions,  10) || 0,
            overall_accuracy:  parseFloat(summary.overall_accuracy)  || 0,
            best_score:        parseFloat(summary.best_score)        || 0,
            topic_stats: topicStatsResult.rows.map(t => ({
                topic_id:        t.topic_id,
                topic_name:      t.topic_name,
                total_attempts:  t.total_attempted,
                correct_answers: t.total_correct,
            })),
        })
    } catch (err) {
        next(err)
    }
}

// ── GET /api/analytics/leaderboard ───────────────────────────────────────────
exports.getLeaderboard = async (req, res, next) => {
    try {
        const result = await db.query(
            `SELECT
                s.id                                                          AS student_id,
                s.first_name                                                  AS name,
                COUNT(ps.id)                                                  AS total_sessions,
                COALESCE(ROUND(AVG(ps.score_percentage)::numeric, 1), 0)     AS avg_accuracy,
                COALESCE(MAX(ps.score_percentage), 0)                         AS best_score,
                -- XP = sessions * 100 + round(avg_accuracy)
                (COUNT(ps.id) * 100 + COALESCE(ROUND(AVG(ps.score_percentage)::numeric), 0)) AS xp,
                -- Level from XP
                FLOOR((COUNT(ps.id) * 100 + COALESCE(ROUND(AVG(ps.score_percentage)::numeric), 0)) / 500) + 1 AS level,
                -- Streak: count distinct days practiced in last 7 days
                (
                    SELECT COUNT(DISTINCT DATE(ps2.completed_at))
                    FROM practice_sessions ps2
                    WHERE ps2.student_id = s.id
                      AND ps2.status = 'completed'
                      AND ps2.completed_at >= NOW() - INTERVAL '7 days'
                ) AS streak
             FROM students s
             LEFT JOIN practice_sessions ps
                ON ps.student_id = s.id AND ps.status = 'completed'
             GROUP BY s.id, s.first_name
             ORDER BY xp DESC
             LIMIT 50`
        )

        return res.json({ leaderboard: result.rows })
    } catch (err) {
        next(err)
    }
}

// ── GET /api/analytics/mindmap/:studentId ───────────────────────────────────
exports.getMindmapData = async (req, res, next) => {
    try {
        const studentId = parseInt(req.params.studentId, 10)
        if (Number.isNaN(studentId)) {
            return res.status(400).json({ error: 'Invalid student id' })
        }

        const { role, id: userId, studentId: tokenStudentId } = req.user

        if (role === 'student' && Number(tokenStudentId) !== studentId) {
            return res.status(403).json({ error: 'Forbidden' })
        }
        if (role === 'parent') {
            const own = await db.query(
                `SELECT 1 FROM students WHERE id = $1 AND parent_id = $2`,
                [studentId, userId]
            )
            if (own.rows.length === 0) {
                return res.status(403).json({ error: 'Forbidden' })
            }
        }

        const { rows } = await db.query(
            `SELECT
                sub.id            AS subject_id,
                sub.name          AS subject_name,
                t.id              AS topic_id,
                t.name            AS topic_name,
                st.id             AS subtopic_id,
                st.name           AS subtopic_name,

                COUNT(DISTINCT ps.id)                          AS sessions_count,
                ROUND(
                    100.0 * SUM(CASE WHEN ua.is_correct THEN 1 ELSE 0 END)
                    / NULLIF(COUNT(ua.id), 0)
                , 0)                                          AS accuracy,
                COALESCE(SUM(COALESCE(ua.time_taken_seconds, 0)), 0) AS total_seconds

             FROM subjects sub
             JOIN topics t       ON t.subject_id  = sub.id
             JOIN subtopics st   ON st.topic_id   = t.id
             LEFT JOIN questions q
                ON q.subtopic_id = st.id AND q.is_active = TRUE
             LEFT JOIN session_questions sq ON sq.question_id = q.id
             LEFT JOIN practice_sessions ps
                ON ps.id = sq.session_id AND ps.student_id = $1 AND ps.status = 'completed'
             LEFT JOIN user_answers ua
                ON ua.session_id = ps.id AND ua.question_id = q.id

             GROUP BY sub.id, sub.name, t.id, t.name, st.id, st.name
             ORDER BY sub.id, t.id, st.id`,
            [studentId]
        )

        const map = {}
        for (const row of rows) {
            if (!map[row.subject_id]) {
                map[row.subject_id] = {
                    id: row.subject_id, name: row.subject_name, topics: {},
                }
            }
            const subj = map[row.subject_id]
            if (!subj.topics[row.topic_id]) {
                subj.topics[row.topic_id] = {
                    id: row.topic_id, name: row.topic_name, subtopics: [],
                }
            }
            subj.topics[row.topic_id].subtopics.push({
                id:            row.subtopic_id,
                name:          row.subtopic_name,
                sessions:      parseInt(row.sessions_count, 10) || 0,
                accuracy:      row.accuracy !== null ? parseInt(row.accuracy, 10) : null,
                total_seconds: parseInt(row.total_seconds, 10) || 0,
            })
        }

        const subjects = Object.values(map).map(subj => {
            const topics = Object.values(subj.topics).map(topic => {
                const attempted = topic.subtopics.filter(s => s.sessions > 0)
                const avgAcc = attempted.length
                    ? Math.round(attempted.reduce((a, s) => a + (s.accuracy || 0), 0) / attempted.length)
                    : null
                return {
                    ...topic,
                    subtopics: topic.subtopics,
                    attempted_subtopics: attempted.length,
                    total_subtopics: topic.subtopics.length,
                    avg_accuracy: avgAcc,
                    total_seconds: topic.subtopics.reduce((a, s) => a + s.total_seconds, 0),
                }
            })

            const attemptedTopics = topics.filter(t => t.attempted_subtopics > 0)
            const subjAcc = attemptedTopics.length
                ? Math.round(attemptedTopics.reduce((a, t) => a + (t.avg_accuracy || 0), 0) / attemptedTopics.length)
                : null

            return {
                id: subj.id,
                name: subj.name,
                topics,
                attempted_topics: attemptedTopics.length,
                total_topics: topics.length,
                avg_accuracy: subjAcc,
            }
        })

        const totalSubs = subjects.reduce((a, s) => a + s.topics.reduce((b, t) => b + t.total_subtopics, 0), 0)
        const doneSubs = subjects.reduce((a, s) => a + s.topics.reduce((b, t) => b + t.attempted_subtopics, 0), 0)
        const overall = totalSubs ? Math.round((doneSubs / totalSubs) * 100) : 0

        return res.json({ overall, subjects })
    } catch (err) {
        next(err)
    }
}

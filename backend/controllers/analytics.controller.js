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

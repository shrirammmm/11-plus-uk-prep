const db = require('../db');

// GET /api/analytics/student/:studentId
exports.getStudentAnalytics = async (req, res, next) => {
    try {
        const { studentId } = req.params;

        // Verify parent owns this student
        const check = await db.query(
            `SELECT id FROM students WHERE id = $1 AND parent_id = $2`,
            [studentId, req.user.id]
        );
        if (!check.rows[0]) return res.status(404).json({ error: 'Student not found' });

        // Topic accuracy stats (for RadarChart / BarChart)
        const statsRes = await db.query(
            `SELECT sts.topic_id,
              t.name          AS topic_name,
              sub.name        AS subject_name,
              sts.total_attempted,
              sts.total_correct,
              sts.accuracy_percentage,
              sts.last_updated
       FROM student_topic_stats sts
       JOIN topics t   ON t.id  = sts.topic_id
       JOIN subjects sub ON sub.id = t.subject_id
       WHERE sts.student_id = $1
       ORDER BY sts.accuracy_percentage ASC`,
            [studentId]
        );

        // Recent sessions (for timeline chart)
        const sessionsRes = await db.query(
            `SELECT ps.id, ps.mode, ps.status, ps.total_questions,
              ps.correct_count, ps.score_percentage,
              ps.time_limit_seconds, ps.started_at, ps.completed_at,
              sub.name AS subject_name
       FROM practice_sessions ps
       JOIN subjects sub ON sub.id = ps.subject_id
       WHERE ps.student_id = $1 AND ps.status = 'completed'
       ORDER BY ps.completed_at DESC
       LIMIT 20`,
            [studentId]
        );

        // Weak topics — bottom 3 by accuracy with at least 1 attempt
        const weakTopics = statsRes.rows
            .filter(r => r.total_attempted > 0)
            .slice(0, 3);

        res.json({
            topicStats: statsRes.rows,
            recentSessions: sessionsRes.rows,
            weakTopics,
        });
    } catch (err) { next(err); }
};

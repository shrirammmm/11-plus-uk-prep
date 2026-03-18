// backend/controllers/history.controller.js
const db = require('../db')

// ── GET /api/history/student/:studentId ──────────────────────────────────────
exports.getStudentHistory = async (req, res, next) => {
    try {
        const { studentId } = req.params
        const page   = Math.max(1, parseInt(req.query.page  || '1'))
        const limit  = Math.min(50, parseInt(req.query.limit || '20'))
        const offset = (page - 1) * limit

        const countResult = await db.query(
            `SELECT COUNT(*) AS total
             FROM practice_sessions
             WHERE student_id = $1 AND status = 'completed'`,
            [studentId]
        )
        const total = parseInt(countResult.rows[0].total)

        const sessionsResult = await db.query(
            `SELECT
                ps.id,
                ps.started_at,
                ps.completed_at,
                ps.total_questions,
                ps.correct_count,
                ps.score_percentage,
                ps.mode,
                COALESCE(ps.time_taken_seconds,
                    EXTRACT(EPOCH FROM (ps.completed_at - ps.started_at))::INTEGER
                ) AS time_taken_seconds,
                sub.id   AS subject_id,
                sub.name AS subject_name,
                COALESCE(
                    (SELECT STRING_AGG(DISTINCT t.name, ', ' ORDER BY t.name)
                     FROM session_questions sq
                     JOIN questions  q  ON q.id  = sq.question_id
                     JOIN subtopics  st ON st.id = q.subtopic_id
                     JOIN topics     t  ON t.id  = st.topic_id
                     WHERE sq.session_id = ps.id
                    ), ''
                ) AS topics_covered
             FROM practice_sessions ps
             JOIN subjects sub ON sub.id = ps.subject_id
             WHERE ps.student_id = $1 AND ps.status = 'completed'
             ORDER BY ps.completed_at DESC
             LIMIT $2 OFFSET $3`,
            [studentId, limit, offset]
        )

        return res.json({
            sessions:   sessionsResult.rows,
            total,
            page,
            limit,
            totalPages: Math.ceil(total / limit),
        })
    } catch (err) { next(err) }
}

// ── GET /api/history/session/:sessionId/detail ───────────────────────────────
exports.getSessionDetail = async (req, res, next) => {
    try {
        const { sessionId } = req.params

        // Session meta
        const sessionResult = await db.query(
            `SELECT
                ps.id,
                ps.student_id,
                ps.started_at,
                ps.completed_at,
                ps.total_questions,
                ps.correct_count,
                ps.score_percentage,
                ps.mode,
                COALESCE(ps.time_taken_seconds,
                    EXTRACT(EPOCH FROM (ps.completed_at - ps.started_at))::INTEGER
                ) AS time_taken_seconds,
                sub.name AS subject_name
             FROM practice_sessions ps
             JOIN subjects sub ON sub.id = ps.subject_id
             WHERE ps.id = $1`,
            [sessionId]
        )
        if (sessionResult.rows.length === 0) {
            return res.status(404).json({ message: 'Session not found' })
        }
        const session = sessionResult.rows[0]

        // Questions — use order_number (not display_order)
        const questionsResult = await db.query(
            `SELECT
                q.id,
                q.question_text,
                q.explanation,
                q.hint,
                q.difficulty_level,
                q.ui_type,
                q.image_description,
                t.name  AS topic_name,
                st.name AS subtopic_name,
                sq.order_number
             FROM session_questions sq
             JOIN questions  q  ON q.id  = sq.question_id
             LEFT JOIN subtopics st ON st.id = q.subtopic_id
             LEFT JOIN topics    t  ON t.id  = st.topic_id
             WHERE sq.session_id = $1
             ORDER BY sq.order_number`,
            [sessionId]
        )

        // Options for all questions
        const questionIds = questionsResult.rows.map(q => q.id)
        let optionsMap = {}
        if (questionIds.length > 0) {
            const optionsResult = await db.query(
                `SELECT id, question_id, option_text, is_correct, display_order
                 FROM question_options
                 WHERE question_id = ANY($1)
                 ORDER BY display_order`,
                [questionIds]
            )
            optionsResult.rows.forEach(opt => {
                if (!optionsMap[opt.question_id]) optionsMap[opt.question_id] = []
                optionsMap[opt.question_id].push(opt)
            })
        }

        // User answers — table is user_answers (not student_answers)
        const answersResult = await db.query(
            `SELECT
                ua.question_id,
                ua.selected_answer_id,
                ua.text_answer,
                ua.is_correct,
                ua.time_taken_seconds
             FROM user_answers ua
             WHERE ua.session_id = $1`,
            [sessionId]
        )
        const answerMap = {}
        answersResult.rows.forEach(a => { answerMap[a.question_id] = a })

        // Attach options + answers to each question
        const questions = questionsResult.rows.map(q => ({
            ...q,
            options:    optionsMap[q.id] || [],
            userAnswer: answerMap[q.id]  || null,
        }))

        // Topic breakdown summary
        const topicMap = {}
        questions.forEach(q => {
            const key = q.topic_name || 'General'
            if (!topicMap[key]) topicMap[key] = { correct: 0, total: 0 }
            topicMap[key].total++
            if (q.userAnswer?.is_correct) topicMap[key].correct++
        })
        const topicBreakdown = Object.entries(topicMap).map(([name, { correct, total }]) => ({
            name, correct, total,
            pct: Math.round((correct / total) * 100),
        }))

        return res.json({ session, questions, topicBreakdown })
    } catch (err) { next(err) }
}

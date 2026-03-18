const { validationResult } = require('express-validator');
const db = require('../db');

// ── GET /api/sessions/subjects
exports.getSubjects = async (req, res, next) => {
    try {
        const result = await db.query(`SELECT id, name, description FROM subjects ORDER BY id`);
        res.json({ subjects: result.rows });
    } catch (err) { next(err); }
};

// ── GET /api/sessions/subjects/:id/topics
exports.getTopicsBySubject = async (req, res, next) => {
    try {
        const { id } = req.params;
        const result = await db.query(`SELECT id, name FROM topics WHERE subject_id = $1 ORDER BY name`, [id]);
        res.json({ topics: result.rows });
    } catch (err) { next(err); }
};

// ── GET /api/sessions/topics/:id/subtopics
exports.getSubtopicsByTopic = async (req, res, next) => {
    try {
        const { id } = req.params;
        const result = await db.query(`SELECT id, name FROM subtopics WHERE topic_id = $1 ORDER BY name`, [id]);
        res.json({ subtopics: result.rows });
    } catch (err) { next(err); }
};

// ── POST /api/sessions/start
exports.startSession = async (req, res, next) => {
    const client = await db.pool.connect();
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const { studentId, subjectId, topicId, subtopicId, totalQuestions, mode = 'practice', examBoard } = req.body;

        await client.query('BEGIN');

        const qParams = [subjectId, totalQuestions, studentId];
        let qText = `
            SELECT q.id FROM questions q
            JOIN subtopics st ON st.id = q.subtopic_id
            JOIN topics t     ON t.id  = st.topic_id
            WHERE t.subject_id = $1 AND q.is_active = TRUE
        `;

        if (topicId)    { qParams.push(topicId);    qText += ` AND t.id  = $${qParams.length}`; }
        if (subtopicId) { qParams.push(subtopicId); qText += ` AND st.id = $${qParams.length}`; }
        if (examBoard)  { qParams.push(examBoard);  qText += ` AND q.exam_board = $${qParams.length}`; }

        qText += `
            ORDER BY (
                SELECT COUNT(*) FROM user_answers ua
                JOIN practice_sessions ps_past ON ps_past.id = ua.session_id
                WHERE ua.question_id = q.id AND ps_past.student_id = $3
            ) ASC, RANDOM()
            LIMIT $2
        `;

        const qResult = await client.query(qText, qParams);
        if (qResult.rows.length === 0) {
            await client.query('ROLLBACK');
            return res.status(404).json({ error: 'No active questions found for the given criteria' });
        }

        const questionCount = qResult.rows.length;
        const sessionMode = (topicId || subtopicId) ? 'topic_drill' : mode;

        const sessionResult = await client.query(
            `INSERT INTO practice_sessions (student_id, subject_id, mode, total_questions, time_limit_seconds)
             VALUES ($1, $2, $3, $4, $5) RETURNING *`,
            [studentId, subjectId, sessionMode, questionCount, questionCount * 45]
        );
        const session = sessionResult.rows[0];

        await Promise.all(qResult.rows.map((row, idx) =>
            client.query(
                `INSERT INTO session_questions (session_id, question_id, order_number) VALUES ($1, $2, $3)`,
                [session.id, row.id, idx + 1]
            )
        ));

        await client.query('COMMIT');
        res.status(201).json({ sessionId: session.id, totalQuestions: session.total_questions });
    } catch (err) {
        await client.query('ROLLBACK');
        next(err);
    } finally {
        client.release();
    }
};

// ── GET /api/sessions/:id
exports.getSession = async (req, res, next) => {
    try {
        const { id } = req.params;

        const sessionResult = await db.query(
            `SELECT ps.*, sub.name AS subject_name
             FROM practice_sessions ps
             JOIN subjects sub ON sub.id = ps.subject_id
             WHERE ps.id = $1`,
            [id]
        );
        if (!sessionResult.rows[0]) return res.status(404).json({ error: 'Session not found' });
        const session = sessionResult.rows[0];

        // ── Enriched: now includes topic_name + subtopic_name per question
        const questionsResult = await db.query(
            `SELECT
                sq.order_number,
                q.id,
                q.question_text,
                q.ui_type,
                q.image_description,
                q.hint,
                q.explanation,
                q.difficulty_level,
                q.exam_board,
                t.name  AS topic_name,
                st.name AS subtopic_name,
                json_agg(
                    json_build_object(
                        'id',           qo.id,
                        'option_text',  qo.option_text,
                        'display_order',qo.display_order,
                        'is_correct',   qo.is_correct
                    ) ORDER BY qo.display_order
                ) FILTER (WHERE qo.id IS NOT NULL) AS options
             FROM session_questions sq
             JOIN questions  q  ON q.id  = sq.question_id
             JOIN subtopics  st ON st.id = q.subtopic_id
             JOIN topics     t  ON t.id  = st.topic_id
             LEFT JOIN question_options qo ON qo.question_id = q.id
             WHERE sq.session_id = $1
             GROUP BY sq.order_number, q.id, t.name, st.name
             ORDER BY sq.order_number`,
            [id]
        );

        // ── Enriched: includes time_taken_seconds per answer
        const answersResult = await db.query(
            `SELECT question_id, selected_answer_id, text_answer, is_correct, time_taken_seconds, answered_at
             FROM user_answers WHERE session_id = $1`,
            [id]
        );

        // ── Compute total time taken from session timestamps
        if (session.completed_at && session.started_at) {
            session.time_taken_seconds = Math.round(
                (new Date(session.completed_at) - new Date(session.started_at)) / 1000
            );
        }

        return res.json({
            session,
            questions: questionsResult.rows,
            savedAnswers: answersResult.rows,
        });
    } catch (err) { next(err); }
};

// ── POST /api/sessions/:id/submit
exports.submitSession = async (req, res, next) => {
    const client = await db.pool.connect();
    try {
        const { id } = req.params;
        const sessionRes = await client.query(`SELECT * FROM practice_sessions WHERE id = $1`, [id]);
        if (!sessionRes.rows[0]) return res.status(404).json({ error: 'Session not found' });
        const session = sessionRes.rows[0];

        if (session.status === 'completed') return res.json({ message: 'Session already completed', sessionId: id });

        await client.query('BEGIN');

        const countRes = await client.query(
            `SELECT COUNT(*) FILTER (WHERE is_correct = TRUE) AS correct_count, COUNT(*) AS total_answered
             FROM user_answers WHERE session_id = $1`, [id]
        );
        const correctNum = parseInt(countRes.rows[0].correct_count, 10) || 0;
        const totalNum   = parseInt(countRes.rows[0].total_answered, 10) || 0;
        const score = session.total_questions > 0
            ? Math.round((correctNum / session.total_questions) * 100 * 100) / 100 : 0;

        await client.query(
            `UPDATE practice_sessions
             SET status = 'completed', correct_count = $1, score_percentage = $2, completed_at = NOW()
             WHERE id = $3`,
            [correctNum, score, id]
        );

        await client.query(
            `INSERT INTO student_topic_stats (student_id, topic_id, total_attempted, total_correct)
             SELECT ps.student_id, t.id,
                    COUNT(*) AS total_attempted,
                    COUNT(*) FILTER (WHERE ua.is_correct = TRUE) AS total_correct
             FROM user_answers ua
             JOIN questions q  ON q.id  = ua.question_id
             JOIN subtopics st ON st.id = q.subtopic_id
             JOIN topics t     ON t.id  = st.topic_id
             JOIN practice_sessions ps ON ps.id = ua.session_id
             WHERE ua.session_id = $1
             GROUP BY ps.student_id, t.id
             ON CONFLICT (student_id, topic_id) DO UPDATE
               SET total_attempted = student_topic_stats.total_attempted + EXCLUDED.total_attempted,
                   total_correct   = student_topic_stats.total_correct   + EXCLUDED.total_correct,
                   last_updated    = NOW()`,
            [id]
        );

        await client.query('COMMIT');
        return res.json({ sessionId: id, correctCount: correctNum, totalAnswered: totalNum, scorePercentage: score });
    } catch (err) {
        await client.query('ROLLBACK');
        next(err);
    } finally {
        client.release();
    }
};

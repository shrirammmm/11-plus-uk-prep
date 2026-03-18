const { validationResult } = require('express-validator');
const db = require('../db');

// POST /api/sessions/:id/answers
// Called in real-time as the student selects each answer.
// Uses UPSERT so re-answering (allowed for MC) simply updates the row.
exports.saveAnswer = async (req, res, next) => {
    try {
        const errors = validationResult(req);
        if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

        const sessionId = parseInt(req.params.id, 10);
        const { questionId, selectedAnswerId, textAnswer, timeTakenSeconds } = req.body;

        // Verify the session exists and is still in progress
        const sessionRes = await db.query(
            `SELECT student_id, status, time_limit_seconds, started_at
       FROM practice_sessions WHERE id = $1`,
            [sessionId]
        );
        if (!sessionRes.rows[0]) return res.status(404).json({ error: 'Session not found' });
        if (sessionRes.rows[0].status !== 'in_progress') {
            return res.status(409).json({ error: 'Session is no longer active' });
        }

        // Determine correctness
       // Determine correctness
let isCorrect = null;
if (selectedAnswerId) {
    const optRes = await db.query(
        `SELECT is_correct FROM question_options WHERE id = $1 AND question_id = $2`,
        [selectedAnswerId, questionId]
    );
    isCorrect = optRes.rows[0]?.is_correct ?? null;
} else if (textAnswer !== undefined && textAnswer !== null && textAnswer !== '') {
    const optRes = await db.query(
        `SELECT option_text FROM question_options 
         WHERE question_id = $1 AND is_correct = TRUE LIMIT 1`,
        [questionId]
    );
    if (optRes.rows[0]) {
        // Normalise both answers — strip £, $, spaces, commas
        const normalize = (str) => String(str)
            .trim()
            .toLowerCase()
            .replace(/[£$€,\s]/g, '')  // remove currency symbols and spaces
            .replace(/\.?0+$/, '')      // remove trailing zeros: 6.230 → 6.23

        const correct = normalize(optRes.rows[0].option_text)
        const given   = normalize(textAnswer)

        // Also try numeric comparison for numbers
        const correctNum = parseFloat(correct)
        const givenNum   = parseFloat(given)

        if (!isNaN(correctNum) && !isNaN(givenNum)) {
            isCorrect = Math.abs(correctNum - givenNum) < 0.01
        } else {
            isCorrect = correct === given
        }
    } else {
        isCorrect = null
    }
}
        // Upsert into user_answers
        await db.query(
            `INSERT INTO user_answers (session_id, question_id, selected_answer_id, text_answer, is_correct, time_taken_seconds)
       VALUES ($1, $2, $3, $4, $5, $6)
       ON CONFLICT (session_id, question_id) DO UPDATE
         SET selected_answer_id = EXCLUDED.selected_answer_id,
             text_answer        = EXCLUDED.text_answer,
             is_correct         = EXCLUDED.is_correct,
             time_taken_seconds = EXCLUDED.time_taken_seconds,
             answered_at        = NOW()`,
            [sessionId, questionId, selectedAnswerId || null, textAnswer || null, isCorrect, timeTakenSeconds || null]
        );

        res.json({ saved: true, isCorrect });
    } catch (err) { next(err); }
};

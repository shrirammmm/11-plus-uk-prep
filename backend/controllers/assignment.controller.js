const db = require('../db')
const { assertStudentAccess } = require('./courseHelpers')

exports.getAssignmentsBySubject = async (req, res, next) => {
    try {
        const subjectId = parseInt(req.query.subject_id, 10)
        if (Number.isNaN(subjectId)) {
            return res.status(400).json({ error: 'subject_id is required' })
        }

        const { rows } = await db.query(
            `SELECT id, subject_id, title, deadline, created_at
             FROM assignments
             WHERE subject_id = $1
             ORDER BY deadline DESC, title`,
            [subjectId]
        )

        return res.json({ assignments: rows })
    } catch (err) {
        next(err)
    }
}

exports.getAssignmentTasks = async (req, res, next) => {
    try {
        const assignmentId = parseInt(req.params.assignmentId, 10)
        const studentId = await assertStudentAccess(req, req.query.student_id)

        const assignmentRes = await db.query(
            `SELECT a.*, s.name AS subject_name
             FROM assignments a
             JOIN subjects s ON s.id = a.subject_id
             WHERE a.id = $1`,
            [assignmentId]
        )
        if (assignmentRes.rows.length === 0) {
            return res.status(404).json({ error: 'Assignment not found' })
        }
        const assignment = assignmentRes.rows[0]
        const now = new Date()
        const deadline = new Date(assignment.deadline)
        const isOverdue = now > deadline

        const { rows: tasks } = await db.query(
            `SELECT
                at.id, at.task_order, at.name, at.task_type, at.is_optional,
                at.is_locked, at.estimated_minutes, at.topic_id, at.subtopic_id,
                at.session_template,
                sap.completed, sap.time_taken_seconds, sap.completed_at, sap.session_id
             FROM assignment_tasks at
             LEFT JOIN student_assignment_progress sap
                ON sap.task_id = at.id AND sap.student_id = $2
             WHERE at.assignment_id = $1
             ORDER BY at.task_order`,
            [assignmentId, studentId]
        )

        // Sequential lock: prior required tasks must be complete
        const enriched = tasks.map((t) => {
            const completed = !!t.completed
            const priorRequired = tasks.filter(
                (p) => p.task_order < t.task_order && !p.is_optional
            )
            const priorDone = priorRequired.every((p) => p.completed)
            const effectivelyLocked = (t.is_locked || t.task_type === 'homework') && !priorDone && !completed
            return {
                ...t,
                effectively_locked: effectivelyLocked,
                is_late: completed && t.completed_at && new Date(t.completed_at) > deadline,
            }
        })

        const required = enriched.filter((t) => !t.is_optional)
        const completedRequired = required.filter((t) => t.completed)
        const handouts = enriched.filter((t) => t.task_type === 'handout')
        const homework = enriched.filter((t) => t.task_type === 'homework')
        const estRemaining = enriched
            .filter((t) => !t.completed && !t.effectively_locked)
            .reduce((s, t) => s + (t.estimated_minutes || 0), 0)
        const overdueCount = enriched.filter((t) => !t.completed && isOverdue).length
        const lateCount = enriched.filter((t) => t.is_late).length
        const scorePct = required.length
            ? Math.round((completedRequired.length / required.length) * 100)
            : 0

        return res.json({
            assignment,
            tasks: enriched,
            summary: {
                tasks_total: enriched.length,
                tasks_completed: enriched.filter((t) => t.completed).length,
                tasks_remaining: enriched.filter((t) => !t.completed).length,
                estimated_minutes_remaining: estRemaining,
                handouts_done: handouts.filter((t) => t.completed).length,
                handouts_total: handouts.length,
                homework_done: homework.filter((t) => t.completed).length,
                homework_total: homework.length,
                overdue_count: overdueCount,
                late_count: lateCount,
                assignment_score_pct: scorePct,
                is_past_deadline: isOverdue,
            },
        })
    } catch (err) {
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    }
}

exports.markTaskComplete = async (req, res, next) => {
    try {
        const taskId = parseInt(req.params.taskId, 10)
        const studentId = await assertStudentAccess(req, req.body.student_id)
        const { time_taken_seconds, session_id } = req.body

        const taskRes = await db.query(
            `SELECT at.*, a.deadline
             FROM assignment_tasks at
             JOIN assignments a ON a.id = at.assignment_id
             WHERE at.id = $1`,
            [taskId]
        )
        if (taskRes.rows.length === 0) {
            return res.status(404).json({ error: 'Task not found' })
        }

        const { rows } = await db.query(
            `INSERT INTO student_assignment_progress
                (student_id, task_id, completed, time_taken_seconds, completed_at, session_id)
             VALUES ($1, $2, TRUE, $3, NOW(), $4)
             ON CONFLICT (student_id, task_id)
             DO UPDATE SET
                completed = TRUE,
                time_taken_seconds = COALESCE(EXCLUDED.time_taken_seconds, student_assignment_progress.time_taken_seconds),
                completed_at = NOW(),
                session_id = COALESCE(EXCLUDED.session_id, student_assignment_progress.session_id)
             RETURNING *`,
            [studentId, taskId, time_taken_seconds || null, session_id || null]
        )

        return res.json({ progress: rows[0] })
    } catch (err) {
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    }
}

exports.startTaskSession = async (req, res, next) => {
    const client = await db.pool.connect()
    try {
        const taskId = parseInt(req.params.taskId, 10)
        const studentId = await assertStudentAccess(req, req.body.student_id)

        const taskRes = await client.query(
            `SELECT at.*, a.subject_id
             FROM assignment_tasks at
             JOIN assignments a ON a.id = at.assignment_id
             WHERE at.id = $1`,
            [taskId]
        )
        if (taskRes.rows.length === 0) {
            return res.status(404).json({ error: 'Task not found' })
        }
        const task = taskRes.rows[0]
        const tmpl = task.session_template || {}

        const subjectId = tmpl.subjectId || taskRes.rows[0].subject_id
        const topicId = tmpl.topicId || task.topic_id
        const subtopicId = tmpl.subtopicId || task.subtopic_id
        const totalQuestions = tmpl.totalQuestions || 10
        const mode = tmpl.mode || 'topic_drill'

        await client.query('BEGIN')

        const qParams = [subjectId, totalQuestions, studentId]
        let qText = `
            SELECT q.id FROM questions q
            JOIN subtopics st ON st.id = q.subtopic_id
            JOIN topics t ON t.id = st.topic_id
            WHERE t.subject_id = $1 AND q.is_active = TRUE
        `
        if (topicId)    { qParams.push(topicId);    qText += ` AND t.id = $${qParams.length}` }
        if (subtopicId) { qParams.push(subtopicId); qText += ` AND st.id = $${qParams.length}` }
        qText += ` ORDER BY RANDOM() LIMIT $2`

        const qResult = await client.query(qText, qParams)
        if (qResult.rows.length === 0) {
            await client.query('ROLLBACK')
            return res.status(404).json({ error: 'No questions found for this task' })
        }

        const questionCount = qResult.rows.length
        const sessionResult = await client.query(
            `INSERT INTO practice_sessions (student_id, subject_id, mode, total_questions, time_limit_seconds)
             VALUES ($1, $2, $3, $4, $5) RETURNING id`,
            [studentId, subjectId, mode, questionCount, questionCount * 45]
        )
        const sessionId = sessionResult.rows[0].id

        await Promise.all(qResult.rows.map((row, idx) =>
            client.query(
                `INSERT INTO session_questions (session_id, question_id, order_number) VALUES ($1, $2, $3)`,
                [sessionId, row.id, idx + 1]
            )
        ))

        await client.query('COMMIT')
        return res.status(201).json({ sessionId, taskId, totalQuestions: questionCount })
    } catch (err) {
        await client.query('ROLLBACK')
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    } finally {
        client.release()
    }
}

exports.completeHandoutTask = async (req, res, next) => {
    try {
        const taskId = parseInt(req.params.taskId, 10)
        const studentId = await assertStudentAccess(req, req.body.student_id)

        const taskRes = await db.query(
            `SELECT task_type FROM assignment_tasks WHERE id = $1`,
            [taskId]
        )
        if (taskRes.rows.length === 0) {
            return res.status(404).json({ error: 'Task not found' })
        }

        req.body.time_taken_seconds = req.body.time_taken_seconds || 0
        return exports.markTaskComplete(req, res, next)
    } catch (err) {
        if (err.status) return res.status(err.status).json({ error: err.message })
        next(err)
    }
}

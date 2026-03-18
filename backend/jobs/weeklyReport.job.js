// backend/jobs/weeklyReport.job.js
// Runs every Sunday at 18:00 — sends progress reports to all parents
// Add to server.js: require('./jobs/weeklyReport.job')

const cron     = require('node-cron')
const db       = require('../db')
const emailSvc = require('../services/email.service')

// ── Query: get all active parents with at least one student ───────────────────
async function getParentsWithStudents() {
    const result = await db.query(`
        SELECT
            p.id        AS parent_id,
            p.email,
            p.first_name AS parent_name
        FROM parents p
        WHERE p.is_email_verified = TRUE
          AND EXISTS (
              SELECT 1 FROM students s WHERE s.parent_id = p.id
          )
        ORDER BY p.id
    `)
    return result.rows
}

// ── Query: get one student's weekly stats ─────────────────────────────────────
async function getStudentWeeklyStats(studentId) {
    const oneWeekAgo  = new Date(Date.now() - 7  * 24 * 60 * 60 * 1000)
    const twoWeeksAgo = new Date(Date.now() - 14 * 24 * 60 * 60 * 1000)

    // This week's sessions
    const thisWeek = await db.query(`
        SELECT
            COUNT(*)                                  AS sessions,
            COALESCE(AVG(score_percentage), 0)        AS avg_score
        FROM practice_sessions
        WHERE student_id = $1
          AND status = 'completed'
          AND completed_at >= $2
    `, [studentId, oneWeekAgo])

    // Last week's sessions (for comparison)
    const lastWeek = await db.query(`
        SELECT COALESCE(AVG(score_percentage), 0) AS avg_score
        FROM practice_sessions
        WHERE student_id = $1
          AND status = 'completed'
          AND completed_at >= $2
          AND completed_at <  $3
    `, [studentId, twoWeeksAgo, oneWeekAgo])

    // Streak (days with at least one session in last 30 days)
    const streakResult = await db.query(`
        SELECT COUNT(DISTINCT DATE(completed_at)) AS streak
        FROM practice_sessions
        WHERE student_id = $1
          AND status = 'completed'
          AND completed_at >= NOW() - INTERVAL '30 days'
    `, [studentId])

    // Weak topics (accuracy < 60%, most recent data)
    const weakTopics = await db.query(`
        SELECT
            t.name  AS topic_name,
            CASE WHEN sts.total_attempted > 0
                 THEN ROUND((sts.total_correct::numeric / sts.total_attempted) * 100, 1)
                 ELSE 0
            END     AS accuracy_percentage
        FROM student_topic_stats sts
        JOIN topics t ON t.id = sts.topic_id
        WHERE sts.student_id = $1
          AND sts.total_attempted > 0
          AND (sts.total_correct::numeric / sts.total_attempted) < 0.6
        ORDER BY accuracy_percentage ASC
        LIMIT 3
    `, [studentId])

    return {
        sessions:     parseInt(thisWeek.rows[0].sessions)  || 0,
        avgScore:     parseFloat(thisWeek.rows[0].avg_score) || 0,
        prevAvgScore: parseFloat(lastWeek.rows[0].avg_score) || 0,
        streak:       parseInt(streakResult.rows[0].streak)  || 0,
        weakTopics:   weakTopics.rows,
        badges:       [],   // extend later if needed
    }
}

// ── Main job ──────────────────────────────────────────────────────────────────
async function runWeeklyReports() {
    console.log('[WeeklyReport] Starting weekly report job...')
    let sent = 0, failed = 0

    try {
        const parents = await getParentsWithStudents()
        console.log(`[WeeklyReport] Found ${parents.length} parents to report to`)

        for (const parent of parents) {
            try {
                // Get all students for this parent
                const studentsResult = await db.query(
                    `SELECT id, first_name FROM students WHERE parent_id = $1 ORDER BY id`,
                    [parent.parent_id]
                )

                if (studentsResult.rows.length === 0) continue

                // Build stats for each student
                const students = await Promise.all(
                    studentsResult.rows.map(async (s) => {
                        const stats = await getStudentWeeklyStats(s.id)
                        return { name: s.first_name, ...stats }
                    })
                )

                // Only send if at least one student had activity this week
                const hasActivity = students.some(s => s.sessions > 0)
                if (!hasActivity) {
                    console.log(`[WeeklyReport] Skipping ${parent.email} — no activity this week`)
                    continue
                }

                await emailSvc.sendWeeklyReport({
                    to:         parent.email,
                    parentName: parent.parent_name,
                    students,
                })

                sent++
                console.log(`[WeeklyReport] ✓ Sent to ${parent.email}`)

                // Small delay between emails to avoid Gmail rate limits
                await new Promise(r => setTimeout(r, 500))

            } catch (err) {
                failed++
                console.error(`[WeeklyReport] ✗ Failed for ${parent.email}:`, err.message)
            }
        }

        console.log(`[WeeklyReport] Done — ${sent} sent, ${failed} failed`)
    } catch (err) {
        console.error('[WeeklyReport] Job failed:', err.message)
    }
}

// ── Schedule: Every Sunday at 18:00 ──────────────────────────────────────────
// Cron format: second(opt) minute hour day-of-month month day-of-week
// '0 18 * * 0' = 18:00 every Sunday
cron.schedule('0 18 * * 0', () => {
    console.log('[WeeklyReport] Cron triggered — Sunday 18:00')
    runWeeklyReports()
}, {
    timezone: 'Europe/London',
})

console.log('[WeeklyReport] Job scheduled — runs every Sunday at 18:00 GMT')

// Export for manual trigger (e.g. from admin panel)
module.exports = { runWeeklyReports }

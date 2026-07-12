import { useState, useEffect } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'

const TASK_ICON = {
    handout: '📄',
    homework: '📝',
    other: '📋',
}

function fmtMins(m) {
    if (!m) return '—'
    return m < 60 ? `${m}m` : `${Math.floor(m / 60)}h ${m % 60}m`
}

export default function AssignmentsPage() {
    const { studentId } = useParams()
    const navigate = useNavigate()

    const [subjects, setSubjects] = useState([])
    const [subjectId, setSubjectId] = useState('')
    const [assignments, setAssignments] = useState([])
    const [assignmentId, setAssignmentId] = useState('')
    const [data, setData] = useState(null)
    const [loading, setLoading] = useState(false)
    const [error, setError] = useState('')

    useEffect(() => {
        api.get('/api/sessions/subjects')
            .then(r => {
                const list = r.data.subjects || r.data || []
                setSubjects(list)
                if (list.length) setSubjectId(String(list[0].id))
            })
            .catch(() => setError('Could not load subjects.'))
    }, [])

    useEffect(() => {
        if (!subjectId) return
        api.get('/api/assignments', { params: { subject_id: subjectId } })
            .then(r => {
                const list = r.data.assignments || []
                setAssignments(list)
                setAssignmentId(list.length ? String(list[0].id) : '')
                setData(null)
            })
            .catch(() => setError('Could not load assignments.'))
    }, [subjectId])

    const showTasks = () => {
        if (!assignmentId) return
        setLoading(true)
        setError('')
        api.get(`/api/assignments/${assignmentId}/tasks`, { params: { student_id: studentId } })
            .then(r => setData(r.data))
            .catch(() => setError('Could not load tasks.'))
            .finally(() => setLoading(false))
    }

    const handleTaskAction = async (task) => {
        if (task.effectively_locked || task.completed) return

        if (task.session_template || task.task_type === 'homework') {
            try {
                const res = await api.post(`/api/assignments/tasks/${task.id}/start`, { student_id: Number(studentId) })
                sessionStorage.setItem(`assignmentTask_${res.data.sessionId}`, JSON.stringify({
                    taskId: task.id,
                    studentId: Number(studentId),
                    assignmentId: Number(assignmentId),
                }))
                navigate(`/test/${res.data.sessionId}`)
            } catch (e) {
                setError(e.response?.data?.error || 'Could not start task session.')
            }
            return
        }

        try {
            await api.post(`/api/assignments/tasks/${task.id}/complete-handout`, {
                student_id: Number(studentId),
                time_taken_seconds: (task.estimated_minutes || 5) * 60,
            })
            showTasks()
        } catch (e) {
            setError(e.response?.data?.error || 'Could not mark task complete.')
        }
    }

    const assignment = data?.assignment
    const summary = data?.summary
    const tasks = data?.tasks || []
    const deadline = assignment ? new Date(assignment.deadline) : null
    const deadlineNear = deadline && (deadline - Date.now()) < 86400000 * 2

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 1100 }}>
                <DashboardHero
                    title="Assignments 📚"
                    subtitle="Weekly homework tasks, handouts, and drills tied to your course."
                    right={deadline && (
                        <span style={{ color: summary?.is_past_deadline || deadlineNear ? '#ef4444' : 'var(--clr-text-muted)', fontWeight: 700, fontSize: '0.9rem' }}>
                            Deadline: {deadline.toLocaleString('en-GB', { dateStyle: 'medium', timeStyle: 'short' })}
                        </span>
                    )}
                />

                <div className="card" style={{ marginBottom: '1.5rem', padding: '1.25rem' }}>
                    <div className="flex gap-md" style={{ flexWrap: 'wrap', alignItems: 'flex-end' }}>
                        <div>
                            <label className="form-label">Course</label>
                            <select className="form-input" value={subjectId} onChange={e => setSubjectId(e.target.value)}>
                                {subjects.map(s => <option key={s.id} value={s.id}>{s.name}</option>)}
                            </select>
                        </div>
                        <div>
                            <label className="form-label">Assignment</label>
                            <select className="form-input" value={assignmentId} onChange={e => setAssignmentId(e.target.value)}>
                                {assignments.map(a => <option key={a.id} value={a.id}>{a.title}</option>)}
                            </select>
                        </div>
                        <button type="button" className="btn btn-primary" onClick={showTasks} disabled={!assignmentId}>Show Tasks</button>
                    </div>
                </div>

                {error && <div className="alert alert-error">{error}</div>}
                {loading && <LoadingSpinner />}

                {summary && !loading && (
                    <>
                        <div className="card" style={{ marginBottom: '1.5rem', padding: '1.25rem' }}>
                            <div style={{ marginBottom: 12 }}>
                                <div className="flex justify-between text-sm" style={{ marginBottom: 6 }}>
                                    <span>Progress</span>
                                    <span>{summary.tasks_completed}/{summary.tasks_total} tasks · {fmtMins(summary.estimated_minutes_remaining)} left</span>
                                </div>
                                <div style={{ height: 8, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                                    <div style={{
                                        height: '100%', borderRadius: 99,
                                        width: `${summary.assignment_score_pct}%`,
                                        background: 'linear-gradient(90deg, #7c3aed, #14b8a6)',
                                    }} />
                                </div>
                            </div>
                            <div className="flex gap-lg" style={{ flexWrap: 'wrap', fontSize: '0.85rem' }}>
                                <span>📄 Docs {summary.handouts_done}/{summary.handouts_total}</span>
                                <span>📝 HW {summary.homework_done}/{summary.homework_total}</span>
                                <span style={{ color: summary.overdue_count ? '#ef4444' : 'inherit' }}>⏰ Overdue {summary.overdue_count}</span>
                                <span style={{ color: summary.late_count ? '#f59e0b' : 'inherit' }}>⚠ Late {summary.late_count}</span>
                                <span style={{ fontWeight: 800, color: '#7c3aed' }}>Score {summary.assignment_score_pct}%</span>
                            </div>
                        </div>

                        <div className="card" style={{ overflow: 'auto' }}>
                            <table style={{ width: '100%', borderCollapse: 'collapse', fontSize: '0.85rem' }}>
                                <thead>
                                    <tr style={{ textAlign: 'left', color: 'var(--clr-text-muted)', borderBottom: '1px solid var(--clr-border)' }}>
                                        <th style={{ padding: '0.75rem' }}>#</th>
                                        <th>Name</th>
                                        <th>Action</th>
                                        <th>Opt</th>
                                        <th>Duration</th>
                                        <th>Time taken</th>
                                        <th>Done</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {tasks.map(t => {
                                        const locked = t.effectively_locked && !t.completed
                                        return (
                                            <tr
                                                key={t.id}
                                                style={{
                                                    borderBottom: '1px solid var(--clr-border)',
                                                    opacity: locked ? 0.5 : 1,
                                                    pointerEvents: locked ? 'none' : 'auto',
                                                }}
                                            >
                                                <td style={{ padding: '0.75rem' }}>{t.task_order}</td>
                                                <td>{TASK_ICON[t.task_type] || '📋'} {t.name}</td>
                                                <td>
                                                    {locked ? '🔒' : t.completed ? '✓' : (
                                                        <button type="button" className="btn btn-ghost btn-sm" onClick={() => handleTaskAction(t)} title="Open task">👁</button>
                                                    )}
                                                </td>
                                                <td>{t.is_optional ? '☑' : '—'}</td>
                                                <td>{fmtMins(t.estimated_minutes)}</td>
                                                <td>{t.time_taken_seconds ? fmtMins(Math.round(t.time_taken_seconds / 60)) : '—'}</td>
                                                <td>{t.completed ? '✅' : '—'}</td>
                                            </tr>
                                        )
                                    })}
                                </tbody>
                            </table>
                        </div>
                    </>
                )}
            </div>
        </div>
    )
}

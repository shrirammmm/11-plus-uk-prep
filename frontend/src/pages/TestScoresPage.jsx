import { useState, useEffect } from 'react'
import { useParams, useNavigate, Link } from 'react-router-dom'
import {
    BarChart, Bar, Line, XAxis, YAxis, Tooltip, CartesianGrid,
    ResponsiveContainer, Legend,
} from 'recharts'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'

const ATTEMPT_OPTS = [
    { value: 'all', label: 'All attempts' },
    { value: 'all_full', label: 'Full tests (10+ Q)' },
    { value: 'last_full', label: 'Last attempt' },
    { value: 'first', label: 'First attempt' },
]

export default function TestScoresPage() {
    const { studentId } = useParams()
    const navigate = useNavigate()
    const { user } = useAuth()

    const [attemptFilter, setAttemptFilter] = useState('all')
    const [testType, setTestType] = useState('all')
    const [showCohort, setShowCohort] = useState(false)
    const [yearGroup, setYearGroup] = useState('')
    const [history, setHistory] = useState([])
    const [weekly, setWeekly] = useState([])
    const [cohort, setCohort] = useState([])
    const [siblings, setSiblings] = useState([])
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')

    useEffect(() => {
        setLoading(true)
        setError('')
        const params = { attempt_filter: attemptFilter, test_type: testType }
        Promise.all([
            api.get(`/api/analytics/test-scores/${studentId}/history`, { params }),
            api.get(`/api/analytics/test-scores/${studentId}/weekly`),
            user?.role === 'parent'
                ? api.get('/api/analytics/test-scores/student-comparison')
                : Promise.resolve({ data: { children: [] } }),
        ])
            .then(([hRes, wRes, sRes]) => {
                setHistory(hRes.data.history || [])
                setWeekly(wRes.data.weekly || [])
                setSiblings(sRes.data.children || [])
            })
            .catch(() => setError('Could not load test scores.'))
            .finally(() => setLoading(false))
    }, [studentId, attemptFilter, testType, user?.role])

    useEffect(() => {
        if (!showCohort || !yearGroup) { setCohort([]); return }
        api.get('/api/analytics/test-scores/cohort', { params: { year_group: yearGroup } })
            .then(r => setCohort(r.data.cohort || []))
            .catch(() => setCohort([]))
    }, [showCohort, yearGroup])

    const chartData = weekly.map(w => {
        const cohortRow = cohort.find(c => c.week_start === w.week_start || c.week_label === w.week_label)
        return {
            week: w.week_label,
            average: Number(w.average),
            cohort: cohortRow ? Number(cohortRow.cohort_average) : null,
            subject: w.subject,
        }
    })

    const exportCsv = () => {
        const q = new URLSearchParams({ attempt_filter: attemptFilter, test_type: testType })
        window.open(`${import.meta.env.VITE_API_URL || 'http://localhost:5000'}/api/analytics/test-scores/${studentId}/export.csv?${q}`, '_blank')
    }

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 960 }}>
                <DashboardHero
                    title="Test scores 📈"
                    subtitle="Historical performance, weekly averages, and sibling comparison."
                    right={(
                        <>
                            <button type="button" className="btn btn-ghost btn-sm" onClick={() => navigate(-1)}>← Back</button>
                            <button type="button" className="btn btn-outline btn-sm" onClick={exportCsv}>Export CSV</button>
                        </>
                    )}
                />

                <div className="card" style={{ marginBottom: '1.5rem', padding: '1rem' }}>
                    <div className="flex gap-md" style={{ flexWrap: 'wrap', alignItems: 'center' }}>
                        <select className="form-input" style={{ width: 'auto' }} value={attemptFilter} onChange={e => setAttemptFilter(e.target.value)}>
                            {ATTEMPT_OPTS.map(o => <option key={o.value} value={o.value}>{o.label}</option>)}
                        </select>
                        <select className="form-input" style={{ width: 'auto' }} value={testType} onChange={e => setTestType(e.target.value)}>
                            <option value="all">All types</option>
                            <option value="practice">Practice</option>
                            <option value="topic_drill">Topic drill</option>
                            <option value="mock">Mock</option>
                        </select>
                        <label className="flex items-center gap-sm text-sm">
                            <input type="checkbox" checked={showCohort} onChange={e => setShowCohort(e.target.checked)} />
                            Show cohort
                        </label>
                        {showCohort && (
                            <input className="form-input" style={{ width: 100 }} placeholder="Year" value={yearGroup} onChange={e => setYearGroup(e.target.value)} />
                        )}
                    </div>
                </div>

                {error && <div className="alert alert-error">{error}</div>}
                {loading ? <LoadingSpinner /> : (
                    <>
                        {siblings.length > 1 && (
                            <div className="card" style={{ marginBottom: '1.5rem', padding: '1rem' }}>
                                <h3 style={{ fontWeight: 800, marginBottom: '0.75rem' }}>Children comparison</h3>
                                <div className="flex gap-md" style={{ flexWrap: 'wrap' }}>
                                    {siblings.map(c => (
                                        <div key={c.student_id} className="glass" style={{ padding: '0.75rem 1rem', borderRadius: 12, minWidth: 140 }}>
                                            <p style={{ fontWeight: 700 }}>{c.name}</p>
                                            <p className="text-sm text-muted">{c.total_sessions} sessions</p>
                                            <p style={{ fontWeight: 800, color: '#7c3aed' }}>{c.avg_score}% avg</p>
                                            {String(c.student_id) !== String(studentId) && (
                                                <Link to={`/scores/${c.student_id}`} className="text-xs">View →</Link>
                                            )}
                                        </div>
                                    ))}
                                </div>
                            </div>
                        )}

                        <div className="card" style={{ marginBottom: '1.5rem', padding: '1rem', height: 320 }}>
                            <h3 style={{ fontWeight: 800, marginBottom: '0.75rem' }}>Weekly average</h3>
                            {chartData.length > 0 ? (
                                <ResponsiveContainer width="100%" height="85%">
                                    <BarChart data={chartData}>
                                        <CartesianGrid strokeDasharray="3 3" stroke="var(--clr-border)" />
                                        <XAxis dataKey="week" tick={{ fill: 'var(--clr-text-muted)', fontSize: 11 }} />
                                        <YAxis domain={[0, 100]} unit="%" tick={{ fill: 'var(--clr-text-muted)' }} />
                                        <Tooltip contentStyle={{ background: 'var(--clr-surface)', border: '1px solid var(--clr-border)' }} />
                                        <Legend />
                                        <Bar dataKey="average" name="You" fill="#7c3aed" radius={[4, 4, 0, 0]} />
                                        {showCohort && <Line type="monotone" dataKey="cohort" name="Cohort" stroke="#14b8a6" strokeWidth={2} dot={false} />}
                                    </BarChart>
                                </ResponsiveContainer>
                            ) : <p className="text-muted text-sm">No weekly data yet.</p>}
                        </div>

                        <div className="card" style={{ overflow: 'auto' }}>
                            <h3 style={{ fontWeight: 800, margin: '0 0 0.75rem', padding: '1rem 1rem 0' }}>Score history</h3>
                            <table style={{ width: '100%', borderCollapse: 'collapse', fontSize: '0.85rem' }}>
                                <thead>
                                    <tr style={{ color: 'var(--clr-text-muted)', borderBottom: '1px solid var(--clr-border)' }}>
                                        <th style={{ padding: '0.75rem 1rem' }}>Date</th>
                                        <th>Subject</th><th>Type</th><th>Score</th><th>Questions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {history.map(h => (
                                        <tr key={h.session_id} style={{ borderBottom: '1px solid var(--clr-border)' }}>
                                            <td style={{ padding: '0.75rem 1rem' }}>{new Date(h.date).toLocaleDateString('en-GB')}</td>
                                            <td>{h.subject}</td>
                                            <td>{h.test_type}</td>
                                            <td style={{ fontWeight: 800, color: Number(h.score_pct) >= 70 ? '#14b8a6' : '#f59e0b' }}>{h.score_pct}%</td>
                                            <td>{h.correct_count}/{h.total_questions}</td>
                                        </tr>
                                    ))}
                                </tbody>
                            </table>
                        </div>
                    </>
                )}
            </div>
        </div>
    )
}

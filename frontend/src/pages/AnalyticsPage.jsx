import { useState, useEffect } from 'react'
import { useParams } from 'react-router-dom'
import {
    RadarChart, Radar, PolarGrid, PolarAngleAxis, PolarRadiusAxis,
    BarChart, Bar, XAxis, YAxis, Tooltip, CartesianGrid,
    LineChart, Line, ResponsiveContainer, Legend,
} from 'recharts'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'

// Subject colour palette — matches StudentHomePage
const SUBJECT_COLORS = {
    'English':              { color: '#7c3aed', emoji: '📖' },
    'Mathematics':          { color: '#14b8a6', emoji: '🔢' },
    'Maths':                { color: '#14b8a6', emoji: '🔢' },
    'Verbal Reasoning':     { color: '#f59e0b', emoji: '🧩' },
    'Non-Verbal Reasoning': { color: '#06b6d4', emoji: '🔷' },
}

const ALL_SUBJECTS_KEY = 'All Subjects'

export default function AnalyticsPage() {
    const { studentId } = useParams()
    const [data, setData]       = useState(null)
    const [loading, setLoading] = useState(true)
    const [error, setError]     = useState('')
    const [activeSubject, setActiveSubject] = useState(ALL_SUBJECTS_KEY)

    useEffect(() => {
        api.get(`/api/analytics/student/${studentId}`)
            .then(r => setData(r.data))
            .catch(() => setError('Could not load analytics.'))
            .finally(() => setLoading(false))
    }, [studentId])

    if (loading) return (
        <div className="page-bg" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: '100vh' }}>
            <LoadingSpinner />
        </div>
    )

    if (error) return (
        <div className="page-bg">
            <Navbar />
            <div className="container section">
                <div className="alert alert-error">{error}</div>
            </div>
        </div>
    )

    // ── Derived data ─────────────────────────────────────────
    const allTopicStats = (data?.topicStats || []).map(t => {
        const attempted = Number(t.total_attempted) || 0
        const correct   = Number(t.total_correct)   || 0
        const fallback  = attempted > 0 ? (correct / attempted) * 100 : 0
        return {
            ...t,
            topic:          t.topic_name,
            subject:        t.subject_name || 'Unknown',
            accuracy:       Math.round(Number(t.accuracy_percentage) || fallback),
            total_attempted: attempted,
            total_correct:   correct,
        }
    })

    // Distinct subjects that have data
    const subjectsWithData = [...new Set(allTopicStats.map(t => t.subject))].sort()

    // Filter topic stats by active subject tab
    const filteredTopics = activeSubject === ALL_SUBJECTS_KEY
        ? allTopicStats
        : allTopicStats.filter(t => t.subject === activeSubject)

    const radarData = filteredTopics.map(t => ({ topic: t.topic, accuracy: t.accuracy }))

    // Session score history
    const sessionData = (data?.recentSessions || []).map(s => {
        const totalQ   = Number(s.total_questions) || 0
        const correctQ = Number(s.correct_count)   || 0
        const fallback = totalQ > 0 ? (correctQ / totalQ) * 100 : 0
        return {
            date:    new Date(s.started_at || s.completed_at || Date.now())
                        .toLocaleDateString('en-GB', { day: '2-digit', month: 'short' }),
            score:   Math.round(Number(s.score_percentage) || fallback),
            subject: s.subject_name || 'Unknown',
        }
    }).reverse()

    // Summary stats
    const totalSessions = data?.recentSessions?.length || 0
    const allScores     = sessionData.map(s => s.score)
    const avgScore      = allScores.length > 0
        ? allScores.reduce((a, b) => a + b, 0) / allScores.length : 0
    const bestScore     = allScores.length > 0 ? Math.max(...allScores) : 0

    // Per-subject summary cards
    const subjectSummary = subjectsWithData.map(subject => {
        const topics  = allTopicStats.filter(t => t.subject === subject)
        const avgAcc  = topics.length > 0
            ? Math.round(topics.reduce((s, t) => s + t.accuracy, 0) / topics.length) : 0
        const meta    = SUBJECT_COLORS[subject] || { color: '#7c3aed', emoji: '📚' }
        const weakCount = topics.filter(t => t.accuracy < 60).length
        return { subject, avgAcc, topicCount: topics.length, weakCount, ...meta }
    })

    // Weak topics (< 60%) in current filter
    const weakTopics = filteredTopics
        .filter(t => t.accuracy < 60)
        .sort((a, b) => a.accuracy - b.accuracy)

    // Strong topics (>= 80%) in current filter
    const strongTopics = filteredTopics
        .filter(t => t.accuracy >= 80)
        .sort((a, b) => b.accuracy - a.accuracy)

    const activeColor = activeSubject === ALL_SUBJECTS_KEY
        ? '#7c3aed'
        : (SUBJECT_COLORS[activeSubject]?.color || '#7c3aed')

    return (
        <div className="page-bg">
            <div className="orb orb-violet" style={{ opacity: 0.4 }} />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1 }}>
                <h1 className="display-md" style={{ marginBottom: '0.5rem' }}>📊 Performance Analytics</h1>
                <p className="text-muted" style={{ marginBottom: '2rem' }}>
                    A full breakdown of your practice history across all subjects.
                </p>

                {/* ── Top summary cards ── */}
                <div className="grid-4" style={{ marginBottom: '2rem' }}>
                    {[
                        { label: 'Sessions',       val: totalSessions,          icon: '📝' },
                        { label: 'Avg Score',      val: `${Math.round(avgScore)}%`,  icon: '🎯' },
                        { label: 'Best Score',     val: `${Math.round(bestScore)}%`, icon: '🏆' },
                        { label: 'Topics Covered', val: allTopicStats.length,    icon: '📚' },
                    ].map(c => (
                        <div key={c.label} className="card text-center">
                            <span style={{ fontSize: '2rem' }}>{c.icon}</span>
                            <p className="display-sm" style={{ margin: '0.5rem 0' }}>{c.val}</p>
                            <p className="text-muted text-sm">{c.label}</p>
                        </div>
                    ))}
                </div>

                {/* ── Per-subject summary row ── */}
                {subjectSummary.length > 0 && (
                    <div style={{
                        display: 'grid',
                        gridTemplateColumns: 'repeat(auto-fill, minmax(180px, 1fr))',
                        gap: '1rem',
                        marginBottom: '2rem',
                    }}>
                        {subjectSummary.map(s => (
                            <div key={s.subject} className="glass" style={{
                                borderRadius: 'var(--radius-md)', padding: '1rem',
                                border: `1.5px solid ${activeSubject === s.subject ? s.color : 'rgba(255,255,255,0.06)'}`,
                                cursor: 'pointer', transition: 'all 0.2s ease',
                            }} onClick={() => setActiveSubject(
                                activeSubject === s.subject ? ALL_SUBJECTS_KEY : s.subject
                            )}>
                                <div style={{ fontSize: '1.5rem', marginBottom: 6 }}>{s.emoji}</div>
                                <p style={{ fontWeight: 700, fontSize: '0.85rem', marginBottom: 4, color: s.color }}>
                                    {s.subject}
                                </p>
                                <p style={{ fontSize: '1.4rem', fontWeight: 800, color: s.color }}>
                                    {s.avgAcc}%
                                </p>
                                <p className="text-xs text-muted">{s.topicCount} topics · {s.weakCount} weak</p>
                                <div style={{ height: 4, borderRadius: 999, background: 'rgba(255,255,255,0.08)', marginTop: 8 }}>
                                    <div style={{ height: '100%', width: `${s.avgAcc}%`, borderRadius: 999, background: s.color }} />
                                </div>
                            </div>
                        ))}
                    </div>
                )}

                {/* ── Subject filter tabs ── */}
                <div className="flex gap-sm" style={{ flexWrap: 'wrap', marginBottom: '1.5rem' }}>
                    <button
                        className={`btn btn-sm ${activeSubject === ALL_SUBJECTS_KEY ? 'btn-primary' : 'btn-ghost'}`}
                        onClick={() => setActiveSubject(ALL_SUBJECTS_KEY)}
                    >
                        🌐 All Subjects
                    </button>
                    {subjectsWithData.map(subject => {
                        const meta = SUBJECT_COLORS[subject] || { emoji: '📚', color: '#7c3aed' }
                        return (
                            <button
                                key={subject}
                                className={`btn btn-sm ${activeSubject === subject ? 'btn-primary' : 'btn-ghost'}`}
                                style={activeSubject === subject ? { background: meta.color, borderColor: meta.color } : {}}
                                onClick={() => setActiveSubject(subject)}
                            >
                                {meta.emoji} {subject}
                            </button>
                        )
                    })}
                </div>

                {/* ── Charts row ── */}
                <div className="grid-2" style={{ marginBottom: '2rem' }}>
                    {/* Radar / Topic Accuracy */}
                    <div className="card">
                        <h2 className="display-sm" style={{ marginBottom: '0.25rem' }}>Topic Accuracy</h2>
                        <p className="text-muted text-xs" style={{ marginBottom: '1rem' }}>
                            {activeSubject === ALL_SUBJECTS_KEY ? 'All subjects' : activeSubject}
                        </p>
                        {radarData.length > 0 ? (
                            <ResponsiveContainer width="100%" height={280}>
                                <RadarChart data={radarData}>
                                    <PolarGrid stroke="rgba(255,255,255,0.1)" />
                                    <PolarAngleAxis
                                        dataKey="topic"
                                        tick={{ fill: '#9ca3af', fontSize: radarData.length > 8 ? 9 : 11 }}
                                    />
                                    <PolarRadiusAxis angle={30} domain={[0, 100]} tick={{ fill: '#6b7280', fontSize: 10 }} />
                                    <Radar
                                        name="Accuracy" dataKey="accuracy"
                                        stroke={activeColor} fill={activeColor} fillOpacity={0.35}
                                    />
                                </RadarChart>
                            </ResponsiveContainer>
                        ) : (
                            <p className="text-muted text-sm">No data yet — complete some sessions first.</p>
                        )}
                    </div>

                    {/* Session score history */}
                    <div className="card">
                        <h2 className="display-sm" style={{ marginBottom: '1rem' }}>Session Scores</h2>
                        {sessionData.length > 0 ? (
                            <ResponsiveContainer width="100%" height={280}>
                                <BarChart data={sessionData}>
                                    <CartesianGrid strokeDasharray="3 3" stroke="rgba(255,255,255,0.07)" />
                                    <XAxis dataKey="date"  tick={{ fill: '#9ca3af', fontSize: 11 }} />
                                    <YAxis domain={[0, 100]} unit="%" tick={{ fill: '#9ca3af', fontSize: 11 }} />
                                    <Tooltip
                                        contentStyle={{ background: '#1a1340', border: '1px solid rgba(255,255,255,0.1)', borderRadius: 8 }}
                                        labelStyle={{ color: '#f1f0ff' }}
                                        itemStyle={{ color: '#a78bfa' }}
                                        formatter={(val, _, props) => [`${val}%`, props.payload?.subject || 'Score']}
                                    />
                                    <Bar dataKey="score" fill={activeColor} radius={[4, 4, 0, 0]} />
                                </BarChart>
                            </ResponsiveContainer>
                        ) : (
                            <p className="text-muted text-sm">No sessions yet.</p>
                        )}
                    </div>
                </div>

                {/* ── Topic breakdown table ── */}
                {filteredTopics.length > 0 && (
                    <div className="card" style={{ marginBottom: '2rem' }}>
                        <h2 className="display-sm" style={{ marginBottom: '1rem' }}>
                            📋 Topic Breakdown
                            {activeSubject !== ALL_SUBJECTS_KEY && (
                                <span style={{
                                    marginLeft: '0.75rem', fontSize: '0.75rem', fontWeight: 600,
                                    padding: '2px 10px', borderRadius: 12,
                                    background: `${activeColor}22`, color: activeColor,
                                    border: `1px solid ${activeColor}55`,
                                }}>
                                    {activeSubject}
                                </span>
                            )}
                        </h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem' }}>
                            {filteredTopics
                                .sort((a, b) => a.accuracy - b.accuracy)
                                .map(t => {
                                    const color = t.accuracy >= 70 ? 'var(--clr-teal)'
                                                : t.accuracy >= 40 ? 'var(--clr-amber)'
                                                : '#ef4444'
                                    const subjectMeta = SUBJECT_COLORS[t.subject] || { emoji: '📚' }
                                    return (
                                        <div key={t.topic} style={{
                                            display: 'grid',
                                            gridTemplateColumns: '1fr auto auto',
                                            alignItems: 'center',
                                            gap: '1rem',
                                            padding: '0.75rem 1rem',
                                            borderRadius: 'var(--radius-sm)',
                                            background: 'rgba(255,255,255,0.03)',
                                        }}>
                                            <div>
                                                <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 4 }}>
                                                    <span style={{ fontWeight: 600, fontSize: '0.9rem' }}>{t.topic}</span>
                                                    {activeSubject === ALL_SUBJECTS_KEY && (
                                                        <span style={{
                                                            fontSize: '0.65rem', padding: '1px 7px', borderRadius: 10,
                                                            background: `${SUBJECT_COLORS[t.subject]?.color || '#7c3aed'}22`,
                                                            color: SUBJECT_COLORS[t.subject]?.color || '#7c3aed',
                                                            border: `1px solid ${SUBJECT_COLORS[t.subject]?.color || '#7c3aed'}44`,
                                                        }}>
                                                            {subjectMeta.emoji} {t.subject}
                                                        </span>
                                                    )}
                                                </div>
                                                <div style={{ height: 5, borderRadius: 999, background: 'rgba(255,255,255,0.08)' }}>
                                                    <div style={{
                                                        height: '100%', width: `${t.accuracy}%`,
                                                        borderRadius: 999, background: color,
                                                    }} />
                                                </div>
                                            </div>
                                            <span className="text-xs text-muted">
                                                {t.total_correct}/{t.total_attempted}
                                            </span>
                                            <span style={{
                                                fontWeight: 800, fontSize: '0.95rem',
                                                color, minWidth: 42, textAlign: 'right',
                                            }}>
                                                {t.accuracy}%
                                            </span>
                                        </div>
                                    )
                                })}
                        </div>
                    </div>
                )}

                {/* ── Needs Improvement ── */}
                {weakTopics.length > 0 && (
                    <div className="card" style={{ marginBottom: '2rem' }}>
                        <h2 className="display-sm" style={{ marginBottom: '1rem' }}>⚠️ Needs Improvement</h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem' }}>
                            {weakTopics.map(t => (
                                <div key={t.topic} style={{
                                    display: 'flex', alignItems: 'center', gap: '1rem',
                                    padding: '0.75rem 1rem', borderRadius: 'var(--radius-sm)',
                                    background: 'rgba(239,68,68,0.06)',
                                    border: '1px solid rgba(239,68,68,0.15)',
                                }}>
                                    <span style={{ flex: 1, fontWeight: 500, fontSize: '0.9rem' }}>
                                        {t.topic}
                                    </span>
                                    {activeSubject === ALL_SUBJECTS_KEY && (
                                        <span style={{
                                            fontSize: '0.65rem', padding: '1px 7px', borderRadius: 10,
                                            background: `${SUBJECT_COLORS[t.subject]?.color || '#7c3aed'}22`,
                                            color: SUBJECT_COLORS[t.subject]?.color || '#7c3aed',
                                        }}>
                                            {t.subject}
                                        </span>
                                    )}
                                    <span style={{
                                        fontWeight: 700, fontSize: '0.85rem',
                                        padding: '3px 10px', borderRadius: 10,
                                        background: 'rgba(239,68,68,0.15)', color: '#ef4444',
                                        border: '1px solid rgba(239,68,68,0.3)',
                                    }}>
                                        {t.accuracy}%
                                    </span>
                                </div>
                            ))}
                        </div>
                    </div>
                )}

                {/* ── Strengths ── */}
                {strongTopics.length > 0 && (
                    <div className="card">
                        <h2 className="display-sm" style={{ marginBottom: '1rem' }}>🌟 Your Strengths</h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem' }}>
                            {strongTopics.map(t => (
                                <div key={t.topic} style={{
                                    display: 'flex', alignItems: 'center', gap: '1rem',
                                    padding: '0.75rem 1rem', borderRadius: 'var(--radius-sm)',
                                    background: 'rgba(20,184,166,0.06)',
                                    border: '1px solid rgba(20,184,166,0.15)',
                                }}>
                                    <span style={{ flex: 1, fontWeight: 500, fontSize: '0.9rem' }}>
                                        {t.topic}
                                    </span>
                                    {activeSubject === ALL_SUBJECTS_KEY && (
                                        <span style={{
                                            fontSize: '0.65rem', padding: '1px 7px', borderRadius: 10,
                                            background: `${SUBJECT_COLORS[t.subject]?.color || '#14b8a6'}22`,
                                            color: SUBJECT_COLORS[t.subject]?.color || '#14b8a6',
                                        }}>
                                            {t.subject}
                                        </span>
                                    )}
                                    <span style={{
                                        fontWeight: 700, fontSize: '0.85rem',
                                        padding: '3px 10px', borderRadius: 10,
                                        background: 'rgba(20,184,166,0.15)', color: 'var(--clr-teal)',
                                        border: '1px solid rgba(20,184,166,0.3)',
                                    }}>
                                        {t.accuracy}%
                                    </span>
                                </div>
                            ))}
                        </div>
                    </div>
                )}

                {/* Empty state */}
                {allTopicStats.length === 0 && !loading && (
                    <div className="card" style={{ textAlign: 'center', padding: '3rem' }}>
                        <p style={{ fontSize: '3rem', marginBottom: '1rem' }}>📭</p>
                        <h3 style={{ marginBottom: '0.5rem' }}>No data yet</h3>
                        <p className="text-muted text-sm">Complete some practice sessions to see your analytics here.</p>
                    </div>
                )}
            </div>
        </div>
    )
}

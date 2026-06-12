import { useState, useEffect } from 'react'
import { useParams, useNavigate, Link } from 'react-router-dom'
import {
    RadarChart, Radar, PolarGrid, PolarAngleAxis, PolarRadiusAxis,
    BarChart, Bar, XAxis, YAxis, Tooltip, CartesianGrid,
    ResponsiveContainer,
} from 'recharts'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'
import {
    STATUS_COLOR, statusOf, lmPaletteAt, LM_SUBJECT_EMOJI,
    ProgressRing, MiniBar, StatusBadge, LearningMapLegend,
    lmStatBoxStyle, lmHeaderPillStyle, lmPanelStyle, lmCardStyle, LmFilterChip, lmBackBtnStyle,
} from '../components/LearningMapUi'

const ALL_SUBJECTS_KEY = 'All Subjects'

const ANALYTICS_LEGEND = [
    { color: '#639922', label: 'Strong (≥70%)' },
    { color: '#BA7517', label: 'Developing' },
    { color: '#888780', label: 'Needs focus' },
]

export default function AnalyticsPage() {
    const { studentId } = useParams()
    const navigate = useNavigate()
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
        <div className="page-bg" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: '100vh', position: 'relative' }}>
            <DashboardBackdrop />
            <div style={{ position: 'relative', zIndex: 1 }}>
                <LoadingSpinner />
            </div>
        </div>
    )

    if (error) return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ position: 'relative', zIndex: 1 }}>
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
    const subjectSummary = subjectsWithData.map((subject, idx) => {
        const topics  = allTopicStats.filter(t => t.subject === subject)
        const avgAcc  = topics.length > 0
            ? Math.round(topics.reduce((s, t) => s + t.accuracy, 0) / topics.length) : 0
        const palette = lmPaletteAt(idx)
        const weakCount = topics.filter(t => t.accuracy < 60).length
        const emoji = LM_SUBJECT_EMOJI[subject] || '📚'
        return { subject, avgAcc, topicCount: topics.length, weakCount, palette, emoji }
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
        ? lmPaletteAt(0).bg
        : (subjectSummary.find(s => s.subject === activeSubject)?.palette.bg || lmPaletteAt(0).bg)

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />

            <div className="container section" style={{ maxWidth: 960, margin: '0 auto', position: 'relative', zIndex: 1 }}>

                <DashboardHero
                    title="Performance analytics 📊"
                    subtitle="Practice history and accuracy across subjects — same glass style as the parent dashboard."
                    right={(
                        <>
                            <button type="button" onClick={() => navigate(-1)} style={lmBackBtnStyle}>←</button>
                            <span style={lmHeaderPillStyle}>
                                Avg score: {Math.round(avgScore)}%
                            </span>
                            <Link to={`/mindmap/${studentId}`} style={{ ...lmHeaderPillStyle, textDecoration: 'none', color: 'var(--clr-text-muted)' }}>
                                🗺️ Learning map
                            </Link>
                        </>
                    )}
                />

                <LearningMapLegend items={ANALYTICS_LEGEND} />

                {/* Summary stat boxes */}
                <div style={{ display: 'flex', gap: 8, marginBottom: 20, flexWrap: 'wrap' }}>
                    {[
                        { label: 'Sessions', val: totalSessions },
                        { label: 'Avg score', val: `${Math.round(avgScore)}%` },
                        { label: 'Best score', val: `${Math.round(bestScore)}%` },
                        { label: 'Topics', val: allTopicStats.length },
                    ].map(({ label, val }) => (
                        <div key={label} style={{ ...lmStatBoxStyle, minWidth: 100 }}>
                            <div style={{ fontSize: 16, fontWeight: 500, color: 'var(--clr-text)' }}>{val}</div>
                            <div style={{ fontSize: 11, color: 'var(--clr-text-muted)', marginTop: 2 }}>{label}</div>
                        </div>
                    ))}
                </div>

                {/* Subject strip — mindmap-style cards */}
                {subjectSummary.length > 0 && (
                    <div style={{ display: 'flex', flexDirection: 'column', gap: 10, marginBottom: 20 }}>
                        {subjectSummary.map(s => (
                            <div
                                key={s.subject}
                                role="button"
                                tabIndex={0}
                                onKeyDown={(e) => {
                                    if (e.key === 'Enter' || e.key === ' ') {
                                        setActiveSubject(activeSubject === s.subject ? ALL_SUBJECTS_KEY : s.subject)
                                    }
                                }}
                                onClick={() => setActiveSubject(
                                    activeSubject === s.subject ? ALL_SUBJECTS_KEY : s.subject
                                )}
                                style={{
                                    ...lmCardStyle,
                                    display: 'flex', alignItems: 'center', gap: 12, padding: '12px 16px',
                                    cursor: 'pointer', userSelect: 'none',
                                    outline: activeSubject === s.subject ? `1.5px solid ${s.palette.border}` : 'none',
                                    background: activeSubject === s.subject ? s.palette.light : 'var(--clr-surface)',
                                }}
                            >
                                <div style={{
                                    width: 36, height: 36, borderRadius: 8, flexShrink: 0,
                                    background: s.palette.light, border: `0.5px solid ${s.palette.border}`,
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    fontSize: 18,
                                }}>{s.emoji}</div>
                                <span style={{ fontWeight: 500, fontSize: 14, flex: 1, color: 'var(--clr-text)' }}>
                                    {s.subject}
                                </span>
                                <ProgressRing pct={s.avgAcc} color={s.palette.bg} />
                                <span style={{ fontSize: 11, color: 'var(--clr-text-muted)', minWidth: 88, textAlign: 'right' }}>
                                    {s.topicCount} topics · {s.weakCount} weak
                                </span>
                                <span style={{
                                    fontSize: 14, color: 'var(--clr-text-muted)',
                                    transform: activeSubject === s.subject ? 'rotate(90deg)' : 'none',
                                    transition: 'transform 0.2s', display: 'inline-block',
                                }}>›</span>
                            </div>
                        ))}
                    </div>
                )}

                {/* Filter chips */}
                <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap', marginBottom: 20, alignItems: 'center' }}>
                    <span style={{ fontSize: 11, color: 'var(--clr-text-muted)', marginRight: 4 }}>Filter</span>
                    <LmFilterChip
                        active={activeSubject === ALL_SUBJECTS_KEY}
                        onClick={() => setActiveSubject(ALL_SUBJECTS_KEY)}
                        accentBorder={lmPaletteAt(0).border}
                        accentLight={lmPaletteAt(0).light}
                    >
                        All subjects
                    </LmFilterChip>
                    {subjectSummary.map(s => (
                        <LmFilterChip
                            key={s.subject}
                            active={activeSubject === s.subject}
                            onClick={() => setActiveSubject(activeSubject === s.subject ? ALL_SUBJECTS_KEY : s.subject)}
                            accentBorder={s.palette.border}
                            accentLight={s.palette.light}
                        >
                            {s.emoji} {s.subject}
                        </LmFilterChip>
                    ))}
                </div>

                {/* Charts */}
                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(300px, 1fr))', gap: 12, marginBottom: 20 }}>
                    <div style={lmPanelStyle}>
                        <h2 style={{ fontWeight: 500, fontSize: 15, margin: '0 0 4px', color: 'var(--clr-text)' }}>Topic accuracy</h2>
                        <p style={{ fontSize: 11, color: 'var(--clr-text-muted)', marginBottom: 12 }}>
                            {activeSubject === ALL_SUBJECTS_KEY ? 'All subjects' : activeSubject}
                        </p>
                        {radarData.length > 0 ? (
                            <ResponsiveContainer width="100%" height={280}>
                                <RadarChart data={radarData}>
                                    <PolarGrid stroke="var(--clr-border, rgba(128,128,128,0.2))" />
                                    <PolarAngleAxis
                                        dataKey="topic"
                                        tick={{ fill: 'var(--clr-text-muted)', fontSize: radarData.length > 8 ? 9 : 11 }}
                                    />
                                    <PolarRadiusAxis angle={30} domain={[0, 100]} tick={{ fill: 'var(--clr-text-muted)', fontSize: 10 }} />
                                    <Radar
                                        name="Accuracy" dataKey="accuracy"
                                        stroke={activeColor} fill={activeColor} fillOpacity={0.35}
                                    />
                                </RadarChart>
                            </ResponsiveContainer>
                        ) : (
                            <p style={{ fontSize: 12, color: 'var(--clr-text-muted)' }}>No topic data yet — complete some sessions first.</p>
                        )}
                    </div>

                    <div style={lmPanelStyle}>
                        <h2 style={{ fontWeight: 500, fontSize: 15, margin: '0 0 12px', color: 'var(--clr-text)' }}>Session scores</h2>
                        {sessionData.length > 0 ? (
                            <ResponsiveContainer width="100%" height={280}>
                                <BarChart data={sessionData}>
                                    <CartesianGrid strokeDasharray="3 3" stroke="var(--clr-border, rgba(128,128,128,0.15))" />
                                    <XAxis dataKey="date" tick={{ fill: 'var(--clr-text-muted)', fontSize: 11 }} />
                                    <YAxis domain={[0, 100]} unit="%" tick={{ fill: 'var(--clr-text-muted)', fontSize: 11 }} />
                                    <Tooltip
                                        contentStyle={{
                                            background: 'var(--clr-surface)', border: '0.5px solid var(--clr-border)',
                                            borderRadius: 10, fontSize: 12,
                                        }}
                                        formatter={(val, _, props) => [`${val}%`, props.payload?.subject || 'Score']}
                                    />
                                    <Bar dataKey="score" fill={activeColor} radius={[4, 4, 0, 0]} />
                                </BarChart>
                            </ResponsiveContainer>
                        ) : (
                            <p style={{ fontSize: 12, color: 'var(--clr-text-muted)' }}>No sessions yet.</p>
                        )}
                    </div>
                </div>

                {/* Topic breakdown */}
                {filteredTopics.length > 0 && (
                    <div style={{ ...lmPanelStyle, marginBottom: 20 }}>
                        <h2 style={{ fontWeight: 500, fontSize: 15, margin: '0 0 12px', color: 'var(--clr-text)' }}>
                            Topic breakdown
                            {activeSubject !== ALL_SUBJECTS_KEY && (
                                <span style={{
                                    marginLeft: 8, fontSize: 11, fontWeight: 500,
                                    padding: '2px 10px', borderRadius: 10,
                                    background: 'var(--clr-surface-2)', color: 'var(--clr-text-muted)',
                                    border: '0.5px solid var(--clr-border)',
                                }}>
                                    {activeSubject}
                                </span>
                            )}
                        </h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                            {filteredTopics
                                .sort((a, b) => a.accuracy - b.accuracy)
                                .map(t => {
                                    const st = statusOf(t.total_attempted, t.accuracy)
                                    const barColor = t.accuracy >= 70 ? '#639922' : t.accuracy >= 40 ? '#BA7517' : STATUS_COLOR.todo
                                    const subjIdx = subjectsWithData.indexOf(t.subject)
                                    const pal = lmPaletteAt(subjIdx >= 0 ? subjIdx : 0)
                                    return (
                                        <div
                                            key={`${t.subject}-${t.topic}`}
                                            style={{
                                                borderRadius: 8,
                                                padding: '10px 12px',
                                                border: '0.5px solid var(--clr-border, rgba(128,128,128,0.2))',
                                                background: 'var(--clr-surface-2, rgba(128,128,128,0.04))',
                                            }}
                                        >
                                            <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 6 }}>
                                                <span style={{
                                                    width: 8, height: 8, borderRadius: '50%',
                                                    background: STATUS_COLOR[st], flexShrink: 0,
                                                }} />
                                                <span style={{ fontSize: 13, fontWeight: 500, flex: 1, color: 'var(--clr-text)' }}>
                                                    {t.topic}
                                                </span>
                                                <StatusBadge sessions={t.total_attempted} accuracy={t.accuracy} />
                                                {activeSubject === ALL_SUBJECTS_KEY && (
                                                    <span style={{
                                                        fontSize: 10, padding: '2px 8px', borderRadius: 8,
                                                        background: pal.light, color: pal.bg, fontWeight: 500,
                                                        border: `0.5px solid ${pal.border}`,
                                                    }}>
                                                        {LM_SUBJECT_EMOJI[t.subject] || '📚'} {t.subject}
                                                    </span>
                                                )}
                                                <span style={{ fontSize: 12, fontWeight: 500, color: 'var(--clr-text-muted)', minWidth: 40, textAlign: 'right' }}>
                                                    {t.accuracy}%
                                                </span>
                                            </div>
                                            <MiniBar pct={t.accuracy} color={barColor} />
                                            <div style={{ fontSize: 10, color: 'var(--clr-text-muted)', marginTop: 4 }}>
                                                {t.total_correct}/{t.total_attempted} attempts
                                            </div>
                                        </div>
                                    )
                                })}
                        </div>
                    </div>
                )}

                {weakTopics.length > 0 && (
                    <div style={{ ...lmPanelStyle, marginBottom: 20 }}>
                        <h2 style={{ fontWeight: 500, fontSize: 15, margin: '0 0 12px', color: 'var(--clr-text)' }}>Needs improvement</h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
                            {weakTopics.map(t => {
                                const pal = lmPaletteAt(Math.max(0, subjectsWithData.indexOf(t.subject)))
                                return (
                                    <div
                                        key={`weak-${t.subject}-${t.topic}`}
                                        style={{
                                            display: 'flex', alignItems: 'center', gap: 10,
                                            padding: '8px 10px', borderRadius: 8,
                                            border: '0.5px solid rgba(153,60,29,0.25)',
                                            background: 'rgba(153,60,29,0.06)',
                                        }}
                                    >
                                        <span style={{ flex: 1, fontSize: 12, fontWeight: 500, color: 'var(--clr-text)' }}>{t.topic}</span>
                                        {activeSubject === ALL_SUBJECTS_KEY && (
                                            <span style={{
                                                fontSize: 10, padding: '2px 8px', borderRadius: 8,
                                                background: pal.light, color: pal.bg,
                                            }}>{t.subject}</span>
                                        )}
                                        <span style={{ fontSize: 12, fontWeight: 600, color: '#993C1D' }}>{t.accuracy}%</span>
                                    </div>
                                )
                            })}
                        </div>
                    </div>
                )}

                {strongTopics.length > 0 && (
                    <div style={lmPanelStyle}>
                        <h2 style={{ fontWeight: 500, fontSize: 15, margin: '0 0 12px', color: 'var(--clr-text)' }}>Strengths</h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
                            {strongTopics.map(t => {
                                const pal = lmPaletteAt(Math.max(0, subjectsWithData.indexOf(t.subject)))
                                return (
                                    <div
                                        key={`strong-${t.subject}-${t.topic}`}
                                        style={{
                                            display: 'flex', alignItems: 'center', gap: 10,
                                            padding: '8px 10px', borderRadius: 8,
                                            border: '0.5px solid rgba(15,110,86,0.3)',
                                            background: 'rgba(15,110,86,0.08)',
                                        }}
                                    >
                                        <span style={{ flex: 1, fontSize: 12, fontWeight: 500, color: 'var(--clr-text)' }}>{t.topic}</span>
                                        {activeSubject === ALL_SUBJECTS_KEY && (
                                            <span style={{
                                                fontSize: 10, padding: '2px 8px', borderRadius: 8,
                                                background: pal.light, color: pal.bg,
                                            }}>{t.subject}</span>
                                        )}
                                        <span style={{ fontSize: 12, fontWeight: 600, color: '#0F6E56' }}>{t.accuracy}%</span>
                                    </div>
                                )
                            })}
                        </div>
                    </div>
                )}

                {allTopicStats.length === 0 && !loading && (
                    <div style={{ ...lmPanelStyle, textAlign: 'center', padding: '2.5rem 1rem' }}>
                        <p style={{ fontSize: '2rem', marginBottom: 12 }}>📭</p>
                        <h3 style={{ fontSize: 16, fontWeight: 500, margin: '0 0 8px', color: 'var(--clr-text)' }}>No data yet</h3>
                        <p style={{ fontSize: 12, color: 'var(--clr-text-muted)', margin: 0 }}>
                            Complete practice sessions to see analytics here.
                        </p>
                    </div>
                )}
            </div>
        </div>
    )
}

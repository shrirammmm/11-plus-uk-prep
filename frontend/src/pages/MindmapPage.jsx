import { useState, useEffect } from 'react'
import { useParams, useNavigate, Navigate, Link } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'
import {
    fmtTime, statusOf, STATUS_COLOR, LM_SUBJECT_PALETTE,
    ProgressRing, MiniBar, StatusBadge, LearningMapLegend,
    lmCardStyle, lmPanelStyle, lmCloseBtnStyle, lmStatBoxStyle, lmHeaderPillStyle, lmBackBtnStyle,
} from '../components/LearningMapUi'

function DetailPanel({ item, onClose }) {
    if (!item) return null
    const { type, data, subjectColor } = item

    if (type === 'subtopic') {
        const acc = data.accuracy ?? 0
        const s = statusOf(data.sessions, data.accuracy)
        return (
            <div style={{ ...lmPanelStyle, marginTop: 12 }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 14 }}>
                    <span style={{ width: 10, height: 10, borderRadius: '50%',
                        background: STATUS_COLOR[s], flexShrink: 0 }} />
                    <span style={{ fontWeight: 500, fontSize: 15, flex: 1 }}>{data.name}</span>
                    <button type="button" onClick={onClose} style={lmCloseBtnStyle}>✕</button>
                </div>

                <div style={{ display: 'flex', gap: 8, marginBottom: 14 }}>
                    {[
                        { val: data.accuracy !== null ? `${data.accuracy}%` : '—', lbl: 'Accuracy' },
                        { val: data.sessions || 0, lbl: 'Sessions' },
                        { val: fmtTime(data.total_seconds), lbl: 'Time spent' },
                        { val: s === 'done' ? 'Mastered' : s === 'partial' ? 'In progress' : 'Not started', lbl: 'Status' },
                    ].map(({ val, lbl }) => (
                        <div key={lbl} style={lmStatBoxStyle}>
                            <div style={{ fontSize: 16, fontWeight: 500, color: 'var(--clr-text)' }}>{val}</div>
                            <div style={{ fontSize: 11, color: 'var(--clr-text-muted)', marginTop: 2 }}>{lbl}</div>
                        </div>
                    ))}
                </div>

                <div style={{ marginBottom: 6 }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 6 }}>
                        <span style={{ fontSize: 12, color: 'var(--clr-text-muted)', width: 70 }}>Accuracy</span>
                        <div style={{ flex: 1 }}><MiniBar pct={acc} color={STATUS_COLOR[s]} /></div>
                        <span style={{ fontSize: 11, color: 'var(--clr-text-muted)', width: 30, textAlign: 'right' }}>{acc}%</span>
                    </div>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                        <span style={{ fontSize: 12, color: 'var(--clr-text-muted)', width: 70 }}>Progress</span>
                        <div style={{ flex: 1 }}><MiniBar pct={s === 'done' ? 100 : s === 'partial' ? 50 : 0}
                            color={subjectColor.bg} /></div>
                        <span style={{ fontSize: 11, color: 'var(--clr-text-muted)', width: 30, textAlign: 'right' }}>
                            {s === 'done' ? '100' : s === 'partial' ? '50' : '0'}%
                        </span>
                    </div>
                </div>

                {data.sessions === 0 && (
                    <p style={{ fontSize: 12, color: 'var(--clr-text-muted)', marginTop: 10, lineHeight: 1.5 }}>
                        You haven't practised this subtopic yet. Start a session to begin tracking your progress here.
                    </p>
                )}
            </div>
        )
    }

    if (type === 'topic') {
        const done = data.attempted_subtopics
        const total = data.total_subtopics
        const pct = total ? Math.round((done / total) * 100) : 0
        return (
            <div style={{ ...lmPanelStyle, marginTop: 12 }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 14 }}>
                    <span style={{ fontWeight: 500, fontSize: 15, flex: 1 }}>{data.name}</span>
                    <button type="button" onClick={onClose} style={lmCloseBtnStyle}>✕</button>
                </div>
                <div style={{ display: 'flex', gap: 8, marginBottom: 14 }}>
                    {[
                        { val: data.avg_accuracy !== null ? `${data.avg_accuracy}%` : '—', lbl: 'Avg accuracy' },
                        { val: `${done}/${total}`, lbl: 'Subtopics' },
                        { val: fmtTime(data.total_seconds), lbl: 'Total time' },
                        { val: `${pct}%`, lbl: 'Complete' },
                    ].map(({ val, lbl }) => (
                        <div key={lbl} style={lmStatBoxStyle}>
                            <div style={{ fontSize: 16, fontWeight: 500, color: 'var(--clr-text)' }}>{val}</div>
                            <div style={{ fontSize: 11, color: 'var(--clr-text-muted)', marginTop: 2 }}>{lbl}</div>
                        </div>
                    ))}
                </div>
                <p style={{ fontSize: 12, color: 'var(--clr-text-muted)', marginBottom: 8 }}>Subtopics</p>
                <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
                    {data.subtopics.map(st => {
                        const s = statusOf(st.sessions, st.accuracy)
                        return (
                            <div key={st.id} style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                                <span style={{ width: 8, height: 8, borderRadius: '50%',
                                    background: STATUS_COLOR[s], flexShrink: 0 }} />
                                <span style={{ fontSize: 12, flex: 1, color: 'var(--clr-text)' }}>{st.name}</span>
                                <span style={{ fontSize: 11, color: 'var(--clr-text-muted)' }}>
                                    {st.accuracy !== null ? `${st.accuracy}%` : 'Not started'}
                                </span>
                            </div>
                        )
                    })}
                </div>
            </div>
        )
    }

    return null
}

export default function MindmapPage() {
    const { studentId } = useParams()
    const { user } = useAuth()
    const navigate = useNavigate()

    const [data, setData]             = useState(null)
    const [loading, setLoading]       = useState(true)
    const [error, setError]           = useState(null)
    const [openSubject, setOpenSubject] = useState(null)
    const [openTopic, setOpenTopic]   = useState(null)
    const [detail, setDetail]         = useState(null)

    useEffect(() => {
        if (!studentId) return
        setLoading(true)
        setError(null)
        api.get(`/api/analytics/mindmap/${studentId}`)
            .then(r => setData(r.data))
            .catch(() => setError('Could not load mindmap data.'))
            .finally(() => setLoading(false))
    }, [studentId])

    const toggleSubject = (id) => {
        setOpenSubject(prev => prev === id ? null : id)
        setOpenTopic(null)
        setDetail(null)
    }

    const toggleTopic = (subjectId, topicId, topicData, color) => {
        const same = openTopic && openTopic[0] === subjectId && openTopic[1] === topicId
        setOpenTopic(same ? null : [subjectId, topicId])
        setDetail(same ? null : { type: 'topic', data: topicData, subjectColor: color })
    }

    const showSubtopic = (st, color) => {
        setDetail({ type: 'subtopic', data: st, subjectColor: color })
    }

    if (user?.role === 'student' && studentId && Number(studentId) !== Number(user.studentId)) {
        return <Navigate to={`/student/${user.studentId}`} replace />
    }

    if (loading) return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div style={{ padding: 40, textAlign: 'center', color: 'var(--clr-text-muted)' }}>
                Loading your learning map…
            </div>
        </div>
    )

    if (error) return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div style={{ padding: 40, textAlign: 'center', color: 'var(--clr-text-muted)' }}>{error}</div>
        </div>
    )

    const overall = data?.overall ?? 0
    const subjects = data?.subjects ?? []

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ maxWidth: 760, margin: '0 auto', position: 'relative', zIndex: 1 }}>

                <DashboardHero
                    title="My learning map 🗺️"
                    subtitle="Open each subject to see topics and subtopics — progress comes straight from your completed sessions."
                    right={(
                        <>
                            <button type="button" onClick={() => navigate(-1)} style={lmBackBtnStyle}>←</button>
                            <Link to={`/assignments/${studentId}`} style={{ ...lmHeaderPillStyle, textDecoration: 'none' }}>📚 Assignments</Link>
                            <span style={lmHeaderPillStyle}>
                                Overall: {overall}% complete
                            </span>
                        </>
                    )}
                />

                <LearningMapLegend />

                <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                    {subjects.map((subj, si) => {
                        const color = LM_SUBJECT_PALETTE[si % LM_SUBJECT_PALETTE.length]
                        const totalSubs = subj.topics.reduce((a, t) => a + t.total_subtopics, 0)
                        const doneSubs  = subj.topics.reduce((a, t) => a + t.attempted_subtopics, 0)
                        const pct = totalSubs ? Math.round((doneSubs / totalSubs) * 100) : 0
                        const isOpen = openSubject === subj.id

                        return (
                            <div key={subj.id} style={lmCardStyle}>
                                <div
                                    role="button"
                                    tabIndex={0}
                                    onKeyDown={(e) => { if (e.key === 'Enter' || e.key === ' ') toggleSubject(subj.id) }}
                                    onClick={() => toggleSubject(subj.id)}
                                    style={{
                                        display: 'flex', alignItems: 'center', gap: 12, padding: '12px 16px',
                                        cursor: 'pointer', userSelect: 'none',
                                        transition: 'background 0.15s',
                                    }}
                                    onMouseEnter={e => { e.currentTarget.style.background = 'var(--clr-surface-2,rgba(128,128,128,0.06))' }}
                                    onMouseLeave={e => { e.currentTarget.style.background = 'transparent' }}
                                >
                                    <div style={{
                                        width: 36, height: 36, borderRadius: 8, flexShrink: 0,
                                        background: color.light, border: `0.5px solid ${color.border}`,
                                        display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    }}>
                                        <span style={{ fontSize: 16, fontWeight: 500, color: color.bg }}>
                                            {subj.name[0]}
                                        </span>
                                    </div>

                                    <span style={{ fontWeight: 500, fontSize: 14, flex: 1, color: 'var(--clr-text)' }}>
                                        {subj.name}
                                    </span>

                                    <ProgressRing pct={pct} color={color.bg} />

                                    <span style={{ fontSize: 11, color: 'var(--clr-text-muted)', minWidth: 70, textAlign: 'right' }}>
                                        {subj.topics.filter(t => t.attempted_subtopics > 0).length}/{subj.total_topics} topics
                                    </span>

                                    <span style={{
                                        fontSize: 14, color: 'var(--clr-text-muted)',
                                        transition: 'transform 0.2s',
                                        transform: isOpen ? 'rotate(90deg)' : 'none',
                                        display: 'inline-block',
                                    }}>›</span>
                                </div>

                                {isOpen && (
                                    <div style={{
                                        borderTop: '0.5px solid var(--clr-border, rgba(128,128,128,0.15))',
                                        padding: '10px 16px',
                                        display: 'flex', flexDirection: 'column', gap: 8,
                                    }}>
                                        {subj.topics.map(topic => {
                                            const tPct = topic.total_subtopics
                                                ? Math.round((topic.attempted_subtopics / topic.total_subtopics) * 100)
                                                : 0
                                            const isTopicOpen = openTopic
                                                && openTopic[0] === subj.id && openTopic[1] === topic.id
                                            const avg = topic.avg_accuracy ?? 0

                                            return (
                                                <div key={topic.id} style={{
                                                    borderRadius: 8,
                                                    border: `0.5px solid ${isTopicOpen ? color.border : 'transparent'}`,
                                                    background: isTopicOpen ? color.light : 'transparent',
                                                    transition: 'border-color 0.15s, background 0.15s',
                                                    overflow: 'hidden',
                                                }}>
                                                    <div
                                                        role="button"
                                                        tabIndex={0}
                                                        onKeyDown={(e) => {
                                                            if (e.key === 'Enter' || e.key === ' ') toggleTopic(subj.id, topic.id, topic, color)
                                                        }}
                                                        onClick={() => toggleTopic(subj.id, topic.id, topic, color)}
                                                        style={{
                                                            display: 'flex', flexDirection: 'column', gap: 4,
                                                            padding: '8px 10px', cursor: 'pointer',
                                                        }}
                                                    >
                                                        <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                                                            <span style={{ fontSize: 13, fontWeight: 500, flex: 1,
                                                                color: 'var(--clr-text)' }}>{topic.name}</span>
                                                            <StatusBadge sessions={topic.attempted_subtopics}
                                                                accuracy={topic.avg_accuracy} />
                                                            {topic.avg_accuracy !== null && (
                                                                <span style={{ fontSize: 11, color: 'var(--clr-text-muted)' }}>
                                                                    {topic.avg_accuracy}% acc
                                                                </span>
                                                            )}
                                                        </div>
                                                        <MiniBar pct={tPct}
                                                            color={avg >= 70 ? '#639922'
                                                                : topic.attempted_subtopics > 0 ? '#BA7517' : '#D3D1C7'} />
                                                        <div style={{ display: 'flex', justifyContent: 'space-between' }}>
                                                            <span style={{ fontSize: 10, color: 'var(--clr-text-muted)' }}>
                                                                {topic.attempted_subtopics}/{topic.total_subtopics} subtopics
                                                                {topic.total_seconds > 0 && ` · ${fmtTime(topic.total_seconds)}`}
                                                            </span>
                                                        </div>
                                                    </div>

                                                    {isTopicOpen && (
                                                        <div style={{
                                                            borderTop: `0.5px solid ${color.border}`,
                                                            padding: '10px 10px 12px',
                                                        }}>
                                                            <p style={{ fontSize: 11, color: 'var(--clr-text-muted)',
                                                                marginBottom: 8, fontWeight: 500 }}>
                                                                Subtopics — click for details
                                                            </p>
                                                            <div style={{
                                                                display: 'grid',
                                                                gridTemplateColumns: 'repeat(auto-fill, minmax(160px, 1fr))',
                                                                gap: 8,
                                                            }}>
                                                                {topic.subtopics.map(st => {
                                                                    const s = statusOf(st.sessions, st.accuracy)
                                                                    return (
                                                                        <div
                                                                            key={st.id}
                                                                            role="button"
                                                                            tabIndex={0}
                                                                            onKeyDown={(e) => {
                                                                                if (e.key === 'Enter' || e.key === ' ') {
                                                                                    e.stopPropagation()
                                                                                    showSubtopic(st, color)
                                                                                }
                                                                            }}
                                                                            onClick={(e) => { e.stopPropagation(); showSubtopic(st, color) }}
                                                                            style={{
                                                                                padding: '8px 10px', borderRadius: 8, cursor: 'pointer',
                                                                                border: '0.5px solid var(--clr-border, rgba(128,128,128,0.2))',
                                                                                background: 'var(--clr-surface)',
                                                                                transition: 'border-color 0.15s',
                                                                            }}
                                                                            onMouseEnter={e => { e.currentTarget.style.borderColor = color.border }}
                                                                            onMouseLeave={e => { e.currentTarget.style.borderColor = 'var(--clr-border, rgba(128,128,128,0.2))' }}
                                                                        >
                                                                            <div style={{ display: 'flex', alignItems: 'center',
                                                                                gap: 6, marginBottom: 5 }}>
                                                                                <span style={{
                                                                                    width: 8, height: 8, borderRadius: '50%',
                                                                                    background: STATUS_COLOR[s], flexShrink: 0,
                                                                                }} />
                                                                                <span style={{ fontSize: 11, fontWeight: 500, flex: 1,
                                                                                    lineHeight: 1.3, color: 'var(--clr-text)' }}>
                                                                                    {st.name}
                                                                                </span>
                                                                            </div>
                                                                            <MiniBar pct={st.accuracy || 0} color={STATUS_COLOR[s]} />
                                                                            <div style={{ display: 'flex', justifyContent: 'space-between',
                                                                                marginTop: 4 }}>
                                                                                <span style={{ fontSize: 10, color: 'var(--clr-text-muted)' }}>
                                                                                    {st.accuracy !== null ? `${st.accuracy}% acc` : 'Not started'}
                                                                                </span>
                                                                                <span style={{ fontSize: 10, color: 'var(--clr-text-muted)' }}>
                                                                                    {fmtTime(st.total_seconds)}
                                                                                </span>
                                                                            </div>
                                                                        </div>
                                                                    )
                                                                })}
                                                            </div>

                                                            {detail && detail.type === 'subtopic'
                                                                && topic.subtopics.some(st => st.id === detail.data.id) && (
                                                                <DetailPanel item={detail} onClose={() => setDetail(null)} />
                                                            )}
                                                        </div>
                                                    )}
                                                </div>
                                            )
                                        })}

                                        {detail && detail.type === 'topic'
                                            && subj.topics.some(t => t.id === detail.data.id) && (
                                            <DetailPanel item={detail} onClose={() => setDetail(null)} />
                                        )}
                                    </div>
                                )}
                            </div>
                        )
                    })}
                </div>
            </div>
        </div>
    )
}

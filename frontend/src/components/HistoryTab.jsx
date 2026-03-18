// frontend/src/components/HistoryTab.jsx
// Drop into StudentHomePage as the 📋 History tab
// Props: studentId (string)

import { useState, useEffect, useCallback } from 'react'
import api from '../api/api'
import LoadingSpinner from './LoadingSpinner'
import DiagramRenderer from './DiagramRenderer'

// ── helpers ──────────────────────────────────────────────────────────────────
function fmt(seconds) {
    if (!seconds) return null
    const m = Math.floor(seconds / 60), s = seconds % 60
    return m > 0 ? `${m}m ${s}s` : `${s}s`
}
function fmtDate(iso) {
    if (!iso) return '—'
    return new Date(iso).toLocaleDateString('en-GB', { day: 'numeric', month: 'short', year: 'numeric' })
}
function fmtTime(iso) {
    if (!iso) return ''
    return new Date(iso).toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit' })
}
function scoreColor(pct) {
    if (pct >= 80) return '#14b8a6'
    if (pct >= 60) return '#f59e0b'
    if (pct >= 40) return '#f97316'
    return '#ef4444'
}
function subjectColor(name) {
    if (!name) return '#7c3aed'
    if (name.includes('English'))     return '#7c3aed'
    if (name.includes('Math'))        return '#14b8a6'
    if (name.includes('Verbal'))      return '#f59e0b'
    if (name.includes('Non-Verbal'))  return '#06b6d4'
    return '#7c3aed'
}
function subjectEmoji(name) {
    if (!name) return '📚'
    if (name.includes('English'))     return '📖'
    if (name.includes('Math'))        return '🔢'
    if (name.includes('Verbal'))      return '🧩'
    if (name.includes('Non-Verbal'))  return '🔷'
    return '📚'
}

const SUBJECTS = ['All Subjects', 'English', 'Mathematics', 'Verbal Reasoning', 'Non-Verbal Reasoning']

// ── Main component ────────────────────────────────────────────────────────────
export default function HistoryTab({ studentId }) {
    const [sessions,     setSessions]     = useState([])
    const [loading,      setLoading]      = useState(true)
    const [error,        setError]        = useState('')
    const [page,         setPage]         = useState(1)
    const [totalPages,   setTotalPages]   = useState(1)
    const [total,        setTotal]        = useState(0)

    // Filters
    const [subjectFilter, setSubjectFilter] = useState('All Subjects')
    const [searchDate,    setSearchDate]    = useState('')

    // Detail view
    const [detailSession, setDetailSession] = useState(null)
    const [detailLoading, setDetailLoading] = useState(false)
    const [detailError,   setDetailError]   = useState('')

    const fetchHistory = useCallback(async (p = 1) => {
        setLoading(true); setError('')
        try {
            const res = await api.get(`/api/history/student/${studentId}?page=${p}&limit=20`)
            setSessions(res.data.sessions || [])
            setTotal(res.data.total || 0)
            setTotalPages(res.data.totalPages || 1)
            setPage(p)
        } catch {
            setError('Could not load test history.')
        } finally { setLoading(false) }
    }, [studentId])

    useEffect(() => { fetchHistory(1) }, [fetchHistory])

    // Client-side filter (server already sorted by date desc)
    const filtered = sessions.filter(s => {
        const matchSubject = subjectFilter === 'All Subjects' || s.subject_name === subjectFilter
        const matchDate    = !searchDate || fmtDate(s.completed_at).toLowerCase().includes(searchDate.toLowerCase())
        return matchSubject && matchDate
    })

    const openDetail = async (session) => {
        setDetailLoading(true); setDetailError(''); setDetailSession(null)
        try {
            const res = await api.get(`/api/history/session/${session.id}/detail`)
            setDetailSession(res.data)
        } catch {
            setDetailError('Could not load session details.')
        } finally { setDetailLoading(false) }
    }

    // ── Detail modal ────────────────────────────────────────────────────────
    if (detailLoading) return (
        <div style={{ textAlign: 'center', padding: '3rem' }}><LoadingSpinner /></div>
    )

    if (detailSession) return (
        <SessionDetail
            data={detailSession}
            onBack={() => setDetailSession(null)}
        />
    )

    // ── History list ────────────────────────────────────────────────────────
    return (
        <div style={{ animation: 'fadeSlideUp 0.3s ease' }}>

            {/* Header row */}
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '1.25rem', flexWrap: 'wrap', gap: 8 }}>
                <div>
                    <h2 style={{ fontWeight: 800, fontSize: '1.05rem', margin: 0, color: 'var(--clr-text)' }}>
                        📋 Test History
                    </h2>
                    <p style={{ fontSize: '0.78rem', color: 'var(--clr-text-muted)', margin: '3px 0 0' }}>
                        {total} completed test{total !== 1 ? 's' : ''}
                    </p>
                </div>
                {/* Search by date */}
                <div style={{ position: 'relative' }}>
                    <span style={{ position: 'absolute', left: 10, top: '50%', transform: 'translateY(-50%)', fontSize: '0.85rem', opacity: 0.4 }}>🔍</span>
                    <input
                        type="text"
                        placeholder="Search by date…"
                        value={searchDate}
                        onChange={e => setSearchDate(e.target.value)}
                        style={{ background: 'var(--clr-surface)', border: '1.5px solid var(--clr-border)', borderRadius: 10, padding: '0.5rem 0.75rem 0.5rem 2rem', color: 'var(--clr-text)', fontSize: '0.82rem', outline: 'none', width: 180, fontFamily: 'inherit' }}
                    />
                </div>
            </div>

            {/* Subject filter pills */}
            <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap', marginBottom: '1.25rem' }}>
                {SUBJECTS.map(s => (
                    <button key={s} onClick={() => setSubjectFilter(s)} style={{
                        padding: '0.35rem 0.85rem', borderRadius: 99, cursor: 'pointer',
                        fontWeight: 600, fontSize: '0.78rem', fontFamily: 'inherit',
                        background: subjectFilter === s ? 'rgba(124,58,237,0.2)' : 'var(--clr-surface)',
                        color: subjectFilter === s ? '#7c3aed' : 'var(--clr-text-muted)',
                        border: `1.5px solid ${subjectFilter === s ? 'rgba(124,58,237,0.45)' : 'var(--clr-border)'}`,
                        transition: 'all 0.2s ease',
                    }}>
                        {s === 'All Subjects' ? '📚 All' : `${subjectEmoji(s)} ${s}`}
                    </button>
                ))}
            </div>

            {error && <div className="alert alert-error" style={{ marginBottom: '1rem' }}>{error}</div>}
            {detailError && <div className="alert alert-error" style={{ marginBottom: '1rem' }}>{detailError}</div>}

            {loading ? <LoadingSpinner /> : filtered.length === 0 ? (
                <div style={{ textAlign: 'center', padding: '3rem', color: 'var(--clr-text-muted)' }}>
                    <div style={{ fontSize: '3rem', marginBottom: '0.75rem' }}>📭</div>
                    <p style={{ fontWeight: 600 }}>No tests found</p>
                    <p style={{ fontSize: '0.82rem', marginTop: 4 }}>
                        {subjectFilter !== 'All Subjects' ? `No ${subjectFilter} tests yet.` : 'Complete your first test to see it here!'}
                    </p>
                </div>
            ) : (
                <>
                    <div style={{ display: 'flex', flexDirection: 'column', gap: '0.75rem' }}>
                        {filtered.map(s => (
                            <SessionCard key={s.id} session={s} onOpen={() => openDetail(s)} />
                        ))}
                    </div>

                    {/* Pagination */}
                    {totalPages > 1 && (
                        <div style={{ display: 'flex', justifyContent: 'center', gap: 8, marginTop: '1.5rem' }}>
                            <button onClick={() => fetchHistory(page - 1)} disabled={page <= 1} style={{ padding: '0.4rem 1rem', borderRadius: 8, border: '1.5px solid var(--clr-border)', background: 'var(--clr-surface)', color: 'var(--clr-text-muted)', cursor: page <= 1 ? 'not-allowed' : 'pointer', opacity: page <= 1 ? 0.4 : 1, fontFamily: 'inherit', fontSize: '0.82rem' }}>
                                ← Prev
                            </button>
                            <span style={{ padding: '0.4rem 0.75rem', fontSize: '0.82rem', color: 'var(--clr-text-muted)' }}>
                                {page} / {totalPages}
                            </span>
                            <button onClick={() => fetchHistory(page + 1)} disabled={page >= totalPages} style={{ padding: '0.4rem 1rem', borderRadius: 8, border: '1.5px solid var(--clr-border)', background: 'var(--clr-surface)', color: 'var(--clr-text-muted)', cursor: page >= totalPages ? 'not-allowed' : 'pointer', opacity: page >= totalPages ? 0.4 : 1, fontFamily: 'inherit', fontSize: '0.82rem' }}>
                                Next →
                            </button>
                        </div>
                    )}
                </>
            )}
        </div>
    )
}

// ── Session Card ──────────────────────────────────────────────────────────────
function SessionCard({ session, onOpen }) {
    const score   = Math.round(session.score_percentage || 0)
    const color   = scoreColor(score)
    const sColor  = subjectColor(session.subject_name)
    const correct = session.correct_count || 0
    const total   = session.total_questions || 0
    const wrong   = total - correct
    const time    = fmt(session.time_taken_seconds)

    return (
        <button onClick={onOpen} style={{
            width: '100%', textAlign: 'left', cursor: 'pointer',
            background: 'var(--clr-surface)',
            border: '1.5px solid var(--clr-border)',
            borderRadius: 14, padding: '1rem 1.1rem',
            transition: 'all 0.2s ease', fontFamily: 'inherit',
        }}
            onMouseOver={e => { e.currentTarget.style.borderColor = sColor; e.currentTarget.style.transform = 'translateY(-1px)' }}
            onMouseOut={e => { e.currentTarget.style.borderColor = 'var(--clr-border)'; e.currentTarget.style.transform = 'translateY(0)' }}
        >
            <div style={{ display: 'flex', alignItems: 'center', gap: '0.9rem', flexWrap: 'wrap' }}>

                {/* Score circle */}
                <div style={{
                    width: 52, height: 52, borderRadius: '50%', flexShrink: 0,
                    background: `conic-gradient(${color} ${score * 3.6}deg, var(--clr-surface-2) 0deg)`,
                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                    position: 'relative',
                }}>
                    <div style={{ width: 38, height: 38, borderRadius: '50%', background: 'var(--clr-surface)', display: 'flex', alignItems: 'center', justifyContent: 'center', position: 'absolute' }}>
                        <span style={{ fontWeight: 900, fontSize: '0.75rem', color }}>{score}%</span>
                    </div>
                </div>

                {/* Main info */}
                <div style={{ flex: 1, minWidth: 0 }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 3, flexWrap: 'wrap' }}>
                        <span style={{ fontSize: '0.88rem', fontWeight: 700, color: 'var(--clr-text)' }}>
                            {subjectEmoji(session.subject_name)} {session.subject_name}
                        </span>
                        <span style={{
                            fontSize: '0.65rem', fontWeight: 700, padding: '2px 8px', borderRadius: 99,
                            background: `${sColor}18`, color: sColor, border: `1px solid ${sColor}44`,
                        }}>
                            {session.mode === 'topic_drill' ? '🎯 Drill' : '📝 Practice'}
                        </span>
                    </div>

                    {/* Stats row */}
                    <div style={{ display: 'flex', gap: '0.75rem', flexWrap: 'wrap', alignItems: 'center' }}>
                        <span style={{ fontSize: '0.75rem', color: '#14b8a6', fontWeight: 600 }}>✅ {correct} correct</span>
                        <span style={{ fontSize: '0.75rem', color: '#ef4444', fontWeight: 600 }}>❌ {wrong} wrong</span>
                        <span style={{ fontSize: '0.75rem', color: 'var(--clr-text-muted)' }}>📊 {total} questions</span>
                        {time && <span style={{ fontSize: '0.75rem', color: 'var(--clr-text-muted)' }}>⏱ {time}</span>}
                    </div>

                    {/* Topics */}
                    {session.topics_covered && (
                        <p style={{ fontSize: '0.7rem', color: 'var(--clr-text-dim)', margin: '4px 0 0', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap', maxWidth: 340 }}>
                            📌 {session.topics_covered}
                        </p>
                    )}
                </div>

                {/* Date + arrow */}
                <div style={{ textAlign: 'right', flexShrink: 0 }}>
                    <div style={{ fontSize: '0.78rem', fontWeight: 600, color: 'var(--clr-text)' }}>{fmtDate(session.completed_at)}</div>
                    <div style={{ fontSize: '0.68rem', color: 'var(--clr-text-dim)' }}>{fmtTime(session.completed_at)}</div>
                    <div style={{ fontSize: '0.7rem', color: 'var(--clr-text-muted)', marginTop: 4 }}>View →</div>
                </div>
            </div>
        </button>
    )
}

// ── Session Detail (full Q&A review) ─────────────────────────────────────────
function SessionDetail({ data, onBack }) {
    const { session, questions, topicBreakdown } = data
    const [expandedQ, setExpandedQ]   = useState(null)
    const [showOnly,  setShowOnly]    = useState('all') // all | wrong | correct
    const score   = Math.round(session.score_percentage || 0)
    const color   = scoreColor(score)
    const sColor  = subjectColor(session.subject_name)
    const time    = fmt(session.time_taken_seconds)

    const filtered = questions.filter(q => {
        if (showOnly === 'wrong')   return q.userAnswer && !q.userAnswer.is_correct
        if (showOnly === 'correct') return q.userAnswer?.is_correct
        return true
    })

    return (
        <div style={{ animation: 'fadeSlideUp 0.3s ease' }}>

            {/* Back button */}
            <button onClick={onBack} style={{ background: 'none', border: 'none', cursor: 'pointer', color: 'var(--clr-text-muted)', fontSize: '0.85rem', fontWeight: 600, marginBottom: '1rem', padding: 0, display: 'flex', alignItems: 'center', gap: 6, fontFamily: 'inherit' }}>
                ← Back to History
            </button>

            {/* Session hero */}
            <div className="card" style={{ marginBottom: '1.25rem', padding: '1.25rem' }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: '1rem', flexWrap: 'wrap', marginBottom: '1rem' }}>
                    {/* Big score ring */}
                    <div style={{ width: 72, height: 72, borderRadius: '50%', flexShrink: 0, background: `conic-gradient(${color} ${score * 3.6}deg, var(--clr-surface-2) 0deg)`, display: 'flex', alignItems: 'center', justifyContent: 'center', position: 'relative' }}>
                        <div style={{ width: 54, height: 54, borderRadius: '50%', background: 'var(--clr-surface)', display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', position: 'absolute' }}>
                            <span style={{ fontWeight: 900, fontSize: '1rem', color, lineHeight: 1 }}>{score}%</span>
                            <span style={{ fontSize: '0.55rem', color: 'var(--clr-text-dim)' }}>score</span>
                        </div>
                    </div>

                    <div style={{ flex: 1 }}>
                        <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 4, flexWrap: 'wrap' }}>
                            <h2 style={{ fontWeight: 800, fontSize: '1rem', margin: 0, color: 'var(--clr-text)' }}>
                                {subjectEmoji(session.subject_name)} {session.subject_name}
                            </h2>
                            <span style={{ fontSize: '0.65rem', padding: '2px 8px', borderRadius: 99, background: `${sColor}18`, color: sColor, border: `1px solid ${sColor}44`, fontWeight: 700 }}>
                                {session.mode === 'topic_drill' ? '🎯 Drill' : '📝 Practice'}
                            </span>
                        </div>
                        <div style={{ display: 'flex', gap: '0.75rem', flexWrap: 'wrap' }}>
                            <Chip icon="📅" text={`${fmtDate(session.completed_at)} at ${fmtTime(session.completed_at)}`} />
                            {time && <Chip icon="⏱" text={time} />}
                            <Chip icon="✅" text={`${session.correct_count}/${session.total_questions} correct`} color="#14b8a6" />
                        </div>
                    </div>
                </div>

                {/* Topic breakdown bar */}
                {topicBreakdown.length > 0 && (
                    <div>
                        <p style={{ fontSize: '0.75rem', fontWeight: 700, color: 'var(--clr-text-muted)', textTransform: 'uppercase', letterSpacing: '0.06em', marginBottom: 8 }}>Topic Breakdown</p>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
                            {topicBreakdown.map(t => (
                                <div key={t.name}>
                                    <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 3 }}>
                                        <span style={{ fontSize: '0.78rem', color: 'var(--clr-text)' }}>{t.name}</span>
                                        <span style={{ fontSize: '0.78rem', fontWeight: 700, color: scoreColor(t.pct) }}>{t.correct}/{t.total} · {t.pct}%</span>
                                    </div>
                                    <div style={{ height: 5, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                                        <div style={{ height: '100%', width: `${t.pct}%`, borderRadius: 99, background: scoreColor(t.pct), transition: 'width 0.6s ease' }} />
                                    </div>
                                </div>
                            ))}
                        </div>
                    </div>
                )}
            </div>

            {/* Filter pills */}
            <div style={{ display: 'flex', gap: 6, marginBottom: '1rem' }}>
                {[
                    { key: 'all',     label: `📋 All (${questions.length})` },
                    { key: 'wrong',   label: `❌ Mistakes (${questions.filter(q => q.userAnswer && !q.userAnswer.is_correct).length})` },
                    { key: 'correct', label: `✅ Correct (${questions.filter(q => q.userAnswer?.is_correct).length})` },
                ].map(f => (
                    <button key={f.key} onClick={() => setShowOnly(f.key)} style={{
                        padding: '0.38rem 0.85rem', borderRadius: 99, cursor: 'pointer',
                        fontWeight: 600, fontSize: '0.78rem', fontFamily: 'inherit',
                        background: showOnly === f.key ? 'rgba(124,58,237,0.2)' : 'var(--clr-surface)',
                        color: showOnly === f.key ? '#7c3aed' : 'var(--clr-text-muted)',
                        border: `1.5px solid ${showOnly === f.key ? 'rgba(124,58,237,0.45)' : 'var(--clr-border)'}`,
                        transition: 'all 0.2s ease',
                    }}>{f.label}</button>
                ))}
            </div>

            {/* Question list */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: '0.65rem' }}>
                {filtered.map((q, i) => (
                    <QuestionRow
                        key={q.id}
                        q={q}
                        index={questions.indexOf(q)}
                        isOpen={expandedQ === q.id}
                        onToggle={() => setExpandedQ(expandedQ === q.id ? null : q.id)}
                    />
                ))}
                {filtered.length === 0 && (
                    <div style={{ textAlign: 'center', padding: '2rem', color: 'var(--clr-text-muted)', fontSize: '0.88rem' }}>
                        No questions match this filter.
                    </div>
                )}
            </div>
        </div>
    )
}

// ── Question Row ──────────────────────────────────────────────────────────────
function QuestionRow({ q, index, isOpen, onToggle }) {
    const ua         = q.userAnswer
    const isCorrect  = ua?.is_correct
    const isSkipped  = !ua
    const borderClr  = isSkipped ? 'rgba(245,158,11,0.3)' : isCorrect ? 'rgba(20,184,166,0.25)' : 'rgba(239,68,68,0.3)'
    const bgClr      = isSkipped ? 'rgba(245,158,11,0.04)' : isCorrect ? 'rgba(20,184,166,0.04)' : 'rgba(239,68,68,0.04)'
    const statusClr  = isSkipped ? '#f59e0b' : isCorrect ? '#14b8a6' : '#ef4444'
    const statusText = isSkipped ? '⏭ Skipped' : isCorrect ? '✓ Correct' : '✗ Wrong'
    const time       = fmt(ua?.time_taken_seconds)

    return (
        <div style={{ borderRadius: 12, border: `1.5px solid ${borderClr}`, background: bgClr, overflow: 'hidden' }}>
            <button onClick={onToggle} style={{ width: '100%', textAlign: 'left', padding: '0.85rem 1rem', background: 'transparent', border: 'none', cursor: 'pointer', display: 'flex', alignItems: 'flex-start', gap: '0.75rem', fontFamily: 'inherit' }}>
                {/* Number badge */}
                <div style={{ width: 24, height: 24, borderRadius: '50%', background: statusClr, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '0.68rem', fontWeight: 800, color: '#fff', flexShrink: 0, marginTop: 1 }}>
                    {index + 1}
                </div>
                <div style={{ flex: 1, minWidth: 0 }}>
                    <p style={{ fontWeight: 600, fontSize: '0.88rem', color: 'var(--clr-text)', margin: '0 0 4px', lineHeight: 1.4 }}>
                        {q.question_text?.length > 120 ? q.question_text.slice(0, 120) + '…' : q.question_text}
                    </p>
                    <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap', alignItems: 'center' }}>
                        <span style={{ fontSize: '0.72rem', fontWeight: 700, color: statusClr }}>{statusText}</span>
                        {q.topic_name && <span style={{ fontSize: '0.65rem', padding: '1px 7px', borderRadius: 99, background: 'rgba(124,58,237,0.12)', color: '#7c3aed', border: '1px solid rgba(124,58,237,0.25)', fontWeight: 600 }}>{q.topic_name}</span>}
                        {time && <span style={{ fontSize: '0.65rem', color: 'var(--clr-text-dim)' }}>⏱ {time}</span>}
                    </div>
                </div>
                <span style={{ color: 'var(--clr-text-dim)', flexShrink: 0, fontSize: '0.8rem' }}>{isOpen ? '▲' : '▼'}</span>
            </button>

            {isOpen && (
                <div style={{ padding: '0 1rem 1rem', borderTop: `1px solid ${borderClr}` }}>

                    {/* Full question text if truncated */}
                    {q.question_text?.length > 120 && (
                        <p style={{ fontSize: '0.88rem', color: 'var(--clr-text)', marginBottom: '0.75rem', marginTop: '0.75rem', lineHeight: 1.5 }}>{q.question_text}</p>
                    )}

                    {q.image_description && (
                        <div style={{ marginTop: '0.75rem', marginBottom: '0.75rem' }}>
                            <DiagramRenderer imageDescription={q.image_description} />
                        </div>
                    )}

                    {/* Text/numerical answer */}
                    {!isSkipped && (!q.options || q.options.length === 0) && (
                        <div style={{ margin: '0.75rem 0', padding: '0.75rem', background: 'var(--clr-surface)', borderRadius: 8 }}>
                            <div style={{ fontSize: '0.75rem', color: 'var(--clr-text-muted)', marginBottom: 4 }}>Your answer</div>
                            <div style={{ fontWeight: 700, color: isCorrect ? '#14b8a6' : '#ef4444', fontSize: '0.9rem' }}>
                                {ua?.text_answer || '—'}
                            </div>
                        </div>
                    )}

                    {/* Multiple choice options */}
                    {q.options?.length > 0 && (
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 6, margin: '0.75rem 0' }}>
                            {q.options.map(opt => {
                                const isUserChoice = ua?.selected_answer_id === opt.id
                                const isCorrectOpt = opt.is_correct
                                let bg = 'var(--clr-surface)', border = 'var(--clr-border)'
                                if (isCorrectOpt)                  { bg = 'rgba(20,184,166,0.12)';  border = 'rgba(20,184,166,0.4)'  }
                                if (isUserChoice && !isCorrectOpt) { bg = 'rgba(239,68,68,0.12)';   border = 'rgba(239,68,68,0.4)'   }
                                return (
                                    <div key={opt.id} style={{ padding: '0.55rem 0.85rem', borderRadius: 8, background: bg, border: `1px solid ${border}`, display: 'flex', alignItems: 'center', gap: '0.5rem', fontSize: '0.85rem' }}>
                                        <span>{isCorrectOpt ? '✅' : isUserChoice ? '❌' : '○'}</span>
                                        <span style={{ flex: 1, color: 'var(--clr-text)' }}>{opt.option_text}</span>
                                        {isUserChoice && !isCorrectOpt && <span style={{ fontSize: '0.68rem', color: '#ef4444', flexShrink: 0 }}>Your answer</span>}
                                        {isCorrectOpt && <span style={{ fontSize: '0.68rem', color: '#14b8a6', flexShrink: 0 }}>✓ Correct</span>}
                                    </div>
                                )
                            })}
                        </div>
                    )}

                    {isSkipped && (
                        <div style={{ margin: '0.75rem 0', padding: '0.6rem 0.9rem', background: 'rgba(245,158,11,0.08)', border: '1px solid rgba(245,158,11,0.25)', borderRadius: 8, fontSize: '0.82rem', color: '#f59e0b' }}>
                            ⏭️ This question was skipped.
                        </div>
                    )}

                    {q.hint && (
                        <div style={{ padding: '0.55rem 0.85rem', background: 'rgba(245,158,11,0.07)', border: '1px solid rgba(245,158,11,0.2)', borderRadius: 8, fontSize: '0.82rem', marginBottom: 6 }}>
                            <strong style={{ color: '#f59e0b' }}>💡 Hint: </strong>
                            <span style={{ color: 'var(--clr-text-muted)' }}>{q.hint}</span>
                        </div>
                    )}

                    {q.explanation && (
                        <div style={{ padding: '0.65rem 0.9rem', background: 'rgba(124,58,237,0.07)', border: '1px solid rgba(124,58,237,0.25)', borderRadius: 8, fontSize: '0.82rem', lineHeight: 1.55 }}>
                            <strong style={{ color: '#7c3aed' }}>📖 Explanation: </strong>
                            <span style={{ color: 'var(--clr-text)' }}>{q.explanation}</span>
                        </div>
                    )}
                </div>
            )}
        </div>
    )
}

// ── Small helpers ─────────────────────────────────────────────────────────────
function Chip({ icon, text, color }) {
    return (
        <span style={{ fontSize: '0.72rem', color: color || 'var(--clr-text-muted)', display: 'inline-flex', alignItems: 'center', gap: 3 }}>
            {icon} {text}
        </span>
    )
}

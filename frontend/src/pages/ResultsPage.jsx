import { useState, useEffect } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import DiagramRenderer from '../components/DiagramRenderer'

// ── Helpers ──────────────────────────────────────────────
function formatTime(seconds) {
    if (!seconds || isNaN(seconds)) return null
    const m = Math.floor(seconds / 60)
    const s = seconds % 60
    return m > 0 ? `${m}m ${s}s` : `${s}s`
}

function getDifficulty(level) {
    const str = String(level ?? '').toLowerCase()
    if (str === '1' || str === 'easy')   return { label: 'Easy',   color: '#10b981' }
    if (str === '2' || str === 'medium') return { label: 'Medium', color: '#f59e0b' }
    if (str === '3' || str === 'hard')   return { label: 'Hard',   color: '#ef4444' }
    return null
}

// Improvement tips based on topic accuracy
function getImprovementTip(topic, pct) {
    if (pct >= 80) return `Great work on ${topic}! Keep practising to stay sharp.`
    if (pct >= 60) return `You're doing well in ${topic} but review your mistakes to push higher.`
    if (pct >= 40) return `${topic} needs more practice — try a focused drill on this topic.`
    return `${topic} is a weak area — spend extra time here before your next test.`
}

export default function ResultsPage() {
    const { sessionId } = useParams()
    const navigate = useNavigate()
    const { user } = useAuth()

    const [results, setResults] = useState(null)
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')
    const [activeTab, setActiveTab] = useState('overview')
    const [expandedQ, setExpandedQ] = useState(null)

    useEffect(() => {
        api.get(`/api/sessions/${sessionId}`)
            .then(res => setResults(res.data))
            .catch(() => setError('Could not load results.'))
            .finally(() => setLoading(false))
    }, [sessionId])

    if (loading) return (
        <div className="page-bg" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: '100vh' }}>
            <LoadingSpinner />
        </div>
    )

    if (error || !results) return (
        <div className="page-bg" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: '100vh' }}>
            <div className="card" style={{ textAlign: 'center', maxWidth: 400 }}>
                <p className="text-muted">{error || 'No results found.'}</p>
                <button className="btn btn-primary" style={{ marginTop: '1rem' }} onClick={() => navigate(-1)}>Go Back</button>
            </div>
        </div>
    )

    const session     = results.session || results
    const questions   = results.questions || []
    const userAnswers = results.savedAnswers || results.answers || []

    // Map answers by question id
    const answerMap = {}
    userAnswers.forEach(a => { answerMap[a.question_id || a.questionId] = a })

    const total    = questions.length || session.total_questions || 0
    const correct  = session.correct_count ?? userAnswers.filter(a => a.is_correct).length
    const skipped  = total - userAnswers.length
    const score    = total > 0 ? Math.round((correct / total) * 100) : 0
    const timeTaken = formatTime(session.time_taken_seconds)

    const grade = score >= 80 ? { label: 'Excellent!',  color: 'var(--clr-teal)',   emoji: '🏆' }
               : score >= 60 ? { label: 'Good Job!',    color: 'var(--clr-violet)', emoji: '🌟' }
               : score >= 40 ? { label: 'Keep Going!',  color: 'var(--clr-amber)',  emoji: '💪' }
               :               { label: 'Keep Trying',  color: '#ef4444',           emoji: '📚' }

    const homeRoute = user?.role === 'student'
        ? `/student/${user.studentId}`
        : '/dashboard'

    return (
        <div className="page-bg">
            <div className="orb orb-violet" style={{ opacity: 0.3, top: '-4rem', left: '-6rem' }} />
            <div className="orb orb-teal"   style={{ opacity: 0.25, bottom: '4rem', right: '-6rem' }} />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 800 }}>

                {/* ── Score Hero ── */}
                <div className="card" style={{ textAlign: 'center', marginBottom: '2rem' }}>
                    <ScoreRing score={score} grade={grade} />

                    <h1 className="display-md" style={{ marginTop: '1.25rem', marginBottom: '0.25rem' }}>
                        {grade.emoji} {grade.label}
                    </h1>
                    <p className="text-muted text-sm">
                        You answered <strong style={{ color: 'var(--clr-teal)' }}>{correct}</strong> out of{' '}
                        <strong>{total}</strong> questions correctly
                        {timeTaken && <> in <strong>{timeTaken}</strong></>}
                    </p>

                    {/* Stats row */}
                    <div className="flex gap-lg" style={{ justifyContent: 'center', marginTop: '1.5rem', flexWrap: 'wrap' }}>
                        <StatPill icon="✅" label="Correct"   value={correct}          color="var(--clr-teal)"   />
                        <StatPill icon="❌" label="Incorrect" value={total - correct - skipped} color="#ef4444"  />
                        <StatPill icon="⏭️" label="Skipped"  value={skipped}           color="var(--clr-amber)"  />
                        <StatPill icon="📊" label="Score"     value={`${score}%`}       color={grade.color}       />
                        {timeTaken && <StatPill icon="⏱" label="Time" value={timeTaken} />}
                    </div>

                    {/* Action buttons */}
                    <div className="flex gap-md" style={{ justifyContent: 'center', marginTop: '1.75rem', flexWrap: 'wrap' }}>
                        <button className="btn btn-primary" onClick={() => navigate(homeRoute)}>
                            🔄 Try Again
                        </button>
                        <button className="btn btn-ghost" onClick={() => navigate(homeRoute)}>
                            🏠 Home
                        </button>
                    </div>
                </div>

                {/* ── Tabs ── */}
                {questions.length > 0 && (
                    <>
                        <div className="flex gap-md" style={{ marginBottom: '1.25rem' }}>
                            {[
                                { key: 'overview',     label: '📊 Overview'         },
                                { key: 'review',       label: '📝 Question Review'  },
                                { key: 'improvement',  label: '🎯 Improvement Tips' },
                            ].map(tab => (
                                <button
                                    key={tab.key}
                                    className={`btn ${activeTab === tab.key ? 'btn-primary' : 'btn-ghost'} btn-sm`}
                                    onClick={() => setActiveTab(tab.key)}
                                >
                                    {tab.label}
                                </button>
                            ))}
                        </div>

                        {activeTab === 'overview'    && <OverviewTab    questions={questions} answerMap={answerMap} />}
                        {activeTab === 'review'      && <ReviewTab      questions={questions} answerMap={answerMap} expandedQ={expandedQ} setExpandedQ={setExpandedQ} />}
                        {activeTab === 'improvement' && <ImprovementTab questions={questions} answerMap={answerMap} />}
                    </>
                )}
            </div>
        </div>
    )
}

// ── Score Ring ────────────────────────────────────────────
function ScoreRing({ score, grade }) {
    const radius = 70
    const circ   = 2 * Math.PI * radius
    const offset = circ - (score / 100) * circ
    return (
        <div style={{ display: 'inline-flex', justifyContent: 'center', alignItems: 'center', position: 'relative' }}>
            <svg width="180" height="180" style={{ transform: 'rotate(-90deg)' }}>
                <circle cx="90" cy="90" r={radius} fill="none" stroke="rgba(255,255,255,0.08)" strokeWidth="14" />
                <circle cx="90" cy="90" r={radius} fill="none" stroke={grade.color} strokeWidth="14"
                    strokeDasharray={circ} strokeDashoffset={offset} strokeLinecap="round"
                    style={{ transition: 'stroke-dashoffset 1.2s ease' }}
                />
            </svg>
            <div style={{ position: 'absolute', textAlign: 'center' }}>
                <div style={{ fontSize: '2rem', fontWeight: 800, color: grade.color }}>{score}%</div>
                <div className="text-xs text-muted">Score</div>
            </div>
        </div>
    )
}

// ── Stat Pill ─────────────────────────────────────────────
function StatPill({ icon, label, value, color }) {
    return (
        <div style={{ textAlign: 'center', minWidth: 64 }}>
            <div style={{ fontSize: '1.3rem' }}>{icon}</div>
            <div style={{ fontWeight: 800, fontSize: '1.2rem', color: color || 'var(--clr-text)', marginTop: 2 }}>{value}</div>
            <div className="text-xs text-muted">{label}</div>
        </div>
    )
}

// ── Overview Tab ──────────────────────────────────────────
function OverviewTab({ questions, answerMap }) {
    // Group by topic_name (now available from enriched backend)
    const topicMap = {}
    questions.forEach(q => {
        const key = q.topic_name || q.subtopic_name || 'General'
        if (!topicMap[key]) topicMap[key] = { correct: 0, total: 0, skipped: 0 }
        topicMap[key].total++
        const a = answerMap[q.id]
        if (!a) { topicMap[key].skipped++; return }
        if (a.is_correct) topicMap[key].correct++
    })

    return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.75rem' }}>
            {Object.entries(topicMap).map(([topic, { correct, total, skipped }]) => {
                const answered = total - skipped
                const pct = answered > 0 ? Math.round((correct / total) * 100) : 0
                const color = pct >= 70 ? 'var(--clr-teal)' : pct >= 40 ? 'var(--clr-amber)' : '#ef4444'
                return (
                    <div key={topic} className="glass" style={{ borderRadius: 'var(--radius-md)', padding: '1rem' }}>
                        <div className="flex justify-between items-center" style={{ marginBottom: '0.5rem' }}>
                            <span style={{ fontWeight: 600 }}>{topic}</span>
                            <span style={{ fontWeight: 700, color }}>{pct}%</span>
                        </div>
                        <div style={{ height: 8, borderRadius: 999, background: 'rgba(255,255,255,0.08)' }}>
                            <div style={{ height: '100%', width: `${pct}%`, borderRadius: 999, background: color, transition: 'width 0.8s ease' }} />
                        </div>
                        <div className="flex gap-md" style={{ marginTop: '0.4rem' }}>
                            <span className="text-xs text-muted">✅ {correct}/{total} correct</span>
                            {skipped > 0 && <span className="text-xs" style={{ color: 'var(--clr-amber)' }}>⏭️ {skipped} skipped</span>}
                        </div>
                    </div>
                )
            })}
        </div>
    )
}

// ── Review Tab ────────────────────────────────────────────
function ReviewTab({ questions, answerMap, expandedQ, setExpandedQ }) {
    return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.75rem' }}>
            {questions.map((q, i) => {
                const userAnswer = answerMap[q.id]
                const isCorrect  = userAnswer?.is_correct
                const isSkipped  = !userAnswer
                const isOpen     = expandedQ === q.id
                const difficulty = getDifficulty(q.difficulty_level)
                const timeTaken  = formatTime(userAnswer?.time_taken_seconds)

                // Border colour: teal = correct, red = wrong, amber = skipped
                const borderColor = isSkipped ? 'rgba(245,158,11,0.3)'
                                  : isCorrect ? 'rgba(20,184,166,0.3)'
                                  : 'rgba(239,68,68,0.3)'

                return (
                    <div key={q.id} className="glass" style={{
                        borderRadius: 'var(--radius-md)',
                        border: `1.5px solid ${borderColor}`,
                        overflow: 'hidden',
                    }}>
                        {/* Header */}
                        <button
                            onClick={() => setExpandedQ(isOpen ? null : q.id)}
                            style={{
                                width: '100%', textAlign: 'left', padding: '1rem',
                                background: 'transparent', border: 'none', cursor: 'pointer',
                                display: 'flex', alignItems: 'flex-start', gap: '0.75rem',
                            }}
                        >
                            {/* Number bubble */}
                            <span style={{
                                width: 26, height: 26, borderRadius: '50%', flexShrink: 0,
                                background: isSkipped ? 'var(--clr-amber)' : isCorrect ? 'var(--clr-teal)' : '#ef4444',
                                display: 'flex', alignItems: 'center', justifyContent: 'center',
                                fontSize: '0.75rem', fontWeight: 700, color: '#fff',
                            }}>
                                {i + 1}
                            </span>

                            <div style={{ flex: 1 }}>
                                {/* Question text */}
                                <p style={{ fontWeight: 600, color: 'var(--clr-text)', lineHeight: 1.4 }}>
                                    {q.question_text}
                                </p>

                                {/* Meta row */}
                                <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginTop: 4, flexWrap: 'wrap' }}>
                                    {/* Status */}
                                    <span style={{ fontSize: '0.75rem', fontWeight: 700,
                                        color: isSkipped ? 'var(--clr-amber)' : isCorrect ? 'var(--clr-teal)' : '#ef4444' }}>
                                        {isSkipped ? '⏭️ Skipped' : isCorrect ? '✓ Correct' : '✗ Incorrect'}
                                    </span>

                                    {/* Difficulty badge */}
                                    {difficulty && (
                                        <span style={{
                                            fontSize: '0.65rem', padding: '2px 8px', borderRadius: 12,
                                            background: `${difficulty.color}33`, color: difficulty.color,
                                            fontWeight: 700, border: `1px solid ${difficulty.color}`,
                                        }}>
                                            {difficulty.label}
                                        </span>
                                    )}

                                    {/* Topic badge */}
                                    {q.topic_name && (
                                        <span style={{
                                            fontSize: '0.65rem', padding: '2px 8px', borderRadius: 12,
                                            background: 'rgba(139,92,246,0.15)', color: 'var(--clr-violet)',
                                            fontWeight: 600, border: '1px solid rgba(139,92,246,0.3)',
                                        }}>
                                            {q.topic_name}
                                        </span>
                                    )}

                                    {/* Time taken */}
                                    {timeTaken && (
                                        <span style={{ fontSize: '0.65rem', color: 'var(--clr-text-muted)' }}>
                                            ⏱ {timeTaken}
                                        </span>
                                    )}
                                </div>
                            </div>

                            <span style={{ color: 'var(--clr-text-dim)', flexShrink: 0 }}>{isOpen ? '▲' : '▼'}</span>
                        </button>

                        {/* Expanded body */}
                        {isOpen && (
                            <div style={{ padding: '0 1rem 1rem', borderTop: '1px solid rgba(255,255,255,0.06)' }}>

                                {/* Diagram if pictorial */}
                                {q.image_description && (
                                    <div style={{ marginTop: '0.75rem' }}>
                                        <DiagramRenderer imageDescription={q.image_description} />
                                    </div>
                                )}

                                {/* Skipped notice */}
                                {isSkipped && (
                                    <div style={{
                                        margin: '1rem 0', padding: '0.75rem 1rem',
                                        background: 'rgba(245,158,11,0.1)',
                                        border: '1px solid rgba(245,158,11,0.3)',
                                        borderRadius: 'var(--radius-sm)',
                                        fontSize: '0.875rem', color: 'var(--clr-amber)',
                                    }}>
                                        ⏭️ You did not answer this question.
                                    </div>
                                )}

                                {/* Text answer */}
                                {!isSkipped && (!q.options || q.options.length === 0) && (
                                    <div style={{ margin: '1rem 0', padding: '1rem', background: 'rgba(255,255,255,0.05)', borderRadius: 8 }}>
                                        <div style={{ fontSize: '0.8rem', color: 'var(--clr-text-muted)', marginBottom: 4 }}>Your answer:</div>
                                        <div style={{ fontWeight: 700, color: isCorrect ? 'var(--clr-teal)' : '#ef4444' }}>
                                            {userAnswer?.text_answer || '—'}
                                        </div>
                                    </div>
                                )}

                                {/* Multiple choice options */}
                                {q.options?.length > 0 && (
                                    <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem', margin: '1rem 0' }}>
                                        {q.options.map(opt => {
                                            const isUserChoice = userAnswer?.selected_answer_id === opt.id
                                            const isCorrectOpt = opt.is_correct
                                            let bg     = 'rgba(255,255,255,0.04)'
                                            let border = 'rgba(255,255,255,0.06)'
                                            if (isCorrectOpt)              { bg = 'rgba(20,184,166,0.15)';  border = 'rgba(20,184,166,0.4)' }
                                            if (isUserChoice && !isCorrectOpt) { bg = 'rgba(239,68,68,0.15)'; border = 'rgba(239,68,68,0.4)' }
                                            return (
                                                <div key={opt.id} style={{
                                                    padding: '0.6rem 0.9rem', borderRadius: 'var(--radius-sm)',
                                                    background: bg, border: `1px solid ${border}`,
                                                    display: 'flex', alignItems: 'center', gap: '0.5rem', fontSize: '0.9rem',
                                                }}>
                                                    <span>{isCorrectOpt ? '✅' : isUserChoice ? '❌' : '○'}</span>
                                                    <span style={{ flex: 1 }}>{opt.option_text}</span>
                                                    {isUserChoice && !isCorrectOpt && (
                                                        <span style={{ fontSize: '0.72rem', color: '#ef4444', flexShrink: 0 }}>Your answer</span>
                                                    )}
                                                    {isCorrectOpt && (
                                                        <span style={{ fontSize: '0.72rem', color: 'var(--clr-teal)', flexShrink: 0 }}>✓ Correct answer</span>
                                                    )}
                                                </div>
                                            )
                                        })}
                                    </div>
                                )}

                                {/* Hint */}
                                {q.hint && (
                                    <div style={{
                                        background: 'rgba(245,158,11,0.08)',
                                        border: '1px solid rgba(245,158,11,0.25)',
                                        borderRadius: 'var(--radius-sm)',
                                        padding: '0.6rem 0.9rem',
                                        fontSize: '0.85rem', marginBottom: '0.5rem',
                                    }}>
                                        <strong style={{ color: 'var(--clr-amber)' }}>💡 Hint: </strong>
                                        {q.hint}
                                    </div>
                                )}

                                {/* Explanation */}
                                {q.explanation && (
                                    <div style={{
                                        background: 'rgba(139,92,246,0.1)',
                                        border: '1px solid rgba(139,92,246,0.3)',
                                        borderRadius: 'var(--radius-sm)',
                                        padding: '0.75rem 1rem',
                                        fontSize: '0.875rem', lineHeight: 1.6,
                                    }}>
                                        <strong style={{ color: 'var(--clr-violet)' }}>📖 Explanation: </strong>
                                        {q.explanation}
                                    </div>
                                )}
                            </div>
                        )}
                    </div>
                )
            })}
        </div>
    )
}

// ── Improvement Tips Tab ──────────────────────────────────
function ImprovementTab({ questions, answerMap }) {
    // Group by topic with accuracy
    const topicMap = {}
    questions.forEach(q => {
        const key = q.topic_name || 'General'
        if (!topicMap[key]) topicMap[key] = { correct: 0, total: 0, weakQuestions: [] }
        topicMap[key].total++
        const a = answerMap[q.id]
        if (a?.is_correct) {
            topicMap[key].correct++
        } else {
            topicMap[key].weakQuestions.push(q)
        }
    })

    const topics = Object.entries(topicMap)
        .map(([name, data]) => ({
            name,
            pct: Math.round((data.correct / data.total) * 100),
            ...data,
        }))
        .sort((a, b) => a.pct - b.pct) // weakest first

    return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '1rem' }}>
            {/* Overall tip */}
            <div className="card" style={{ background: 'rgba(139,92,246,0.08)', border: '1px solid rgba(139,92,246,0.2)' }}>
                <h3 style={{ marginBottom: '0.5rem', fontSize: '1rem' }}>🎯 Your Study Plan</h3>
                <p className="text-muted text-sm">
                    Focus on the topics below — sorted from weakest to strongest. Click any topic to see the questions you got wrong.
                </p>
            </div>

            {topics.map(({ name, pct, total, correct, weakQuestions }) => {
                const color = pct >= 70 ? 'var(--clr-teal)' : pct >= 40 ? 'var(--clr-amber)' : '#ef4444'
                const tip   = getImprovementTip(name, pct)
                const icon  = pct >= 70 ? '🌟' : pct >= 40 ? '📈' : '⚠️'

                return (
                    <div key={name} className="glass" style={{ borderRadius: 'var(--radius-md)', padding: '1rem' }}>
                        {/* Topic header */}
                        <div className="flex justify-between items-center" style={{ marginBottom: '0.5rem' }}>
                            <span style={{ fontWeight: 700, fontSize: '0.95rem' }}>{icon} {name}</span>
                            <span style={{ fontWeight: 800, color, fontSize: '1rem' }}>{pct}%</span>
                        </div>

                        {/* Progress bar */}
                        <div style={{ height: 8, borderRadius: 999, background: 'rgba(255,255,255,0.08)', marginBottom: '0.75rem' }}>
                            <div style={{ height: '100%', width: `${pct}%`, borderRadius: 999, background: color, transition: 'width 0.8s ease' }} />
                        </div>

                        {/* Tip */}
                        <p style={{ fontSize: '0.85rem', color: 'var(--clr-text-muted)', marginBottom: weakQuestions.length > 0 ? '0.75rem' : 0 }}>
                            {tip}
                        </p>

                        {/* Weak questions list */}
                        {weakQuestions.length > 0 && (
                            <div style={{ display: 'flex', flexDirection: 'column', gap: '0.4rem' }}>
                                <p style={{ fontSize: '0.75rem', fontWeight: 700, color: 'var(--clr-text-muted)', textTransform: 'uppercase', letterSpacing: '0.05em' }}>
                                    Questions to revisit:
                                </p>
                                {weakQuestions.map((q, i) => (
                                    <div key={q.id} style={{
                                        padding: '0.5rem 0.75rem',
                                        background: 'rgba(239,68,68,0.06)',
                                        border: '1px solid rgba(239,68,68,0.15)',
                                        borderRadius: 'var(--radius-sm)',
                                        fontSize: '0.83rem',
                                        color: 'var(--clr-text)',
                                    }}>
                                        <span style={{ color: '#ef4444', fontWeight: 700, marginRight: 6 }}>✗</span>
                                        {q.question_text?.length > 100
                                            ? q.question_text.slice(0, 100) + '…'
                                            : q.question_text}
                                    </div>
                                ))}
                            </div>
                        )}
                    </div>
                )
            })}
        </div>
    )
}

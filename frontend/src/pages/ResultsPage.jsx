import { useState, useEffect } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import DiagramRenderer from '../components/DiagramRenderer'
import { ScoreHero, StarRating } from '../components/Gamification'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'

function formatTime(seconds) {
    if (!seconds || isNaN(seconds)) return null
    const m = Math.floor(seconds / 60), s = seconds % 60
    return m > 0 ? `${m}m ${s}s` : `${s}s`
}
function getDifficulty(level) {
    const str = String(level ?? '').toLowerCase()
    if (str === '1' || str === 'easy')   return { label: 'Easy',   color: '#10b981' }
    if (str === '2' || str === 'medium') return { label: 'Medium', color: '#f59e0b' }
    if (str === '3' || str === 'hard')   return { label: 'Hard',   color: '#ef4444' }
    return null
}
function getImprovementTip(topic, pct) {
    if (pct >= 80) return `Great work on ${topic}! Keep practising to stay sharp.`
    if (pct >= 60) return `You're doing well in ${topic} but review your mistakes to push higher.`
    if (pct >= 40) return `${topic} needs more practice — try a focused drill on this topic.`
    return `${topic} is a weak area — spend extra time here before your next test.`
}

export default function ResultsPage() {
    const { sessionId } = useParams()
    const navigate      = useNavigate()
    const { user }      = useAuth()

    const [results,   setResults]   = useState(null)
    const [loading,   setLoading]   = useState(true)
    const [error,     setError]     = useState('')
    const [activeTab, setActiveTab] = useState('overview')
    const [expandedQ, setExpandedQ] = useState(null)

    useEffect(() => {
        api.get(`/api/sessions/${sessionId}`)
            .then(res => setResults(res.data))
            .catch(() => setError('Could not load results.'))
            .finally(() => setLoading(false))
    }, [sessionId])

    useEffect(() => {
        if (!results || !sessionId) return
        const raw = sessionStorage.getItem(`assignmentTask_${sessionId}`)
        if (!raw) return
        try {
            const { taskId, studentId: sid } = JSON.parse(raw)
            const session = results.session || results
            const timeTaken = session.time_taken_seconds
                || (session.completed_at && session.started_at
                    ? Math.round((new Date(session.completed_at) - new Date(session.started_at)) / 1000)
                    : null)
            api.patch(`/api/assignments/tasks/${taskId}/complete`, {
                student_id: sid,
                session_id: Number(sessionId),
                time_taken_seconds: timeTaken,
            }).finally(() => sessionStorage.removeItem(`assignmentTask_${sessionId}`))
        } catch {
            sessionStorage.removeItem(`assignmentTask_${sessionId}`)
        }
    }, [results, sessionId])

    if (loading) return (
        <div className="page-bg" style={{ display:'flex', alignItems:'center', justifyContent:'center', minHeight:'100vh' }}>
            <DashboardBackdrop />
            <LoadingSpinner />
        </div>
    )
    if (error || !results) return (
        <div className="page-bg" style={{ display:'flex', alignItems:'center', justifyContent:'center', minHeight:'100vh' }}>
            <DashboardBackdrop />
            <div className="card" style={{ textAlign:'center', maxWidth:400 }}>
                <p className="text-muted">{error || 'No results found.'}</p>
                <button className="btn btn-primary" style={{ marginTop:'1rem' }} onClick={() => navigate(-1)}>Go Back</button>
            </div>
        </div>
    )

    const session     = results.session || results
    const questions   = results.questions || []
    const userAnswers = results.savedAnswers || results.answers || []
    const answerMap   = {}
    userAnswers.forEach(a => { answerMap[a.question_id || a.questionId] = a })

    const total     = questions.length || session.total_questions || 0
    const correct   = session.correct_count ?? userAnswers.filter(a => a.is_correct).length
    const skipped   = total - userAnswers.length
    const score     = total > 0 ? Math.round((correct / total) * 100) : 0
    const timeTaken = formatTime(session.time_taken_seconds)

    const studentId      = session.student_id || user?.studentId
    const homeRoute      = studentId ? `/student/${studentId}` : '/dashboard'
    const analyticsRoute = studentId ? `/analytics/${studentId}` : '/dashboard'
    const goHome = () => navigate(homeRoute, { state: { refresh: Date.now() } })

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ position:'relative', zIndex:1, maxWidth:800 }}>
                <DashboardHero
                    title="Session results 🏁"
                    subtitle={session?.subject_name ? `${session.subject_name} · ${total} questions` : `Your score · ${total} questions`}
                    right={false}
                />
                <div className="card" style={{ textAlign:'center', marginBottom:'2rem', padding:'2rem 1.5rem' }}>
                    <ScoreHero score={score} correct={correct} total={total} timeTaken={timeTaken} />
                    <div style={{ margin:'1rem 0 1.5rem' }}><StarRating score={score} /></div>
                    <div className="flex gap-lg" style={{ justifyContent:'center', flexWrap:'wrap', marginBottom:'1.75rem' }}>
                        <StatPill icon="✅" label="Correct"   value={correct}                  color="#14b8a6" />
                        <StatPill icon="❌" label="Incorrect" value={total - correct - skipped} color="#ef4444" />
                        <StatPill icon="⏭️" label="Skipped"  value={skipped}                  color="#f59e0b" />
                        <StatPill icon="📊" label="Score"     value={`${score}%`}              color="#7c3aed" />
                        {timeTaken && <StatPill icon="⏱" label="Time" value={timeTaken} />}
                    </div>
                    <div className="flex gap-md" style={{ justifyContent:'center', flexWrap:'wrap' }}>
                        <button className="btn btn-primary" onClick={goHome} style={{ minWidth:140 }}>🔄 Try Again</button>
                        <button className="btn btn-ghost" onClick={() => navigate(analyticsRoute)} style={{ minWidth:140 }}>📊 View Analytics</button>
                        <button className="btn btn-ghost" onClick={goHome} style={{ minWidth:140 }}>🏠 Home</button>
                    </div>
                </div>

                {questions.length > 0 && (
                    <>
                        <div className="flex gap-md" style={{ marginBottom:'1.25rem' }}>
                            {[
                                { key:'overview',    label:'📊 Overview'         },
                                { key:'review',      label:'📝 Question Review'  },
                                { key:'improvement', label:'🎯 Improvement Tips' },
                            ].map(tab => (
                                <button key={tab.key} className={`btn ${activeTab === tab.key ? 'btn-primary' : 'btn-ghost'} btn-sm`} onClick={() => setActiveTab(tab.key)}>{tab.label}</button>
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

function StatPill({ icon, label, value, color }) {
    return (
        <div style={{ textAlign:'center', minWidth:64 }}>
            <div style={{ fontSize:'1.3rem' }}>{icon}</div>
            <div style={{ fontWeight:800, fontSize:'1.2rem', color: color || 'var(--clr-text)', marginTop:2 }}>{value}</div>
            <div className="text-xs text-muted">{label}</div>
        </div>
    )
}

function OverviewTab({ questions, answerMap }) {
    const topicMap = {}
    questions.forEach(q => {
        const key = q.topic_name || q.subtopic_name || 'General'
        if (!topicMap[key]) topicMap[key] = { correct:0, total:0, skipped:0 }
        topicMap[key].total++
        const a = answerMap[q.id]
        if (!a) { topicMap[key].skipped++; return }
        if (a.is_correct) topicMap[key].correct++
    })
    return (
        <div style={{ display:'flex', flexDirection:'column', gap:'0.75rem' }}>
            {Object.entries(topicMap).map(([topic, { correct, total, skipped }]) => {
                const pct   = (total - skipped) > 0 ? Math.round((correct / total) * 100) : 0
                const color = pct >= 70 ? 'var(--clr-teal)' : pct >= 40 ? 'var(--clr-amber)' : '#ef4444'
                return (
                    <div key={topic} className="glass" style={{ borderRadius:'var(--radius-md)', padding:'1rem' }}>
                        <div className="flex justify-between items-center" style={{ marginBottom:'0.5rem' }}>
                            <span style={{ fontWeight:600 }}>{topic}</span>
                            <span style={{ fontWeight:700, color }}>{pct}%</span>
                        </div>
                        <div style={{ height:8, borderRadius:999, background:'rgba(255,255,255,0.08)' }}>
                            <div style={{ height:'100%', width:`${pct}%`, borderRadius:999, background:color, transition:'width 0.8s ease' }} />
                        </div>
                        <div className="flex gap-md" style={{ marginTop:'0.4rem' }}>
                            <span className="text-xs text-muted">✅ {correct}/{total} correct</span>
                            {skipped > 0 && <span className="text-xs" style={{ color:'var(--clr-amber)' }}>⏭️ {skipped} skipped</span>}
                        </div>
                    </div>
                )
            })}
        </div>
    )
}

function ReviewTab({ questions, answerMap, expandedQ, setExpandedQ }) {
    return (
        <div style={{ display:'flex', flexDirection:'column', gap:'0.75rem' }}>
            {questions.map((q, i) => {
                const userAnswer  = answerMap[q.id]
                const isCorrect   = userAnswer?.is_correct
                const isSkipped   = !userAnswer
                const isOpen      = expandedQ === q.id
                const difficulty  = getDifficulty(q.difficulty_level)
                const timeTaken   = formatTime(userAnswer?.time_taken_seconds)
                const borderColor = isSkipped ? 'rgba(245,158,11,0.3)' : isCorrect ? 'rgba(20,184,166,0.3)' : 'rgba(239,68,68,0.3)'
                return (
                    <div key={q.id} className="glass" style={{ borderRadius:'var(--radius-md)', border:`1.5px solid ${borderColor}`, overflow:'hidden' }}>
                        <button onClick={() => setExpandedQ(isOpen ? null : q.id)} style={{ width:'100%', textAlign:'left', padding:'1rem', background:'transparent', border:'none', cursor:'pointer', display:'flex', alignItems:'flex-start', gap:'0.75rem' }}>
                            <span style={{ width:26, height:26, borderRadius:'50%', flexShrink:0, background: isSkipped ? 'var(--clr-amber)' : isCorrect ? 'var(--clr-teal)' : '#ef4444', display:'flex', alignItems:'center', justifyContent:'center', fontSize:'0.75rem', fontWeight:700, color:'#fff' }}>{i+1}</span>
                            <div style={{ flex:1 }}>
                                <p style={{ fontWeight:600, color:'var(--clr-text)', lineHeight:1.4 }}>{q.question_text}</p>
                                <div style={{ display:'flex', alignItems:'center', gap:8, marginTop:4, flexWrap:'wrap' }}>
                                    <span style={{ fontSize:'0.75rem', fontWeight:700, color: isSkipped ? 'var(--clr-amber)' : isCorrect ? 'var(--clr-teal)' : '#ef4444' }}>{isSkipped ? '⏭️ Skipped' : isCorrect ? '✓ Correct' : '✗ Incorrect'}</span>
                                    {difficulty && <span style={{ fontSize:'0.65rem', padding:'2px 8px', borderRadius:12, background:`${difficulty.color}33`, color:difficulty.color, fontWeight:700, border:`1px solid ${difficulty.color}` }}>{difficulty.label}</span>}
                                    {q.topic_name && <span style={{ fontSize:'0.65rem', padding:'2px 8px', borderRadius:12, background:'rgba(139,92,246,0.15)', color:'var(--clr-violet)', fontWeight:600, border:'1px solid rgba(139,92,246,0.3)' }}>{q.topic_name}</span>}
                                    {timeTaken && <span style={{ fontSize:'0.65rem', color:'var(--clr-text-muted)' }}>⏱ {timeTaken}</span>}
                                </div>
                            </div>
                            <span style={{ color:'var(--clr-text-dim)', flexShrink:0 }}>{isOpen ? '▲' : '▼'}</span>
                        </button>
                        {isOpen && (
                            <div style={{ padding:'0 1rem 1rem', borderTop:'1px solid rgba(255,255,255,0.06)' }}>
                                {q.image_description && <div style={{ marginTop:'0.75rem' }}><DiagramRenderer imageDescription={q.image_description} /></div>}
                                {isSkipped && <div style={{ margin:'1rem 0', padding:'0.75rem 1rem', background:'rgba(245,158,11,0.1)', border:'1px solid rgba(245,158,11,0.3)', borderRadius:'var(--radius-sm)', fontSize:'0.875rem', color:'var(--clr-amber)' }}>⏭️ You did not answer this question.</div>}
                                {!isSkipped && (!q.options || q.options.length === 0) && (
                                    <div style={{ margin:'1rem 0', padding:'1rem', background:'rgba(255,255,255,0.05)', borderRadius:8 }}>
                                        <div style={{ fontSize:'0.8rem', color:'var(--clr-text-muted)', marginBottom:4 }}>Your answer:</div>
                                        <div style={{ fontWeight:700, color: isCorrect ? 'var(--clr-teal)' : '#ef4444' }}>{userAnswer?.text_answer || '—'}</div>
                                    </div>
                                )}
                                {q.options?.length > 0 && (
                                    <div style={{ display:'flex', flexDirection:'column', gap:'0.5rem', margin:'1rem 0' }}>
                                        {q.options.map(opt => {
                                            const isUserChoice = userAnswer?.selected_answer_id === opt.id
                                            const isCorrectOpt = opt.is_correct
                                            let bg = 'rgba(255,255,255,0.04)', border = 'rgba(255,255,255,0.06)'
                                            if (isCorrectOpt)                  { bg = 'rgba(20,184,166,0.15)';  border = 'rgba(20,184,166,0.4)'  }
                                            if (isUserChoice && !isCorrectOpt) { bg = 'rgba(239,68,68,0.15)';   border = 'rgba(239,68,68,0.4)'   }
                                            return (
                                                <div key={opt.id} style={{ padding:'0.6rem 0.9rem', borderRadius:'var(--radius-sm)', background:bg, border:`1px solid ${border}`, display:'flex', alignItems:'center', gap:'0.5rem', fontSize:'0.9rem' }}>
                                                    <span>{isCorrectOpt ? '✅' : isUserChoice ? '❌' : '○'}</span>
                                                    <span style={{ flex:1 }}>{opt.option_text}</span>
                                                    {isUserChoice && !isCorrectOpt && <span style={{ fontSize:'0.72rem', color:'#ef4444', flexShrink:0 }}>Your answer</span>}
                                                    {isCorrectOpt && <span style={{ fontSize:'0.72rem', color:'var(--clr-teal)', flexShrink:0 }}>✓ Correct answer</span>}
                                                </div>
                                            )
                                        })}
                                    </div>
                                )}
                                {q.hint && <div style={{ background:'rgba(245,158,11,0.08)', border:'1px solid rgba(245,158,11,0.25)', borderRadius:'var(--radius-sm)', padding:'0.6rem 0.9rem', fontSize:'0.85rem', marginBottom:'0.5rem' }}><strong style={{ color:'var(--clr-amber)' }}>💡 Hint: </strong>{q.hint}</div>}
                                {q.explanation && <div style={{ background:'rgba(139,92,246,0.1)', border:'1px solid rgba(139,92,246,0.3)', borderRadius:'var(--radius-sm)', padding:'0.75rem 1rem', fontSize:'0.875rem', lineHeight:1.6 }}><strong style={{ color:'var(--clr-violet)' }}>📖 Explanation: </strong>{q.explanation}</div>}
                            </div>
                        )}
                    </div>
                )
            })}
        </div>
    )
}

function ImprovementTab({ questions, answerMap }) {
    const topicMap = {}
    questions.forEach(q => {
        const key = q.topic_name || 'General'
        if (!topicMap[key]) topicMap[key] = { correct:0, total:0, weakQuestions:[] }
        topicMap[key].total++
        const a = answerMap[q.id]
        if (a?.is_correct) topicMap[key].correct++
        else topicMap[key].weakQuestions.push(q)
    })
    const topics = Object.entries(topicMap)
        .map(([name, data]) => ({ name, pct: Math.round((data.correct / data.total) * 100), ...data }))
        .sort((a, b) => a.pct - b.pct)
    return (
        <div style={{ display:'flex', flexDirection:'column', gap:'1rem' }}>
            <div className="card" style={{ background:'rgba(139,92,246,0.08)', border:'1px solid rgba(139,92,246,0.2)' }}>
                <h3 style={{ marginBottom:'0.5rem', fontSize:'1rem' }}>🎯 Your Study Plan</h3>
                <p className="text-muted text-sm">Focus on the topics below — sorted from weakest to strongest.</p>
            </div>
            {topics.map(({ name, pct, total, correct, weakQuestions }) => {
                const color = pct >= 70 ? 'var(--clr-teal)' : pct >= 40 ? 'var(--clr-amber)' : '#ef4444'
                const icon  = pct >= 70 ? '🌟' : pct >= 40 ? '📈' : '⚠️'
                return (
                    <div key={name} className="glass" style={{ borderRadius:'var(--radius-md)', padding:'1rem' }}>
                        <div className="flex justify-between items-center" style={{ marginBottom:'0.5rem' }}>
                            <span style={{ fontWeight:700, fontSize:'0.95rem' }}>{icon} {name}</span>
                            <span style={{ fontWeight:800, color, fontSize:'1rem' }}>{pct}%</span>
                        </div>
                        <div style={{ height:8, borderRadius:999, background:'rgba(255,255,255,0.08)', marginBottom:'0.75rem' }}>
                            <div style={{ height:'100%', width:`${pct}%`, borderRadius:999, background:color, transition:'width 0.8s ease' }} />
                        </div>
                        <p style={{ fontSize:'0.85rem', color:'var(--clr-text-muted)', marginBottom: weakQuestions.length > 0 ? '0.75rem' : 0 }}>{getImprovementTip(name, pct)}</p>
                        {weakQuestions.length > 0 && (
                            <div style={{ display:'flex', flexDirection:'column', gap:'0.4rem' }}>
                                <p style={{ fontSize:'0.75rem', fontWeight:700, color:'var(--clr-text-muted)', textTransform:'uppercase', letterSpacing:'0.05em' }}>Questions to revisit:</p>
                                {weakQuestions.map(q => (
                                    <div key={q.id} style={{ padding:'0.5rem 0.75rem', background:'rgba(239,68,68,0.06)', border:'1px solid rgba(239,68,68,0.15)', borderRadius:'var(--radius-sm)', fontSize:'0.83rem', color:'var(--clr-text)' }}>
                                        <span style={{ color:'#ef4444', fontWeight:700, marginRight:6 }}>✗</span>
                                        {q.question_text?.length > 100 ? q.question_text.slice(0,100)+'…' : q.question_text}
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

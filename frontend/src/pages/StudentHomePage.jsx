import { useState, useEffect } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'

const SUBJECT_META = {
    English: { emoji: '📖', color: 'var(--clr-violet)', desc: 'Comprehension, grammar & vocabulary' },
    Maths: { emoji: '🔢', color: 'var(--clr-teal)', desc: 'Arithmetic, algebra & problem solving' },
}

const QUESTION_COUNTS = [5, 10, 15, 20]

export default function StudentHomePage() {
    const { studentId } = useParams()
    const navigate = useNavigate()
    const { user, switchToParent, parentToken } = useAuth()

    const [subjects, setSubjects] = useState([])
    const [analytics, setAnalytics] = useState(null)
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')

    // Cascading selection state
    const [selectedSubject, setSelectedSubject] = useState(null)

    const [topics, setTopics] = useState([])
    const [selectedTopic, setSelectedTopic] = useState(null)
    const [loadingTopics, setLoadingTopics] = useState(false)

    const [subtopics, setSubtopics] = useState([])
    const [selectedSubtopic, setSelectedSubtopic] = useState(null)
    const [loadingSubtopics, setLoadingSubtopics] = useState(false)

    const [questionCount, setQuestionCount] = useState(10)
    const [starting, setStarting] = useState(false)

    useEffect(() => { fetchData() }, [studentId])

    const fetchData = async () => {
        setLoading(true)
        try {
            const [subRes, anaRes] = await Promise.all([
                api.get('/api/sessions/subjects'),
                api.get(`/api/analytics/student/${studentId}`),
            ])
            setSubjects(subRes.data.subjects || subRes.data || [])
            setAnalytics(anaRes.data || null)
        } catch {
            try {
                const subRes = await api.get('/api/sessions/subjects')
                setSubjects(subRes.data.subjects || subRes.data || [])
            } catch {
                setError('Could not load subjects.')
            }
        } finally {
            setLoading(false)
        }
    }

    // When Subject changes → fetch topics, reset downstream
    useEffect(() => {
        if (!selectedSubject) return
        setLoadingTopics(true)
        setSelectedTopic(null)
        setSelectedSubtopic(null)
        setTopics([])
        setSubtopics([])

        api.get(`/api/sessions/subjects/${selectedSubject.id}/topics`)
            .then(res => setTopics(res.data.topics || res.data || []))
            .catch(() => setError('Could not load topics.'))
            .finally(() => setLoadingTopics(false))
    }, [selectedSubject])

    // When Topic changes → fetch subtopics, reset subtopic
    useEffect(() => {
        if (!selectedTopic) {
            setSubtopics([])
            setSelectedSubtopic(null)
            return
        }
        setLoadingSubtopics(true)
        setSelectedSubtopic(null)
        setSubtopics([])

        api.get(`/api/sessions/topics/${selectedTopic.id}/subtopics`)
            .then(res => setSubtopics(res.data.subtopics || res.data || []))
            .catch(() => setError('Could not load subtopics.'))
            .finally(() => setLoadingSubtopics(false))
    }, [selectedTopic])

    const handleStart = async () => {
        if (!selectedSubject) return
        setStarting(true)
        setError('')
        try {
            const res = await api.post('/api/sessions/start', {
                studentId: parseInt(studentId),
                subjectId: selectedSubject.id,
                topicId: selectedTopic?.id || null,
                subtopicId: selectedSubtopic?.id || null,
                totalQuestions: questionCount,
                timeLimitSeconds: questionCount * 45,
                mode: (selectedTopic || selectedSubtopic) ? 'topic_drill' : 'practice',
            })
            const sessionId = res.data.sessionId || res.data.session_id || res.data.id
            navigate(`/test/${sessionId}`)
        } catch (e) {
            setError(e.response?.data?.message || 'Failed to start session.')
            setStarting(false)
        }
    }

    // XP / gamification derived from analytics
    const totalSessions = analytics?.total_sessions ?? 0
    const avgAccuracy = analytics?.overall_accuracy ?? 0
    const xp = totalSessions * 100 + Math.round(avgAccuracy)
    const xpLevel = Math.floor(xp / 500) + 1
    const xpProgress = ((xp % 500) / 500) * 100

    // Build breadcrumb string for "Targeting" display
    const targetingLabel = [
        selectedSubject?.name,
        selectedTopic ? (selectedTopic.name || selectedTopic.topic_name) : null,
        selectedSubtopic ? (selectedSubtopic.name || selectedSubtopic.subtopic_name) : null,
    ].filter(Boolean).join(' › ')

    return (
        <div className="page-bg">
            <div className="orb orb-teal" style={{ opacity: 0.45, top: '-5rem', right: '-5rem' }} />
            <div className="orb orb-violet" style={{ opacity: 0.3, bottom: '5rem', left: '-8rem' }} />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1 }}>

                {/* Header: avatar + XP */}
                <div className="card" style={{ display: 'flex', alignItems: 'center', gap: '1.5rem', marginBottom: '2rem', flexWrap: 'wrap' }}>
                    <div className="avatar-ring" style={{ flexShrink: 0 }}>
                        <div className="avatar" style={{ fontSize: '2rem' }}>🎒</div>
                    </div>
                    <div style={{ flex: 1, minWidth: 200 }}>
                        <h1 className="display-sm" style={{ marginBottom: 2 }}>Hey there, champion! 👋</h1>
                        <p className="text-muted text-sm">Level {xpLevel} · {xp} XP total</p>
                        <div style={{ marginTop: '0.5rem' }}>
                            <div style={{ height: 10, borderRadius: 999, background: 'rgba(255,255,255,0.1)', overflow: 'hidden' }}>
                                <div style={{
                                    height: '100%', width: `${xpProgress}%`, borderRadius: 999,
                                    background: 'linear-gradient(90deg, var(--clr-teal), var(--clr-violet))',
                                    transition: 'width 0.8s ease',
                                }} />
                            </div>
                            <p className="text-xs text-dim" style={{ marginTop: 4 }}>{Math.round(xpProgress)}% to Level {xpLevel + 1}</p>
                        </div>
                    </div>
                    <div className="flex gap-lg" style={{ flexShrink: 0 }}>
                        <StatPill icon="📝" label="Sessions" value={totalSessions} />
                        <StatPill icon="🎯" label="Accuracy" value={`${Math.round(avgAccuracy)}%`} />
                    </div>
                    {parentToken && (
                        <button className="btn btn-ghost btn-sm" onClick={() => { switchToParent(); navigate('/dashboard') }}>
                            ← Parent View
                        </button>
                    )}
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1.5rem' }}>{error}</div>}

                {loading ? <LoadingSpinner /> : (
                    <>
                        {/* ── STEP 1: Subject ── */}
                        <h2 className="display-sm" style={{ marginBottom: '1.25rem' }}>1. Choose a Subject ✨</h2>
                        <div className="grid-2" style={{ marginBottom: '2rem' }}>
                            {(subjects.length > 0 ? subjects : [{ id: 1, name: 'English' }, { id: 2, name: 'Maths' }])
                                .map((subject) => {
                                    const meta = SUBJECT_META[subject.name] || { emoji: '📚', color: 'var(--clr-violet)', desc: 'Practice questions' }
                                    const isSelected = selectedSubject?.id === subject.id
                                    return (
                                        <button
                                            key={subject.id}
                                            id={`subject-${subject.name.toLowerCase()}`}
                                            onClick={() => setSelectedSubject(subject)}
                                            style={{
                                                background: isSelected
                                                    ? `linear-gradient(135deg, ${meta.color}33, ${meta.color}66)`
                                                    : 'var(--clr-glass)',
                                                border: `2px solid ${isSelected ? meta.color : 'rgba(255,255,255,0.08)'}`,
                                                borderRadius: 'var(--radius-lg)',
                                                padding: '2rem',
                                                cursor: 'pointer',
                                                textAlign: 'left',
                                                backdropFilter: 'blur(12px)',
                                                transition: 'all 0.25s ease',
                                                transform: isSelected ? 'scale(1.02)' : 'scale(1)',
                                                boxShadow: isSelected ? `0 0 30px ${meta.color}44` : 'none',
                                            }}
                                        >
                                            <div style={{ fontSize: '2.5rem', marginBottom: '0.75rem' }}>{meta.emoji}</div>
                                            <h3 style={{ fontWeight: 700, fontSize: '1.25rem', color: isSelected ? meta.color : 'var(--clr-text)', marginBottom: 4 }}>
                                                {subject.name}
                                            </h3>
                                            <p className="text-muted text-sm">{meta.desc}</p>
                                            {isSelected && (
                                                <span style={{ marginTop: '0.75rem', display: 'inline-block', fontSize: '0.75rem', fontWeight: 700, color: meta.color }}>
                                                    ✓ Selected
                                                </span>
                                            )}
                                        </button>
                                    )
                                })}
                        </div>

                        {/* ── STEP 2: Topic ── */}
                        {selectedSubject && (
                            <div style={{ animation: 'fadeInUp 0.3s ease', marginBottom: '2rem' }}>
                                <h2 className="display-sm" style={{ marginBottom: '1.25rem' }}>2. Choose a Topic 🎯</h2>
                                {loadingTopics ? <LoadingSpinner /> : (
                                    <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                                        {/* "All Topics" pill — always shown */}
                                        <button
                                            className={`btn ${!selectedTopic ? 'btn-primary' : 'btn-outline'} btn-sm`}
                                            onClick={() => { setSelectedTopic(null); setSelectedSubtopic(null); }}
                                        >
                                            🔀 All Topics (Mixed)
                                        </button>
                                        {topics.map(topic => (
                                            <button
                                                key={topic.id}
                                                className={`btn ${selectedTopic?.id === topic.id ? 'btn-primary' : 'btn-outline'} btn-sm`}
                                                onClick={() => setSelectedTopic(topic)}
                                            >
                                                {topic.name || topic.topic_name}
                                            </button>
                                        ))}
                                        {topics.length === 0 && !loadingTopics && (
                                            <p className="text-muted text-sm">No topics found for this subject.</p>
                                        )}
                                    </div>
                                )}
                            </div>
                        )}

                        {/* ── STEP 3: Subtopic ── */}
                        {selectedTopic && (
                            <div style={{ animation: 'fadeInUp 0.3s ease', marginBottom: '2rem' }}>
                                <h2 className="display-sm" style={{ marginBottom: '1.25rem' }}>3. Choose a Subtopic 🔍</h2>
                                {loadingSubtopics ? <LoadingSpinner /> : (
                                    <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                                        {/* "All Subtopics" pill — always shown */}
                                        <button
                                            className={`btn ${!selectedSubtopic ? 'btn-primary' : 'btn-outline'} btn-sm`}
                                            onClick={() => setSelectedSubtopic(null)}
                                        >
                                            🔀 All Subtopics (Mixed)
                                        </button>
                                        {subtopics.map(sub => (
                                            <button
                                                key={sub.id}
                                                className={`btn ${selectedSubtopic?.id === sub.id ? 'btn-primary' : 'btn-outline'} btn-sm`}
                                                onClick={() => setSelectedSubtopic(sub)}
                                            >
                                                {sub.name || sub.subtopic_name}
                                            </button>
                                        ))}
                                        {subtopics.length === 0 && !loadingSubtopics && (
                                            <p className="text-muted text-sm">No subtopics found for this topic.</p>
                                        )}
                                    </div>
                                )}
                            </div>
                        )}

                        {/* ── STEP 4: Question count + Start ── */}
                        {selectedSubject && (
                            <div className="card" style={{ animation: 'fadeInUp 0.3s ease' }}>
                                <h3 className="display-sm" style={{ marginBottom: '0.5rem' }}>Ready to Start? 🚀</h3>

                                {/* Targeting breadcrumb */}
                                <p className="text-muted text-sm" style={{ marginBottom: '1.25rem' }}>
                                    Targeting:{' '}
                                    <strong style={{ color: 'var(--clr-text)' }}>{targetingLabel}</strong>
                                    {!selectedTopic && <span className="text-dim"> (all topics)</span>}
                                    {selectedTopic && !selectedSubtopic && <span className="text-dim"> (all subtopics)</span>}
                                </p>

                                <h4 className="text-sm" style={{ marginBottom: '0.75rem', fontWeight: 600 }}>How many questions?</h4>
                                <div className="flex gap-md" style={{ flexWrap: 'wrap', marginBottom: '1.5rem' }}>
                                    {QUESTION_COUNTS.map((n) => (
                                        <button
                                            key={n}
                                            id={`q-count-${n}`}
                                            className={`btn ${questionCount === n ? 'btn-primary' : 'btn-outline'} btn-sm`}
                                            onClick={() => setQuestionCount(n)}
                                        >
                                            {n}
                                        </button>
                                    ))}
                                </div>

                                <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>
                                    ⏱ Approximately {questionCount * 0.75} minutes · {selectedSubject.name}
                                    {selectedTopic && ` · ${selectedTopic.name || selectedTopic.topic_name}`}
                                    {selectedSubtopic && ` · ${selectedSubtopic.name || selectedSubtopic.subtopic_name}`}
                                </p>

                                <button
                                    id="start-test-btn"
                                    className="btn btn-amber"
                                    style={{ width: '100%', fontSize: '1rem', padding: '0.9rem' }}
                                    onClick={handleStart}
                                    disabled={starting}
                                >
                                    {starting ? 'Generating Test…' : `🚀 Start${selectedTopic ? ' Drill' : ' Test'} — ${selectedSubject.name}`}
                                </button>
                            </div>
                        )}

                        {/* Recent performance */}
                        {analytics?.topic_stats?.length > 0 && (
                            <div style={{ marginTop: '2rem' }}>
                                <h2 className="display-sm" style={{ marginBottom: '1rem' }}>📊 Your Progress</h2>
                                <div className="grid-2">
                                    {analytics.topic_stats.slice(0, 4).map((t) => (
                                        <TopicCard key={t.topic_id} topic={t} />
                                    ))}
                                </div>
                            </div>
                        )}
                    </>
                )}
            </div>
        </div>
    )
}

function StatPill({ icon, label, value }) {
    return (
        <div style={{ textAlign: 'center' }}>
            <div style={{ fontSize: '1.25rem' }}>{icon}</div>
            <div style={{ fontWeight: 700, fontSize: '1.1rem' }}>{value}</div>
            <div className="text-xs text-muted">{label}</div>
        </div>
    )
}

function TopicCard({ topic }) {
    const pct = Math.round((topic.correct_answers / Math.max(topic.total_attempts, 1)) * 100)
    const color = pct >= 70 ? 'var(--clr-teal)' : pct >= 40 ? 'var(--clr-amber)' : '#ef4444'
    return (
        <div className="glass" style={{ borderRadius: 'var(--radius-md)', padding: '1rem' }}>
            <div className="flex justify-between items-center" style={{ marginBottom: '0.5rem' }}>
                <p style={{ fontWeight: 600, fontSize: '0.9rem' }}>{topic.topic_name}</p>
                <span style={{ fontWeight: 700, color, fontSize: '0.85rem' }}>{pct}%</span>
            </div>
            <div style={{ height: 6, borderRadius: 999, background: 'rgba(255,255,255,0.1)' }}>
                <div style={{ height: '100%', width: `${pct}%`, borderRadius: 999, background: color, transition: 'width 0.6s ease' }} />
            </div>
            <p className="text-xs text-dim" style={{ marginTop: 4 }}>
                {topic.correct_answers}/{topic.total_attempts} correct
            </p>
        </div>
    )
}

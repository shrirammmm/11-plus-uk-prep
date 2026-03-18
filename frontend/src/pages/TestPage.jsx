import React, { useState, useEffect, useRef, useCallback } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import api from '../api/api'

import LoadingSpinner from '../components/LoadingSpinner'
import ProgressBar from '../components/ProgressBar'
import Timer from '../components/Timer'
import QuestionCard from '../components/QuestionCard'
import OptionButton from '../components/OptionButton'

export default function TestPage() {
    const { sessionId } = useParams()
    const navigate = useNavigate()

    const [session, setSession] = useState(null)
    const [questions, setQuestions] = useState([])
    const [currentIndex, setCurrentIndex] = useState(0)
    const [answers, setAnswers] = useState({})
    const [remainingSeconds, setRemainingSeconds] = useState(null)
    const [loading, setLoading] = useState(true)
    const [submitting, setSubmitting] = useState(false)
    const [savingAnswer, setSavingAnswer] = useState(false)
    const [error, setError] = useState('')

    const timerRef = useRef(null)
    const hasSubmitted = useRef(false)

    useEffect(() => {
        const fetchSession = async () => {
            try {
                const res = await api.get(`/api/sessions/${sessionId}`)
                const s = res.data.session || res.data
                const qs = res.data.questions || s.questions || []

                if (s.status === 'completed') {
                    navigate(`/results/${sessionId}`, { replace: true })
                    return
                }

                setSession(s)
                setQuestions(qs)

                const startTime = s.started_at ? new Date(s.started_at).getTime() : Date.now()
                let elapsed = Math.floor((Date.now() - startTime) / 1000)
                if (isNaN(elapsed)) elapsed = 0
                
                const residual = Math.max(0, (s.time_limit_seconds || 900) - elapsed)
                setRemainingSeconds(residual)

                const priorAnswers = res.data.savedAnswers || []
                if (priorAnswers.length > 0) {
                    const saved = {}
                    priorAnswers.forEach(a => { saved[a.question_id] = a.selected_answer_id || a.text_answer })
                    setAnswers(saved)
                }
            } catch {
                setError('Could not load session. Please try again.')
            } finally {
                setLoading(false)
            }
        }
        fetchSession()
    }, [sessionId, navigate])

    useEffect(() => {
        if (remainingSeconds === null || remainingSeconds <= 0) return
        timerRef.current = setInterval(() => {
            setRemainingSeconds(prev => {
                if (prev <= 1) {
                    clearInterval(timerRef.current)
                    handleSubmit(true)
                    return 0
                }
                return prev - 1
            })
        }, 1000)
        return () => clearInterval(timerRef.current)
    }, [remainingSeconds !== null])

    const saveAnswer = useCallback(async (questionId, value) => {
        setSavingAnswer(true)
        try {
            const q = questions.find(q => q.id === questionId)
            const uiType = (q?.ui_type || '').toLowerCase()
            const payload = uiType.includes('multiple')
            ? { questionId, selectedAnswerId: value }
            : { questionId, textAnswer: value }
            
            await api.post(`/api/sessions/${sessionId}/answers`, payload)
        } catch { }
        finally { setSavingAnswer(false) }
    }, [sessionId, questions])

    const handleAnswer = (questionId, value) => {
        setAnswers(prev => ({ ...prev, [questionId]: value }))
        saveAnswer(questionId, value)
    }

    const handleSubmit = useCallback(async (auto = false) => {
        if (hasSubmitted.current) return
        hasSubmitted.current = true
        clearInterval(timerRef.current)
        setSubmitting(true)

        try {
            await api.post(`/api/sessions/${sessionId}/submit`)
            navigate(`/results/${sessionId}`, { replace: true })
        } catch (err) {
            alert("SUBMIT FAILED! Check your VS Code Terminal for the error.")
            console.error(err)
            setSubmitting(false)
            hasSubmitted.current = false
        }
    }, [sessionId, navigate])

    const currentQuestion = questions[currentIndex]
    const totalQuestions = questions.length
    const answeredCount = Object.keys(answers).length
    const progressPercent = totalQuestions > 0 ? (answeredCount / totalQuestions) * 100 : 0

    const uiTypeStr = (currentQuestion?.ui_type || '').toLowerCase()
    const isMultipleChoice = uiTypeStr.includes('multiple')
    const isTextInput = uiTypeStr.includes('text')
    const isNumerical = uiTypeStr.includes('numerical')

    if (loading) return (
        <div className="page-bg" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: '100vh' }}>
            <LoadingSpinner />
        </div>
    )

    if (error) return (
        <div className="page-bg" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: '100vh' }}>
            <div className="card" style={{ textAlign: 'center', maxWidth: 400 }}>
                <p className="text-muted">{error}</p>
                <button className="btn btn-primary" style={{ marginTop: '1rem' }} onClick={() => navigate(-1)}>Go Back</button>
            </div>
        </div>
    )

    return (
        <div className="page-bg" style={{ minHeight: '100vh' }}>
            {/* FIX: Replaced hardcoded black background with dynamic CSS Variables */}
            <div style={{
                position: 'sticky', top: 0, zIndex: 100,
                backdropFilter: 'blur(20px)',
                background: 'var(--clr-surface)', 
                borderBottom: '1px solid var(--clr-border)', 
                padding: '0.75rem 1.5rem',
            }}>
                <div className="container" style={{ display: 'flex', alignItems: 'center', gap: '1rem', flexWrap: 'wrap' }}>
                    <div style={{ flex: 1, minWidth: 180 }}>
                        <div className="flex justify-between items-center" style={{ marginBottom: 4 }}>
                            <span className="text-xs text-muted">
                                Question {currentIndex + 1} of {totalQuestions}
                            </span>
                            <span className="text-xs text-muted">
                                {answeredCount}/{totalQuestions} answered {savingAnswer ? '· saving…' : ''}
                            </span>
                        </div>
                        <ProgressBar value={progressPercent} />
                    </div>

                    {remainingSeconds !== null && !isNaN(remainingSeconds) && (
                        <Timer seconds={remainingSeconds} />
                    )}

                    <button
                        id="submit-test-btn"
                        className="btn btn-amber btn-sm"
                        onClick={() => handleSubmit(false)}
                        disabled={submitting}
                    >
                        {submitting ? 'Submitting…' : 'Submit Test'}
                    </button>
                </div>
            </div>

            <div className="container section" style={{ maxWidth: 720 }}>
                {currentQuestion ? (
                    <>
                        <QuestionCard
                            question={currentQuestion}
                            index={currentIndex}
                            total={totalQuestions}
                        />

                        <div style={{ marginTop: '1.5rem', display: 'flex', flexDirection: 'column', gap: '0.75rem' }}>
                            {isMultipleChoice && currentQuestion.options?.map(opt => (
                                <OptionButton
                                    key={opt.id}
                                    option={opt}
                                    selected={answers[currentQuestion.id] === opt.id}
                                    onClick={() => handleAnswer(currentQuestion.id, opt.id)}
                                />
                            ))}

                            {(isTextInput || isNumerical) && (
                                <div className="glass" style={{ borderRadius: 'var(--radius-md)', padding: '1rem' }}>
                                    <input
                                        id={`text-answer-${currentQuestion.id}`}
                                        className="form-input"
                                        type={isNumerical ? 'number' : 'text'}
                                        placeholder={isNumerical ? 'Enter a number…' : 'Type your answer…'}
                                        value={answers[currentQuestion.id] || ''}
                                        onChange={e => handleAnswer(currentQuestion.id, e.target.value)}
                                        autoComplete="off"
                                        style={{ width: '100%' }}
                                    />
                                </div>
                            )}
                        </div>

                        <div className="flex justify-between items-center" style={{ marginTop: '2rem' }}>
                            <button
                                id="prev-question-btn"
                                className="btn btn-ghost btn-sm"
                                disabled={currentIndex === 0}
                                onClick={() => setCurrentIndex(i => i - 1)}
                            >
                                ← Previous
                            </button>

                            <div className="flex gap-sm" style={{ flexWrap: 'wrap', justifyContent: 'center', maxWidth: 320 }}>
                                {questions.map((q, i) => (
                                    <button
                                        key={q.id}
                                        id={`dot-${i}`}
                                        onClick={() => setCurrentIndex(i)}
                                        style={{
                                            width: 28, height: 28, borderRadius: '50%',
                                            // FIX: Replaced hardcoded rgba colors with dynamic CSS variables
                                            border: i === currentIndex ? '2px solid var(--clr-violet)' : '2px solid var(--clr-border)',
                                            background: answers[q.id]
                                                ? 'var(--clr-teal)'
                                                : i === currentIndex
                                                    ? 'rgba(139,92,246,0.2)'
                                                    : 'var(--clr-surface-2)',
                                            color: answers[q.id] ? '#ffffff' : 'var(--clr-text)',
                                            fontSize: '0.7rem', fontWeight: 700,
                                            cursor: 'pointer',
                                            display: 'flex', alignItems: 'center', justifyContent: 'center',
                                            flexShrink: 0,
                                            transition: 'all 0.2s',
                                        }}
                                    >
                                        {i + 1}
                                    </button>
                                ))}
                            </div>

                            <button
                                id="next-question-btn"
                                className="btn btn-primary btn-sm"
                                disabled={currentIndex === totalQuestions - 1}
                                onClick={() => setCurrentIndex(i => i + 1)}
                            >
                                Next →
                            </button>
                        </div>
                    </>
                ) : (
                    <div className="card" style={{ textAlign: 'center' }}>
                        <p className="text-muted">No questions found in this session.</p>
                    </div>
                )}
            </div>
        </div>
    )
}
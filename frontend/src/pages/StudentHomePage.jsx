import { useState, useEffect } from 'react'
import { useParams, useNavigate, useLocation } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import {
    XPBar, StreakBanner, BadgeCollection, DailyChallenge,
    LevelUpModal, AchievementToast, BADGES,
} from '../components/Gamification'
import HistoryTab from '../components/HistoryTab'
import LeaderboardTab from '../components/LeaderboardTab'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'

const SUBJECT_META = {
    'English':              { emoji: '📖', color: '#7c3aed', desc: 'Comprehension, grammar & vocabulary' },
    'Mathematics':          { emoji: '🔢', color: '#14b8a6', desc: 'Arithmetic, algebra & problem solving' },
    'Maths':                { emoji: '🔢', color: '#14b8a6', desc: 'Arithmetic, algebra & problem solving' },
    'Verbal Reasoning':     { emoji: '🧩', color: '#f59e0b', desc: 'Word patterns, analogies & sequences' },
    'Non-Verbal Reasoning': { emoji: '🔷', color: '#06b6d4', desc: 'Shapes, patterns & spatial thinking' },
}

const QUESTION_COUNTS = [5, 10, 15, 20]
const HOME_TABS = [
    { key: 'practice', label: '🚀 Practice'  },
    { key: 'badges',   label: '🏅 My Badges' },
    { key: 'stats',    label: '📊 My Stats'  },
    { key: 'history',  label: '📋 History'   },
    { key: 'leaderboard', label: '🏆 Leaderboard' },
]

export default function StudentHomePage() {
    const { studentId } = useParams()
    const navigate      = useNavigate()
    const location      = useLocation()
    const { user, switchToParent, parentToken } = useAuth()

    const [subjects, setSubjects]     = useState([])
    const [analytics, setAnalytics]   = useState(null)
    const [loading, setLoading]       = useState(true)
    const [error, setError]           = useState('')
    const [activeTab, setActiveTab]   = useState('practice')

    const [selectedSubject,  setSelectedSubject]  = useState(null)
    const [topics,           setTopics]           = useState([])
    const [selectedTopic,    setSelectedTopic]    = useState(null)
    const [loadingTopics,    setLoadingTopics]    = useState(false)
    const [subtopics,        setSubtopics]        = useState([])
    const [selectedSubtopic, setSelectedSubtopic] = useState(null)
    const [loadingSubtopics, setLoadingSubtopics] = useState(false)

    const [questionCount, setQuestionCount] = useState(10)
    const [starting,      setStarting]      = useState(false)
    const [levelUpVal,    setLevelUpVal]    = useState(null)
    const [toastBadge,    setToastBadge]    = useState(null)
    const [earnedBadges,  setEarnedBadges]  = useState([])
    const [streak,        setStreak]        = useState(0)
    const [dailyDone,     setDailyDone]     = useState(false)

    useEffect(() => { fetchData() }, [studentId, location.state?.refresh])

    const fetchData = async () => {
        setLoading(true)
        try {
            const [subRes, anaRes] = await Promise.all([
                api.get('/api/sessions/subjects'),
                api.get(`/api/analytics/student/${studentId}`),
            ])
            setSubjects(subRes.data.subjects || subRes.data || [])
            const ana = anaRes.data || null
            setAnalytics(ana)
            if (ana) {
                const sessions  = ana.total_sessions   || 0
                const accuracy  = ana.overall_accuracy || 0
                const xp        = sessions * 100 + Math.round(accuracy)
                const prevLevel = Math.floor(((sessions - 1) * 100 + Math.round(accuracy)) / 500) + 1
                const currLevel = Math.floor(xp / 500) + 1
                const recentDates = (ana.recentSessions || []).map(s => new Date(s.completed_at).toDateString())
                const uniqueDates = [...new Set(recentDates)]
                setStreak(Math.min(uniqueDates.length, 7))
                if (currLevel > prevLevel && sessions > 1) setTimeout(() => setLevelUpVal(currLevel), 1200)
                const newBadges = []
                if (sessions >= 1)               newBadges.push('first_test')
                if (sessions >= 10)              newBadges.push('sessions_10')
                if (sessions >= 50)              newBadges.push('sessions_50')
                if (Math.round(accuracy) >= 80)  newBadges.push('score_80')
                if (uniqueDates.length >= 3)     newBadges.push('streak_3')
                if (uniqueDates.length >= 7)     newBadges.push('streak_7')
                const subjectNames = [...new Set((ana.recentSessions || []).map(s => s.subject_name))]
                if (subjectNames.length >= 4)                        newBadges.push('all_subjects')
                if (subjectNames.includes('English'))                newBadges.push('english_pro')
                if (subjectNames.some(s => s?.includes('Math')))     newBadges.push('maths_pro')
                if (subjectNames.includes('Verbal Reasoning'))       newBadges.push('vr_pro')
                if (subjectNames.includes('Non-Verbal Reasoning'))   newBadges.push('nvr_pro')
                const hasPerfect = (ana.recentSessions || []).some(s => Number(s.score_percentage) === 100)
                if (hasPerfect) newBadges.push('perfect_score')
                const prev  = JSON.parse(localStorage.getItem(`badges_${studentId}`) || '[]')
                const fresh = newBadges.filter(b => !prev.includes(b))
                setEarnedBadges(newBadges)
                localStorage.setItem(`badges_${studentId}`, JSON.stringify(newBadges))
                if (fresh.length > 0) {
                    const badgeDef = BADGES.find(b => b.id === fresh[0])
                    if (badgeDef) setTimeout(() => setToastBadge(badgeDef), 1500)
                }
                const todayKey = `daily_${studentId}_${new Date().toDateString()}`
                setDailyDone(!!localStorage.getItem(todayKey))
            }
        } catch {
            try {
                const subRes = await api.get('/api/sessions/subjects')
                setSubjects(subRes.data.subjects || subRes.data || [])
            } catch { setError('Could not load subjects.') }
        } finally { setLoading(false) }
    }

    useEffect(() => {
        if (!selectedSubject) return
        setLoadingTopics(true)
        setSelectedTopic(null); setSelectedSubtopic(null); setTopics([]); setSubtopics([])
        api.get(`/api/sessions/subjects/${selectedSubject.id}/topics`)
            .then(res => setTopics(res.data.topics || res.data || []))
            .catch(() => setError('Could not load topics.'))
            .finally(() => setLoadingTopics(false))
    }, [selectedSubject])

    useEffect(() => {
        if (!selectedTopic) { setSubtopics([]); setSelectedSubtopic(null); return }
        setLoadingSubtopics(true); setSelectedSubtopic(null); setSubtopics([])
        api.get(`/api/sessions/topics/${selectedTopic.id}/subtopics`)
            .then(res => setSubtopics(res.data.subtopics || res.data || []))
            .catch(() => setError('Could not load subtopics.'))
            .finally(() => setLoadingSubtopics(false))
    }, [selectedTopic])

    const handleStart = async () => {
        if (!selectedSubject) return
        setStarting(true); setError('')
        try {
            const res = await api.post('/api/sessions/start', {
                studentId: parseInt(studentId), subjectId: selectedSubject.id,
                topicId: selectedTopic?.id || null, subtopicId: selectedSubtopic?.id || null,
                totalQuestions: questionCount, timeLimitSeconds: questionCount * 45,
                mode: (selectedTopic || selectedSubtopic) ? 'topic_drill' : 'practice',
            })
            const sessionId = res.data.sessionId || res.data.session_id || res.data.id
            localStorage.setItem(`daily_${studentId}_${new Date().toDateString()}`, '1')
            navigate(`/test/${sessionId}`)
        } catch (e) {
            setError(e.response?.data?.message || 'Failed to start session.')
            setStarting(false)
        }
    }

    const totalSessions = analytics?.total_sessions  ?? 0
    const avgAccuracy   = analytics?.overall_accuracy ?? 0
    const xp            = totalSessions * 100 + Math.round(avgAccuracy)
    const xpLevel       = Math.floor(xp / 500) + 1
    const targetingLabel = [
        selectedSubject?.name,
        selectedTopic    ? (selectedTopic.name    || selectedTopic.topic_name)       : null,
        selectedSubtopic ? (selectedSubtopic.name || selectedSubtopic.subtopic_name) : null,
    ].filter(Boolean).join(' › ')
    const displaySubjects = subjects.length > 0 ? subjects : [
        { id: 1, name: 'English' }, { id: 2, name: 'Mathematics' },
        { id: 3, name: 'Verbal Reasoning' }, { id: 4, name: 'Non-Verbal Reasoning' },
    ]
    const subjectStats = analytics?.subject_stats || []

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <LevelUpModal level={levelUpVal} onClose={() => setLevelUpVal(null)} />
            <AchievementToast badge={toastBadge} onDismiss={() => setToastBadge(null)} />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 1200 }}>
                <DashboardHero
                    title="Your practice hub 🚀"
                    subtitle="Pick a subject, run timed drills, and track XP and badges — styled like your parent dashboard."
                />
                <div className="card" style={{ marginBottom: '1.5rem', padding: '1.5rem' }}>
                    <div style={{ display: 'flex', alignItems: 'flex-start', gap: '1.25rem', flexWrap: 'wrap', marginBottom: '1.25rem' }}>
                        <div style={{ position: 'relative', flexShrink: 0 }}>
                            <div style={{ width: 68, height: 68, borderRadius: '50%', background: 'linear-gradient(135deg, #7c3aed, #06b6d4)', display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '2rem', boxShadow: '0 0 24px rgba(124,58,237,0.5)' }}>🎒</div>
                            <div style={{ position: 'absolute', bottom: -4, right: -4, width: 26, height: 26, borderRadius: '50%', background: 'linear-gradient(135deg, #FFD700, #F97316)', border: '2px solid #0f0a2a', display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '0.6rem', fontWeight: 900, color: '#1a0a0a' }}>{xpLevel}</div>
                        </div>
                        <div style={{ flex: 1, minWidth: 180 }}>
                            <h1 style={{ fontSize: '1.35rem', fontWeight: 900, margin: '0 0 4px', color: 'var(--clr-text)' }}>Hey there, champion! 👋</h1>
                            <p style={{ color: 'var(--clr-text-muted)', fontSize: '0.82rem', margin: 0 }}>{totalSessions} sessions completed · {earnedBadges.length} badges earned</p>
                        </div>
                        <div style={{ display: 'flex', gap: '1rem', flexShrink: 0, flexWrap: 'wrap' }}>
                            <MiniStat icon="📝" label="Sessions" value={totalSessions} />
                            <MiniStat icon="🎯" label="Accuracy" value={`${Math.round(avgAccuracy)}%`} />
                            <MiniStat icon="🏅" label="Badges"   value={earnedBadges.length} />
                            <button type="button" className="btn btn-outline btn-sm" onClick={() => navigate(`/mindmap/${studentId}`)}>
                                🗺️ My learning map
                            </button>
                            {parentToken && (
                                <button className="btn btn-ghost btn-sm" onClick={() => { switchToParent(); navigate('/dashboard') }}>← Parent</button>
                            )}
                        </div>
                    </div>
                    <XPBar xp={xp} animated />
                </div>

                {streak > 0 && (
                    <div style={{ marginBottom: '1.5rem' }}>
                        <StreakBanner streak={streak} lastActive={analytics?.recentSessions?.[0]?.completed_at} />
                    </div>
                )}

                <div style={{ marginBottom: '1.5rem' }}>
                    <DailyChallenge
                        completed={dailyDone}
                        challenge={{ title: "Today's Challenge", desc: `Complete ${questionCount} questions and score 80%+`, reward: '🏅 +150 XP + Streak bonus', icon: '⚡', color: '#f59e0b' }}
                        onStart={() => { setActiveTab('practice'); setTimeout(() => document.getElementById('start-section')?.scrollIntoView({ behavior: 'smooth' }), 100) }}
                    />
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1.5rem' }}>{error}</div>}

                <div style={{ display: 'flex', gap: 6, marginBottom: '1.5rem', background: 'var(--clr-surface)', border: '1px solid var(--clr-border)', borderRadius: 12, padding: 4 }}>
                    {HOME_TABS.map(tab => (
                        <button key={tab.key} onClick={() => setActiveTab(tab.key)} style={{
                            flex: 1, padding: '0.6rem 0.5rem', borderRadius: 9, border: 'none', cursor: 'pointer',
                            fontWeight: 700, fontSize: '0.82rem',
                            background: activeTab === tab.key ? 'linear-gradient(135deg, rgba(124,58,237,0.6), rgba(6,182,212,0.4))' : 'transparent',
                            color: activeTab === tab.key ? '#fff' : 'var(--clr-text-muted)',
                            transition: 'all 0.2s ease',
                            boxShadow: activeTab === tab.key ? '0 2px 12px rgba(124,58,237,0.3)' : 'none',
                        }}>{tab.label}</button>
                    ))}
                </div>

                {loading ? <LoadingSpinner /> : (
                    <>
                        {activeTab === 'practice' && (
                            <div id="start-section">
                                <SectionHeader step={1} title="Choose a Subject" emoji="✨" />
                                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(240px, 1fr))', gap: '1.25rem', marginBottom: '1.75rem' }}>
                                    {displaySubjects.map(subject => {
                                        const meta       = SUBJECT_META[subject.name] || { emoji: '📚', color: '#7c3aed', desc: 'Practice questions' }
                                        const isSelected = selectedSubject?.id === subject.id
                                        const stat       = subjectStats.find(s => s.subject_id === subject.id)
                                        const subjectPct = stat ? Math.round((stat.total_correct / Math.max(stat.total_attempted, 1)) * 100) : null
                                        return <SubjectCard key={subject.id} subject={subject} meta={meta} isSelected={isSelected} subjectPct={subjectPct} onClick={() => setSelectedSubject(subject)} />
                                    })}
                                </div>
                                {selectedSubject && (
                                    <div style={{ animation: 'fadeSlideUp 0.3s ease', marginBottom: '1.75rem' }}>
                                        <SectionHeader step={2} title="Choose a Topic" emoji="🎯" />
                                        {loadingTopics ? <LoadingSpinner /> : (
                                            <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                                                <PillBtn active={!selectedTopic} onClick={() => { setSelectedTopic(null); setSelectedSubtopic(null) }}>🔀 All Topics</PillBtn>
                                                {topics.map(t => <PillBtn key={t.id} active={selectedTopic?.id === t.id} onClick={() => setSelectedTopic(t)}>{t.name || t.topic_name}</PillBtn>)}
                                                {topics.length === 0 && <p className="text-muted text-sm">No topics found.</p>}
                                            </div>
                                        )}
                                    </div>
                                )}
                                {selectedTopic && (
                                    <div style={{ animation: 'fadeSlideUp 0.3s ease', marginBottom: '1.75rem' }}>
                                        <SectionHeader step={3} title="Choose a Subtopic" emoji="🔍" />
                                        {loadingSubtopics ? <LoadingSpinner /> : (
                                            <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                                                <PillBtn active={!selectedSubtopic} onClick={() => setSelectedSubtopic(null)}>🔀 All Subtopics</PillBtn>
                                                {subtopics.map(s => <PillBtn key={s.id} active={selectedSubtopic?.id === s.id} onClick={() => setSelectedSubtopic(s)}>{s.name || s.subtopic_name}</PillBtn>)}
                                                {subtopics.length === 0 && <p className="text-muted text-sm">No subtopics found.</p>}
                                            </div>
                                        )}
                                    </div>
                                )}
                                {selectedSubject && (
                                    <div className="card" style={{ animation: 'fadeSlideUp 0.3s ease' }}>
                                        <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '1rem' }}>
                                            <div style={{ width: 36, height: 36, borderRadius: 10, background: `${SUBJECT_META[selectedSubject.name]?.color || '#7c3aed'}22`, border: `1.5px solid ${SUBJECT_META[selectedSubject.name]?.color || '#7c3aed'}55`, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '1.2rem' }}>
                                                {SUBJECT_META[selectedSubject.name]?.emoji || '📚'}
                                            </div>
                                            <div>
                                                <h3 style={{ fontWeight: 800, margin: 0, fontSize: '1rem', color: 'var(--clr-text)' }}>Ready to Start? 🚀</h3>
                                                <p style={{ margin: 0, fontSize: '0.78rem', color: 'var(--clr-text-muted)' }}>
                                                    {targetingLabel}{!selectedTopic && ' · all topics'}{selectedTopic && !selectedSubtopic && ' · all subtopics'}
                                                </p>
                                            </div>
                                        </div>
                                        <div style={{ display: 'flex', gap: 8, marginBottom: '1.25rem', flexWrap: 'wrap' }}>
                                            <XPPreviewChip label="Base XP"      value={`+${questionCount * 10}`} color="#7c3aed" />
                                            <XPPreviewChip label="Bonus (80%+)" value="+50"                     color="#f59e0b" />
                                            <XPPreviewChip label="⏱ Speed"      value="+25"                     color="#06b6d4" />
                                        </div>
                                        <h4 style={{ fontSize: '0.85rem', fontWeight: 700, marginBottom: '0.6rem', color: 'var(--clr-text-muted)' }}>How many questions?</h4>
                                        <div style={{ display: 'flex', gap: 8, marginBottom: '1.25rem', flexWrap: 'wrap' }}>
                                            {QUESTION_COUNTS.map(n => (
                                                <button key={n} onClick={() => setQuestionCount(n)} style={{ width: 52, height: 52, borderRadius: 12, border: `2px solid ${questionCount === n ? '#7c3aed' : 'var(--clr-border)'}`, background: questionCount === n ? 'rgba(124,58,237,0.2)' : 'var(--clr-surface)', color: questionCount === n ? '#7c3aed' : 'var(--clr-text-muted)', fontWeight: 800, fontSize: '1rem', cursor: 'pointer', transition: 'all 0.2s ease', boxShadow: questionCount === n ? '0 0 14px rgba(124,58,237,0.3)' : 'none' }}>{n}</button>
                                            ))}
                                        </div>
                                        <p style={{ fontSize: '0.78rem', color: 'var(--clr-text-dim)', marginBottom: '1.25rem' }}>
                                            ⏱ ~{questionCount * 0.75} min · {selectedSubject.name}{selectedTopic && ` · ${selectedTopic.name || selectedTopic.topic_name}`}{selectedSubtopic && ` · ${selectedSubtopic.name || selectedSubtopic.subtopic_name}`}
                                        </p>
                                        <button onClick={handleStart} disabled={starting} style={{ width: '100%', padding: '1rem', borderRadius: 14, border: 'none', cursor: starting ? 'not-allowed' : 'pointer', background: starting ? 'var(--clr-surface-2)' : 'linear-gradient(135deg, #7c3aed, #06b6d4)', color: '#fff', fontWeight: 900, fontSize: '1.05rem', boxShadow: starting ? 'none' : '0 4px 24px rgba(124,58,237,0.5)', transition: 'all 0.2s ease' }}>
                                            {starting ? '⏳ Generating…' : `🚀 Start${selectedTopic ? ' Drill' : ' Test'} — ${selectedSubject.name}`}
                                        </button>
                                    </div>
                                )}
                                {analytics?.topic_stats?.length > 0 && (
                                    <div style={{ marginTop: '2rem' }}>
                                        <h2 style={{ fontWeight: 800, fontSize: '1.05rem', marginBottom: '1rem', color: 'var(--clr-text)' }}>📊 Recent Progress</h2>
                                        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(240px, 1fr))', gap: '0.75rem' }}>
                                            {analytics.topic_stats.slice(0, 6).map(t => <TopicProgressCard key={t.topic_id} topic={t} />)}
                                        </div>
                                    </div>
                                )}
                            </div>
                        )}

                        {activeTab === 'badges' && (
                            <div style={{ animation: 'fadeSlideUp 0.3s ease' }}>
                                <div className="card" style={{ textAlign: 'center', marginBottom: '1.5rem', background: 'linear-gradient(135deg, rgba(255,215,0,0.08), rgba(249,115,22,0.05))', border: '1.5px solid rgba(255,215,0,0.15)' }}>
                                    <div style={{ fontSize: '3rem', marginBottom: '0.5rem' }}>🏅</div>
                                    <div style={{ fontSize: '2.5rem', fontWeight: 900, color: '#FFD700', lineHeight: 1 }}>{earnedBadges.length}</div>
                                    <div style={{ color: 'var(--clr-text-muted)', fontSize: '0.85rem', marginTop: 4 }}>of {BADGES.length} badges earned</div>
                                    <div style={{ margin: '1rem auto 0', maxWidth: 300 }}>
                                        <div style={{ height: 8, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                                            <div style={{ height: '100%', borderRadius: 99, width: `${(earnedBadges.length / BADGES.length) * 100}%`, background: 'linear-gradient(90deg, #FFD700, #F97316)', transition: 'width 1s ease' }} />
                                        </div>
                                    </div>
                                </div>
                                {earnedBadges.length > 0 && (
                                    <div style={{ marginBottom: '1.5rem' }}>
                                        <h3 style={{ fontWeight: 700, fontSize: '0.9rem', color: 'var(--clr-text-muted)', textTransform: 'uppercase', letterSpacing: '0.08em', marginBottom: '0.75rem' }}>✅ Earned ({earnedBadges.length})</h3>
                                        <BadgeCollection earned={earnedBadges} showLocked={false} />
                                    </div>
                                )}
                                <div>
                                    <h3 style={{ fontWeight: 700, fontSize: '0.9rem', color: 'var(--clr-text-dim)', textTransform: 'uppercase', letterSpacing: '0.08em', marginBottom: '0.75rem' }}>🔒 Locked ({BADGES.length - earnedBadges.length})</h3>
                                    <BadgeCollection earned={earnedBadges} showLocked />
                                </div>
                            </div>
                        )}

                        {activeTab === 'stats' && (
                            <div style={{ animation: 'fadeSlideUp 0.3s ease' }}>
                                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(160px, 1fr))', gap: '0.75rem', marginBottom: '1.5rem' }}>
                                    {[
                                        { icon: '📝', label: 'Sessions',   value: totalSessions },
                                        { icon: '🎯', label: 'Avg Score',  value: `${Math.round(avgAccuracy)}%` },
                                        { icon: '🔥', label: 'Day Streak', value: streak },
                                        { icon: '🏅', label: 'Badges',     value: earnedBadges.length },
                                        { icon: '⚡', label: 'Total XP',   value: xp },
                                        { icon: '🎓', label: 'Level',      value: xpLevel },
                                    ].map(s => (
                                        <div key={s.label} style={{ borderRadius: 14, padding: '1rem', background: 'var(--clr-surface)', border: '1.5px solid var(--clr-border)', textAlign: 'center' }}>
                                            <div style={{ fontSize: '1.5rem', marginBottom: 4 }}>{s.icon}</div>
                                            <div style={{ fontWeight: 900, fontSize: '1.3rem', color: 'var(--clr-text)' }}>{s.value}</div>
                                            <div style={{ fontSize: '0.7rem', color: 'var(--clr-text-dim)', marginTop: 2 }}>{s.label}</div>
                                        </div>
                                    ))}
                                </div>
                                {subjectStats.length > 0 && (
                                    <div className="card" style={{ marginBottom: '1.5rem' }}>
                                        <h3 style={{ fontWeight: 800, fontSize: '1rem', marginBottom: '1rem', color: 'var(--clr-text)' }}>Subject Breakdown</h3>
                                        {subjectStats.filter(s => s.total_attempted > 0).map(s => {
                                            const meta = SUBJECT_META[s.subject_name] || { emoji: '📚', color: '#7c3aed' }
                                            const pct  = Math.round((s.total_correct / Math.max(s.total_attempted, 1)) * 100)
                                            return (
                                                <div key={s.subject_id} style={{ marginBottom: '1rem' }}>
                                                    <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
                                                        <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                                                            <span style={{ fontSize: '1.1rem' }}>{meta.emoji}</span>
                                                            <span style={{ fontWeight: 600, fontSize: '0.9rem', color: 'var(--clr-text)' }}>{s.subject_name}</span>
                                                        </div>
                                                        <span style={{ fontWeight: 800, color: meta.color }}>{pct}%</span>
                                                    </div>
                                                    <div style={{ height: 8, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                                                        <div style={{ height: '100%', width: `${pct}%`, borderRadius: 99, background: meta.color, transition: 'width 0.8s ease' }} />
                                                    </div>
                                                    <p style={{ fontSize: '0.72rem', color: 'var(--clr-text-dim)', marginTop: 3 }}>{s.total_correct}/{s.total_attempted} correct · {s.topics_attempted} topics</p>
                                                </div>
                                            )
                                        })}
                                    </div>
                                )}
                                {analytics?.topicStats?.filter(t => Number(t.accuracy_percentage) < 60).length > 0 && (
                                    <div className="card" style={{ background: 'rgba(239,68,68,0.05)', border: '1.5px solid rgba(239,68,68,0.15)' }}>
                                        <h3 style={{ fontWeight: 800, fontSize: '1rem', marginBottom: '0.75rem', color: 'var(--clr-text)' }}>⚠️ Focus Areas</h3>
                                        {analytics.topicStats.filter(t => Number(t.accuracy_percentage) < 60).sort((a,b) => Number(a.accuracy_percentage)-Number(b.accuracy_percentage)).slice(0,5).map(t => (
                                            <div key={t.topic_id} style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', padding: '0.5rem 0', borderBottom: '1px solid var(--clr-border)' }}>
                                                <span style={{ fontSize: '0.85rem', color: 'var(--clr-text)' }}>{t.topic_name}</span>
                                                <span style={{ fontSize: '0.85rem', fontWeight: 700, color: '#f87171' }}>{Math.round(Number(t.accuracy_percentage))}%</span>
                                            </div>
                                        ))}
                                    </div>
                                )}
                            </div>
                        )}

                        {activeTab === 'history' && <HistoryTab studentId={studentId} />}
                        {activeTab === 'leaderboard' && <LeaderboardTab studentId={studentId} />}
                    </>
                )}
            </div>
            <style>{`@keyframes fadeSlideUp { from{opacity:0;transform:translateY(16px)} to{opacity:1;transform:translateY(0)} }`}</style>
        </div>
    )
}

function MiniStat({ icon, label, value }) {
    return (
        <div style={{ textAlign: 'center' }}>
            <div style={{ fontSize: '1.1rem' }}>{icon}</div>
            <div style={{ fontWeight: 800, fontSize: '1rem', color: 'var(--clr-text)' }}>{value}</div>
            <div style={{ fontSize: '0.65rem', color: 'var(--clr-text-dim)' }}>{label}</div>
        </div>
    )
}
function SectionHeader({ step, title, emoji }) {
    return (
        <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: '1rem' }}>
            <div style={{ width: 28, height: 28, borderRadius: '50%', flexShrink: 0, background: 'rgba(124,58,237,0.2)', border: '1.5px solid rgba(124,58,237,0.4)', display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '0.75rem', fontWeight: 900, color: '#7c3aed' }}>{step}</div>
            <h2 style={{ fontWeight: 800, fontSize: '1.05rem', margin: 0, color: 'var(--clr-text)' }}>{emoji} {title}</h2>
        </div>
    )
}
function PillBtn({ children, active, onClick }) {
    return (
        <button onClick={onClick} style={{ padding: '0.45rem 1rem', borderRadius: 99, cursor: 'pointer', fontWeight: 600, fontSize: '0.82rem', background: active ? 'rgba(124,58,237,0.2)' : 'var(--clr-surface)', color: active ? '#7c3aed' : 'var(--clr-text-muted)', border: `1.5px solid ${active ? 'rgba(124,58,237,0.45)' : 'var(--clr-border)'}`, transition: 'all 0.2s ease', boxShadow: active ? '0 0 12px rgba(124,58,237,0.2)' : 'none' }}>{children}</button>
    )
}
function SubjectCard({ subject, meta, isSelected, subjectPct, onClick }) {
    return (
        <button onClick={onClick} style={{ background: isSelected ? `linear-gradient(135deg, ${meta.color}22, ${meta.color}11)` : 'var(--clr-surface)', border: `2px solid ${isSelected ? meta.color + '66' : 'var(--clr-border)'}`, borderRadius: 20, padding: '1.75rem', cursor: 'pointer', textAlign: 'left', backdropFilter: 'blur(12px)', transition: 'all 0.25s ease', transform: isSelected ? 'scale(1.02) translateY(-2px)' : 'scale(1)', boxShadow: isSelected ? `0 8px 32px ${meta.color}22` : 'var(--shadow-sm)' }}>
            <div style={{ fontSize: '2.4rem', marginBottom: '0.75rem' }}>{meta.emoji}</div>
            <h3 style={{ fontWeight: 800, fontSize: '1.05rem', color: isSelected ? meta.color : 'var(--clr-text)', marginBottom: 3 }}>{subject.name}</h3>
            <p style={{ fontSize: '0.82rem', color: 'var(--clr-text-muted)', marginBottom: subjectPct !== null ? '0.6rem' : 0 }}>{meta.desc}</p>
            {subjectPct !== null && (
                <div>
                    <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 3 }}>
                        <span style={{ fontSize: '0.65rem', color: 'var(--clr-text-dim)' }}>Your accuracy</span>
                        <span style={{ fontSize: '0.65rem', fontWeight: 700, color: meta.color }}>{subjectPct}%</span>
                    </div>
                    <div style={{ height: 3, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                        <div style={{ height: '100%', width: `${subjectPct}%`, borderRadius: 99, background: meta.color }} />
                    </div>
                </div>
            )}
            {isSelected && <div style={{ marginTop: '0.5rem', fontSize: '0.7rem', fontWeight: 700, color: meta.color }}>✓ Selected</div>}
        </button>
    )
}
function TopicProgressCard({ topic }) {
    const pct   = Math.round((topic.correct_answers / Math.max(topic.total_attempts, 1)) * 100)
    const color = pct >= 70 ? '#14b8a6' : pct >= 40 ? '#f59e0b' : '#ef4444'
    return (
        <div style={{ borderRadius: 16, padding: '1.1rem', background: 'var(--clr-surface)', border: '1.5px solid var(--clr-border)' }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
                <p style={{ fontWeight: 600, fontSize: '0.82rem', margin: 0, color: 'var(--clr-text)' }}>{topic.topic_name}</p>
                <span style={{ fontWeight: 800, color, fontSize: '0.82rem' }}>{pct}%</span>
            </div>
            <div style={{ height: 5, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                <div style={{ height: '100%', width: `${pct}%`, borderRadius: 99, background: color, transition: 'width 0.6s ease' }} />
            </div>
            <p style={{ fontSize: '0.68rem', color: 'var(--clr-text-dim)', marginTop: 4, marginBottom: 0 }}>{topic.correct_answers}/{topic.total_attempts} correct</p>
        </div>
    )
}
function XPPreviewChip({ label, value, color }) {
    return (
        <div style={{ display: 'flex', alignItems: 'center', gap: 5, padding: '4px 10px', borderRadius: 99, background: `${color}15`, border: `1px solid ${color}33`, fontSize: '0.72rem', color: color, fontWeight: 700 }}>
            <span>{value}</span>
            <span style={{ color: 'var(--clr-text-dim)', fontWeight: 400 }}>{label}</span>
        </div>
    )
}

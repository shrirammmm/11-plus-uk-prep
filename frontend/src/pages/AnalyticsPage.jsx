import { useState, useEffect } from 'react'
import { useParams } from 'react-router-dom'
import {
    RadarChart, Radar, PolarGrid, PolarAngleAxis, PolarRadiusAxis,
    BarChart, Bar, XAxis, YAxis, Tooltip, CartesianGrid, ResponsiveContainer
} from 'recharts'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'

export default function AnalyticsPage() {
    const { studentId } = useParams()
    const [data, setData] = useState(null)
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')

    useEffect(() => {
        api.get(`/api/analytics/student/${studentId}`)
            .then((r) => setData(r.data))
            .catch(() => setError('Could not load analytics.'))
            .finally(() => setLoading(false))
    }, [studentId])

    // BULLETPROOF MATH: Calculate percentage manually if the DB column is empty
    const radarData = (data?.topicStats || []).map((t) => {
        const attempted = Number(t.total_attempted) || 0;
        const correct = Number(t.total_correct) || 0;
        const fallbackAccuracy = attempted > 0 ? (correct / attempted) * 100 : 0;

        return { 
            topic: t.topic_name, 
            accuracy: Math.round(Number(t.accuracy_percentage) || fallbackAccuracy) 
        };
    });

    const sessionData = (data?.recentSessions || []).map((s) => {
        const totalQ = Number(s.total_questions) || 0;
        const correctQ = Number(s.correct_count) || 0;
        const fallbackScore = totalQ > 0 ? (correctQ / totalQ) * 100 : 0;

        return {
            date: new Date(s.started_at || s.completed_at || Date.now()).toLocaleDateString('en-GB', { day: '2-digit', month: 'short' }),
            score: Math.round(Number(s.score_percentage) || fallbackScore)
        };
    }).reverse(); 

    const weakTopics = radarData.filter((t) => t.accuracy < 60).sort((a, b) => a.accuracy - b.accuracy)

    // Calculate Summary Card stats using our newly calculated scores
    const totalSessions = data?.recentSessions?.length || 0;
    const allScores = sessionData.map(s => s.score);
    const avgScore = allScores.length > 0 ? (allScores.reduce((a, b) => a + b, 0) / allScores.length) : 0;
    const bestScore = allScores.length > 0 ? Math.max(...allScores) : 0;

    return (
        <div className="page-bg">
            <div className="orb orb-violet" style={{ opacity: 0.4 }} />
            <Navbar />
            <div className="container section" style={{ position: 'relative', zIndex: 1 }}>
                <h1 className="display-md" style={{ marginBottom: '0.5rem' }}>📊 Performance Analytics</h1>
                <p className="text-muted" style={{ marginBottom: '2rem' }}>
                    Student ID: {studentId}
                </p>

                {loading && <LoadingSpinner />}
                {error && <div className="alert alert-error">{error}</div>}

                {data && (
                    <>
                        <div className="grid-4" style={{ marginBottom: '2rem' }}>
                            {[
                                { label: 'Sessions', val: totalSessions, icon: '📝' },
                                { label: 'Avg Score', val: `${Math.round(avgScore)}%`, icon: '🎯' },
                                { label: 'Best Score', val: `${Math.round(bestScore)}%`, icon: '🏆' },
                                { label: 'Topics Covered', val: radarData.length, icon: '📚' },
                            ].map((c) => (
                                <div key={c.label} className="card text-center">
                                    <span style={{ fontSize: '2rem' }}>{c.icon}</span>
                                    <p className="display-sm" style={{ margin: '0.5rem 0' }}>{c.val}</p>
                                    <p className="text-muted text-sm">{c.label}</p>
                                </div>
                            ))}
                        </div>

                        <div className="grid-2" style={{ marginBottom: '2rem' }}>
                            <div className="card">
                                <h2 className="display-sm" style={{ marginBottom: '1rem' }}>Topic Accuracy</h2>
                                {radarData.length > 0 ? (
                                    <ResponsiveContainer width="100%" height={260}>
                                        <RadarChart data={radarData}>
                                            <PolarGrid stroke="rgba(255,255,255,0.1)" />
                                            <PolarAngleAxis dataKey="topic" tick={{ fill: '#9ca3af', fontSize: 11 }} />
                                            <PolarRadiusAxis angle={30} domain={[0, 100]} tick={{ fill: '#6b7280', fontSize: 10 }} />
                                            <Radar name="Accuracy" dataKey="accuracy" stroke="#7c3aed" fill="#7c3aed" fillOpacity={0.35} />
                                        </RadarChart>
                                    </ResponsiveContainer>
                                ) : <p className="text-muted text-sm">No data yet — complete some sessions first.</p>}
                            </div>

                            <div className="card">
                                <h2 className="display-sm" style={{ marginBottom: '1rem' }}>Session Scores</h2>
                                {sessionData.length > 0 ? (
                                    <ResponsiveContainer width="100%" height={260}>
                                        <BarChart data={sessionData}>
                                            <CartesianGrid strokeDasharray="3 3" stroke="rgba(255,255,255,0.07)" />
                                            <XAxis dataKey="date" tick={{ fill: '#9ca3af', fontSize: 11 }} />
                                            <YAxis domain={[0, 100]} unit="%" tick={{ fill: '#9ca3af', fontSize: 11 }} />
                                            <Tooltip
                                                contentStyle={{ background: '#1a1340', border: '1px solid rgba(255,255,255,0.1)', borderRadius: 8 }}
                                                labelStyle={{ color: '#f1f0ff' }}
                                                itemStyle={{ color: '#a78bfa' }}
                                            />
                                            <Bar dataKey="score" fill="#7c3aed" radius={[4, 4, 0, 0]} />
                                        </BarChart>
                                    </ResponsiveContainer>
                                ) : <p className="text-muted text-sm">No sessions yet.</p>}
                            </div>
                        </div>

                        {weakTopics.length > 0 && (
                            <div className="card">
                                <h2 className="display-sm" style={{ marginBottom: '1rem' }}>⚠️ Needs Improvement</h2>
                                <div className="flex-col gap-sm">
                                    {weakTopics.map((t) => (
                                        <div key={t.topic} className="flex items-center gap-md glass" style={{ padding: '0.75rem 1rem', borderRadius: 'var(--r-md)' }}>
                                            <span style={{ flex: 1, fontWeight: 500 }}>{t.topic}</span>
                                            <span className="badge badge-rose">{t.accuracy}%</span>
                                        </div>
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
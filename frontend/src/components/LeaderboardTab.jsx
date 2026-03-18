// src/components/LeaderboardTab.jsx
import { useState, useEffect } from 'react'
import api from '../api/api'
import LoadingSpinner from './LoadingSpinner'

const METRICS = [
    { key: 'xp',            label: '⚡ XP',       color: '#7c3aed', format: v => `${v} XP`  },
    { key: 'avg_accuracy',  label: '🎯 Accuracy',  color: '#14b8a6', format: v => `${Math.round(v)}%` },
    { key: 'total_sessions',label: '📝 Sessions',  color: '#f59e0b', format: v => `${v}`     },
    { key: 'streak',        label: '🔥 Streak',    color: '#ef4444', format: v => `${v} days` },
]

const MEDALS = ['🥇', '🥈', '🥉']

export default function LeaderboardTab({ studentId }) {
    const [data,    setData]    = useState([])
    const [loading, setLoading] = useState(true)
    const [error,   setError]   = useState('')
    const [metric,  setMetric]  = useState('xp')

    useEffect(() => {
        api.get('/api/analytics/leaderboard')
            .then(res => setData(res.data.leaderboard || []))
            .catch(() => setError('Could not load leaderboard.'))
            .finally(() => setLoading(false))
    }, [])

    if (loading) return <LoadingSpinner />
    if (error)   return <p style={{ color: '#ef4444', textAlign: 'center' }}>{error}</p>

    const active   = METRICS.find(m => m.key === metric)
    const sorted   = [...data].sort((a, b) => Number(b[metric]) - Number(a[metric]))
    const myRank   = sorted.findIndex(s => String(s.student_id) === String(studentId)) + 1
    const myEntry  = sorted.find(s => String(s.student_id) === String(studentId))

    return (
        <div style={{ animation: 'fadeSlideUp 0.3s ease' }}>

            {/* My rank banner */}
            {myEntry && (
                <div style={{
                    borderRadius: 16, padding: '1rem 1.5rem', marginBottom: '1.5rem',
                    background: 'linear-gradient(135deg, rgba(124,58,237,0.12), rgba(6,182,212,0.08))',
                    border: '1.5px solid rgba(124,58,237,0.30)',
                    display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '1rem',
                }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
                        <div style={{ width: 48, height: 48, borderRadius: '50%', background: 'linear-gradient(135deg,#7c3aed,#06b6d4)', display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '1.4rem' }}>
                            {myRank <= 3 ? MEDALS[myRank - 1] : `#${myRank}`}
                        </div>
                        <div>
                            <p style={{ fontWeight: 800, fontSize: '1rem', margin: 0, color: 'var(--clr-text)' }}>
                                You are ranked #{myRank} out of {sorted.length}
                            </p>
                            <p style={{ fontSize: '0.78rem', color: 'var(--clr-text-muted)', margin: 0 }}>
                                {active.format(Number(myEntry[metric]))} · Level {myEntry.level} · {myEntry.streak} day streak
                            </p>
                        </div>
                    </div>
                    <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
                        <MiniStat label="XP"       value={`${myEntry.xp}`}                         color="#7c3aed" />
                        <MiniStat label="Accuracy" value={`${Math.round(myEntry.avg_accuracy)}%`}  color="#14b8a6" />
                        <MiniStat label="Sessions" value={`${myEntry.total_sessions}`}              color="#f59e0b" />
                        <MiniStat label="Streak"   value={`${myEntry.streak}d`}                    color="#ef4444" />
                    </div>
                </div>
            )}

            {/* Metric toggle */}
            <div style={{ display: 'flex', gap: 8, marginBottom: '1.25rem', flexWrap: 'wrap' }}>
                {METRICS.map(m => (
                    <button key={m.key} onClick={() => setMetric(m.key)} style={{
                        padding: '0.45rem 1rem', borderRadius: 99, cursor: 'pointer',
                        fontWeight: 700, fontSize: '0.82rem',
                        background: metric === m.key ? m.color : 'var(--clr-surface)',
                        color: metric === m.key ? '#fff' : 'var(--clr-text-muted)',
                        border: `1.5px solid ${metric === m.key ? m.color : 'var(--clr-border)'}`,
                        transition: 'all 0.2s ease',
                        boxShadow: metric === m.key ? `0 4px 14px ${m.color}55` : 'none',
                    }}>
                        {m.label}
                    </button>
                ))}
            </div>

            {/* Top 3 podium */}
            {sorted.length >= 3 && (
                <div style={{ display: 'flex', alignItems: 'flex-end', justifyContent: 'center', gap: '1rem', marginBottom: '1.5rem' }}>
                    {/* 2nd place */}
                    <PodiumCard entry={sorted[1]} rank={2} metric={metric} active={active} isMe={String(sorted[1]?.student_id) === String(studentId)} height={110} />
                    {/* 1st place */}
                    <PodiumCard entry={sorted[0]} rank={1} metric={metric} active={active} isMe={String(sorted[0]?.student_id) === String(studentId)} height={140} />
                    {/* 3rd place */}
                    <PodiumCard entry={sorted[2]} rank={3} metric={metric} active={active} isMe={String(sorted[2]?.student_id) === String(studentId)} height={90} />
                </div>
            )}

            {/* Full leaderboard list */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: '0.6rem' }}>
                {sorted.map((entry, i) => {
                    const isMe    = String(entry.student_id) === String(studentId)
                    const rank    = i + 1
                    const medal   = rank <= 3 ? MEDALS[rank - 1] : null
                    const pct     = sorted[0] ? (Number(entry[metric]) / Number(sorted[0][metric])) * 100 : 0

                    return (
                        <div key={entry.student_id} style={{
                            display: 'flex', alignItems: 'center', gap: '1rem',
                            padding: '0.9rem 1.25rem', borderRadius: 14,
                            background: isMe
                                ? 'linear-gradient(135deg, rgba(124,58,237,0.12), rgba(6,182,212,0.08))'
                                : 'var(--clr-surface)',
                            border: `1.5px solid ${isMe ? 'rgba(124,58,237,0.40)' : 'var(--clr-border)'}`,
                            transition: 'all 0.2s ease',
                            boxShadow: isMe ? '0 4px 16px rgba(124,58,237,0.15)' : 'none',
                        }}>
                            {/* Rank */}
                            <div style={{ width: 36, textAlign: 'center', flexShrink: 0 }}>
                                {medal
                                    ? <span style={{ fontSize: '1.4rem' }}>{medal}</span>
                                    : <span style={{ fontWeight: 800, fontSize: '0.95rem', color: 'var(--clr-text-muted)' }}>#{rank}</span>
                                }
                            </div>

                            {/* Avatar */}
                            <div style={{
                                width: 38, height: 38, borderRadius: '50%', flexShrink: 0,
                                background: isMe
                                    ? 'linear-gradient(135deg,#7c3aed,#06b6d4)'
                                    : 'var(--clr-surface-2)',
                                display: 'flex', alignItems: 'center', justifyContent: 'center',
                                fontSize: '1.1rem',
                                border: isMe ? '2px solid rgba(124,58,237,0.5)' : '1.5px solid var(--clr-border)',
                            }}>
                                🧒
                            </div>

                            {/* Name + bar */}
                            <div style={{ flex: 1, minWidth: 0 }}>
                                <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 4 }}>
                                    <span style={{ fontWeight: isMe ? 800 : 600, fontSize: '0.9rem', color: isMe ? '#7c3aed' : 'var(--clr-text)' }}>
                                        {entry.name} {isMe && '(You)'}
                                    </span>
                                    <span style={{ fontWeight: 700, fontSize: '0.88rem', color: active.color }}>
                                        {active.format(Number(entry[metric]))}
                                    </span>
                                </div>
                                {/* Progress bar relative to #1 */}
                                <div style={{ height: 5, borderRadius: 99, background: 'var(--clr-surface-2)' }}>
                                    <div style={{
                                        height: '100%', width: `${pct}%`, borderRadius: 99,
                                        background: isMe
                                            ? 'linear-gradient(90deg,#7c3aed,#06b6d4)'
                                            : active.color,
                                        transition: 'width 0.8s ease',
                                    }} />
                                </div>
                            </div>

                            {/* Mini stats */}
                            <div style={{ display: 'flex', gap: 10, flexShrink: 0, flexWrap: 'wrap' }}>
                                {metric !== 'xp'            && <MiniStat label="XP"  value={`${entry.xp}`}                                  color="#7c3aed" />}
                                {metric !== 'avg_accuracy'  && <MiniStat label="Acc" value={`${Math.round(entry.avg_accuracy)}%`}            color="#14b8a6" />}
                                {metric !== 'total_sessions'&& <MiniStat label="Ses" value={`${entry.total_sessions}`}                       color="#f59e0b" />}
                                {metric !== 'streak'        && <MiniStat label="🔥"  value={`${entry.streak}d`}                             color="#ef4444" />}
                            </div>
                        </div>
                    )
                })}
            </div>

            {sorted.length === 0 && (
                <div style={{ textAlign: 'center', padding: '3rem', color: 'var(--clr-text-muted)' }}>
                    <div style={{ fontSize: '3rem', marginBottom: '1rem' }}>🏆</div>
                    <p>No students on the leaderboard yet. Complete a test to appear here!</p>
                </div>
            )}
        </div>
    )
}

function PodiumCard({ entry, rank, metric, active, isMe, height }) {
    if (!entry) return null
    const colors = {
        1: { bg: 'rgba(255,215,0,0.15)',  border: 'rgba(255,215,0,0.50)',  text: '#b45309' },
        2: { bg: 'rgba(192,192,192,0.15)',border: 'rgba(192,192,192,0.50)',text: '#6b7280' },
        3: { bg: 'rgba(205,127,50,0.15)', border: 'rgba(205,127,50,0.50)', text: '#92400e' },
    }
    const c = colors[rank]
    return (
        <div style={{
            flex: 1, maxWidth: 160, textAlign: 'center',
            background: isMe ? 'rgba(124,58,237,0.12)' : c.bg,
            borderRadius: 16, padding: '1rem 0.75rem',
            border: `2px solid ${isMe ? 'rgba(124,58,237,0.5)' : c.border}`,
            height, display: 'flex', flexDirection: 'column',
            alignItems: 'center', justifyContent: 'flex-end',
            boxShadow: rank === 1 ? '0 8px 24px rgba(255,215,0,0.25)' : 'none',
            transition: 'transform 0.2s',
        }}>
            <div style={{ fontSize: rank === 1 ? '2rem' : '1.6rem', marginBottom: 4 }}>
                {['🥇','🥈','🥉'][rank - 1]}
            </div>
            <div style={{ fontSize: '1.2rem', marginBottom: 4 }}>🧒</div>
            <p style={{ fontWeight: 800, fontSize: '0.85rem', margin: '0 0 2px', color: isMe ? '#7c3aed' : c.text }}>
                {entry.name}{isMe && ' 👋'}
            </p>
            <p style={{ fontWeight: 700, fontSize: '0.78rem', margin: 0, color: active.color }}>
                {active.format(Number(entry[metric]))}
            </p>
        </div>
    )
}

function MiniStat({ label, value, color }) {
    return (
        <div style={{ textAlign: 'center', minWidth: 36 }}>
            <div style={{ fontWeight: 800, fontSize: '0.82rem', color }}>{value}</div>
            <div style={{ fontSize: '0.62rem', color: 'var(--clr-text-dim)' }}>{label}</div>
        </div>
    )
}

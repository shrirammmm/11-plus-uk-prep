// src/components/Gamification.jsx
import { useState, useEffect, useRef, useCallback } from 'react'

const G = {
    gold:   '#FFD700', amber:  '#F59E0B', teal:   '#14B8A6',
    violet: '#7C3AED', rose:   '#F43F5E', sky:    '#0EA5E9',
    lime:   '#84CC16', orange: '#F97316', purple: '#A855F7', pink: '#EC4899',
}

export const BADGES = [
    { id: 'first_test',    emoji: '🎉', label: 'First Test',    desc: 'Completed your very first test!',         color: G.teal   },
    { id: 'streak_3',      emoji: '🔥', label: 'On Fire',       desc: '3-day practice streak',                  color: G.orange },
    { id: 'streak_7',      emoji: '⚡', label: 'Lightning',     desc: '7-day practice streak',                  color: G.amber  },
    { id: 'streak_30',     emoji: '🌟', label: 'Star Student',  desc: '30-day practice streak',                 color: G.gold   },
    { id: 'perfect_score', emoji: '💎', label: 'Perfect!',      desc: 'Scored 100% on a test',                  color: G.sky    },
    { id: 'score_80',      emoji: '🏆', label: 'Champion',      desc: 'Scored 80% or more',                     color: G.gold   },
    { id: 'speed_demon',   emoji: '⚡', label: 'Speed Demon',   desc: 'Finished in under 5 minutes',            color: G.violet },
    { id: 'english_pro',   emoji: '📖', label: 'Word Wizard',   desc: 'Mastered English topics',                color: G.purple },
    { id: 'maths_pro',     emoji: '🔢', label: 'Number Ninja',  desc: 'Mastered Maths topics',                  color: G.teal   },
    { id: 'vr_pro',        emoji: '🧩', label: 'Code Cracker',  desc: 'Mastered Verbal Reasoning',              color: G.amber  },
    { id: 'nvr_pro',       emoji: '🔷', label: 'Shape Shifter', desc: 'Mastered Non-Verbal Reasoning',          color: G.sky    },
    { id: 'sessions_10',   emoji: '📚', label: 'Bookworm',      desc: 'Completed 10 practice sessions',         color: G.lime   },
    { id: 'sessions_50',   emoji: '🎓', label: 'Scholar',       desc: 'Completed 50 practice sessions',         color: G.gold   },
    { id: 'comeback',      emoji: '💪', label: 'Comeback Kid',  desc: 'Improved by 20+ points from last test',  color: G.rose   },
    { id: 'early_bird',    emoji: '🌅', label: 'Early Bird',    desc: 'Practised before 8am',                   color: G.orange },
    { id: 'night_owl',     emoji: '🦉', label: 'Night Owl',     desc: 'Practised after 9pm',                    color: G.violet },
    { id: 'all_subjects',  emoji: '🌈', label: 'All-Rounder',   desc: 'Tried all 4 subjects',                   color: G.pink   },
    { id: 'no_mistakes',   emoji: '✨', label: 'Flawless',      desc: 'Completed a test with no wrong answers', color: G.gold   },
]

// ─── XP Bar ──────────────────────────────────────────────────────────────────
export function XPBar({ xp = 0, animated = true }) {
    const level    = Math.floor(xp / 500) + 1
    const progress = ((xp % 500) / 500) * 100
    const xpToNext = 500 - (xp % 500)
    const [width, setWidth] = useState(animated ? 0 : progress)

    useEffect(() => {
        if (!animated) return
        const t = setTimeout(() => setWidth(progress), 300)
        return () => clearTimeout(t)
    }, [progress, animated])

    return (
        <div style={{ width: '100%' }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                    <LevelBadge level={level} size="sm" />
                    {/* FIX: was color: '#fff' */}
                    <span style={{ fontWeight: 700, fontSize: '0.9rem', color: 'var(--clr-text)' }}>
                        Level {level}
                    </span>
                </div>
                {/* FIX: was rgba(255,255,255,0.5) */}
                <span style={{ fontSize: '0.75rem', color: 'var(--clr-text-muted)' }}>
                    {xpToNext} XP to next level
                </span>
            </div>

            {/* Track — FIX: was rgba(255,255,255,0.08) bg and rgba(255,255,255,0.06) border */}
            <div style={{
                height: 14, borderRadius: 99,
                background: 'var(--clr-surface-2)',
                border: '1px solid var(--clr-border)',
                overflow: 'hidden', position: 'relative',
            }}>
                {/* Shine stripes */}
                <div style={{
                    position: 'absolute', inset: 0,
                    backgroundImage: 'repeating-linear-gradient(45deg, rgba(255,255,255,0.03) 0px, rgba(255,255,255,0.03) 10px, transparent 10px, transparent 20px)',
                }} />
                {/* Fill */}
                <div style={{
                    height: '100%', width: `${width}%`, borderRadius: 99,
                    background: `linear-gradient(90deg, ${G.violet}, ${G.sky}, ${G.teal})`,
                    boxShadow: `0 0 12px ${G.violet}88`,
                    transition: 'width 1s cubic-bezier(.34,1.56,.64,1)',
                    position: 'relative', overflow: 'hidden',
                }}>
                    <div style={{
                        position: 'absolute', top: 0, left: '-100%',
                        width: '60%', height: '100%',
                        background: 'linear-gradient(90deg, transparent, rgba(255,255,255,0.35), transparent)',
                        animation: 'xpShimmer 2s infinite',
                    }} />
                </div>
            </div>

            {/* FIX: was rgba(255,255,255,0.4) */}
            <div style={{ textAlign: 'right', marginTop: 4 }}>
                <span style={{ fontSize: '0.7rem', color: 'var(--clr-text-dim)' }}>
                    {xp} XP total
                </span>
            </div>

            <style>{`@keyframes xpShimmer { 0%{left:-100%} 100%{left:200%} }`}</style>
        </div>
    )
}

// ─── Level Badge ──────────────────────────────────────────────────────────────
export function LevelBadge({ level = 1, size = 'md' }) {
    const sizes = { sm: { outer: 28, font: '0.65rem' }, md: { outer: 44, font: '0.85rem' }, lg: { outer: 64, font: '1.2rem' } }
    const s = sizes[size] || sizes.md
    const tierColor = level >= 20 ? G.gold : level >= 10 ? G.violet : level >= 5 ? G.teal : G.sky

    return (
        <div style={{
            width: s.outer, height: s.outer, borderRadius: '50%',
            background: `radial-gradient(circle at 35% 35%, ${tierColor}cc, ${tierColor}55)`,
            border: `2px solid ${tierColor}`,
            boxShadow: `0 0 10px ${tierColor}66`,
            display: 'flex', alignItems: 'center', justifyContent: 'center',
            fontWeight: 900, fontSize: s.font,
            color: '#fff',                     // intentional: always white inside coloured badge
            textShadow: '0 1px 3px rgba(0,0,0,0.5)',
            flexShrink: 0,
        }}>
            {level}
        </div>
    )
}

// ─── Streak Banner ────────────────────────────────────────────────────────────
export function StreakBanner({ streak = 0, lastActive = null }) {
    const isActiveToday = lastActive
        ? new Date(lastActive).toDateString() === new Date().toDateString()
        : false

    const milestones    = [3, 7, 14, 30, 60, 100]
    const nextMilestone = milestones.find(m => m > streak) || 100
    const prevMilestone = [...milestones].reverse().find(m => m <= streak) || 0
    const progress      = prevMilestone === nextMilestone ? 100
        : ((streak - prevMilestone) / (nextMilestone - prevMilestone)) * 100

    const flameSize = streak >= 30 ? '2.8rem' : streak >= 7 ? '2.2rem' : '1.8rem'
    const glowColor = streak >= 30 ? G.gold : streak >= 7 ? G.orange : G.amber

    const days = Array.from({ length: 7 }, (_, i) => {
        const d = new Date()
        d.setDate(d.getDate() - (6 - i))
        return { label: d.toLocaleDateString('en', { weekday: 'short' }).slice(0, 1), active: i >= (7 - streak) }
    })

    return (
        <div style={{
            borderRadius: 16,
            background: 'linear-gradient(135deg, rgba(249,115,22,0.12), rgba(245,158,11,0.07))',
            border: `1.5px solid ${glowColor}44`,
            padding: '1.25rem 1.5rem',
            position: 'relative', overflow: 'hidden',
        }}>
            <div style={{ position: 'absolute', right: -20, top: -20, width: 120, height: 120, borderRadius: '50%', background: `radial-gradient(circle, ${glowColor}22, transparent 70%)`, pointerEvents: 'none' }} />

            <div style={{ display: 'flex', alignItems: 'center', gap: '1rem', flexWrap: 'wrap' }}>
                <div style={{ fontSize: flameSize, animation: streak > 0 ? 'flamePulse 1.5s ease-in-out infinite' : 'none', filter: streak > 0 ? `drop-shadow(0 0 8px ${glowColor})` : 'grayscale(1)' }}>
                    🔥
                </div>

                <div style={{ flex: 1 }}>
                    <div style={{ display: 'flex', alignItems: 'baseline', gap: 6, marginBottom: 2 }}>
                        <span style={{ fontSize: '1.8rem', fontWeight: 900, color: glowColor, lineHeight: 1 }}>
                            {streak}
                        </span>
                        {/* FIX: was rgba(255,255,255,0.7) */}
                        <span style={{ fontSize: '0.9rem', fontWeight: 600, color: 'var(--clr-text)' }}>
                            day streak
                        </span>
                        {!isActiveToday && streak > 0 && (
                            <span style={{ fontSize: '0.65rem', padding: '2px 8px', borderRadius: 99, background: 'rgba(239,68,68,0.2)', color: '#f87171', border: '1px solid rgba(239,68,68,0.3)', fontWeight: 700 }}>
                                ⚠️ Practice today to keep it!
                            </span>
                        )}
                    </div>

                    {/* FIX: was rgba(255,255,255,0.45) */}
                    <div style={{ fontSize: '0.72rem', color: 'var(--clr-text-muted)', marginBottom: 6 }}>
                        {nextMilestone - streak} more days to reach {nextMilestone}-day milestone 🎯
                    </div>

                    {/* FIX: track was rgba(255,255,255,0.08) */}
                    <div style={{ height: 6, borderRadius: 99, background: 'var(--clr-surface-2)', overflow: 'hidden' }}>
                        <div style={{ height: '100%', width: `${progress}%`, borderRadius: 99, background: `linear-gradient(90deg, ${glowColor}, ${G.gold})`, transition: 'width 1s ease' }} />
                    </div>
                </div>

                {/* Calendar dots */}
                <div style={{ display: 'flex', gap: 6 }}>
                    {days.map((d, i) => (
                        <div key={i} style={{ textAlign: 'center' }}>
                            <div style={{
                                width: 28, height: 28, borderRadius: 8,
                                /* FIX: inactive was rgba(255,255,255,0.05) */
                                background: d.active ? `${glowColor}33` : 'var(--clr-surface)',
                                /* FIX: inactive border was rgba(255,255,255,0.08) */
                                border: `1.5px solid ${d.active ? glowColor : 'var(--clr-border)'}`,
                                display: 'flex', alignItems: 'center', justifyContent: 'center',
                                fontSize: '0.85rem',
                                boxShadow: d.active ? `0 0 8px ${glowColor}55` : 'none',
                                transition: 'all 0.3s ease',
                            }}>
                                {d.active ? '🔥' : ''}
                            </div>
                            {/* FIX: was rgba(255,255,255,0.35) */}
                            <div style={{ fontSize: '0.6rem', color: 'var(--clr-text-dim)', marginTop: 2 }}>
                                {d.label}
                            </div>
                        </div>
                    ))}
                </div>
            </div>

            <style>{`
                @keyframes flamePulse {
                    0%,100% { transform: scale(1) rotate(-3deg); }
                    50%     { transform: scale(1.15) rotate(3deg); }
                }
            `}</style>
        </div>
    )
}

// ─── Badge Collection ─────────────────────────────────────────────────────────
export function BadgeCollection({ earned = [], showLocked = true, compact = false }) {
    const [hovered, setHovered] = useState(null)

    return (
        <div>
            <div style={{
                display: 'grid',
                gridTemplateColumns: compact ? 'repeat(auto-fill, minmax(64px, 1fr))' : 'repeat(auto-fill, minmax(100px, 1fr))',
                gap: compact ? 8 : 12,
            }}>
                {BADGES.map(badge => {
                    const isEarned = earned.includes(badge.id)
                    if (!showLocked && !isEarned) return null
                    return (
                        <BadgeTile
                            key={badge.id}
                            badge={badge}
                            isEarned={isEarned}
                            compact={compact}
                            isHovered={hovered === badge.id}
                            onHover={setHovered}
                        />
                    )
                })}
            </div>

            {/* FIX: was rgba(255,255,255,0.35) */}
            {earned.length > 0 && (
                <p style={{ textAlign: 'center', marginTop: 12, fontSize: '0.75rem', color: 'var(--clr-text-dim)' }}>
                    {earned.length} / {BADGES.length} badges earned
                </p>
            )}
        </div>
    )
}

function BadgeTile({ badge, isEarned, compact, isHovered, onHover }) {
    return (
        <div
            onMouseEnter={() => onHover(badge.id)}
            onMouseLeave={() => onHover(null)}
            style={{
                borderRadius: 12,
                padding: compact ? '0.6rem' : '0.9rem 0.6rem',
                textAlign: 'center',
                cursor: isEarned ? 'pointer' : 'default',
                /* FIX: locked was rgba(255,255,255,0.03) */
                background: isEarned
                    ? `radial-gradient(circle at 40% 30%, ${badge.color}22, ${badge.color}0a)`
                    : 'var(--clr-surface)',
                /* FIX: locked border was rgba(255,255,255,0.06) */
                border: `1.5px solid ${isEarned ? badge.color + '55' : 'var(--clr-border)'}`,
                transition: 'all 0.25s ease',
                transform: isHovered && isEarned ? 'scale(1.08) translateY(-3px)' : 'scale(1)',
                boxShadow: isHovered && isEarned ? `0 8px 24px ${badge.color}44` : 'none',
                position: 'relative',
                filter: isEarned ? 'none' : 'grayscale(1) opacity(0.35)',
            }}
        >
            {isEarned && (
                <div style={{ position: 'absolute', top: 6, right: 6, width: 7, height: 7, borderRadius: '50%', background: badge.color, boxShadow: `0 0 6px ${badge.color}` }} />
            )}

            <div style={{ fontSize: compact ? '1.6rem' : '2rem', marginBottom: compact ? 2 : 6, animation: isEarned && isHovered ? 'badgeBounce 0.5s ease' : 'none' }}>
                {isEarned ? badge.emoji : '🔒'}
            </div>

            {!compact && (
                <>
                    {/* FIX: locked label was rgba(255,255,255,0.3) */}
                    <div style={{ fontSize: '0.7rem', fontWeight: 700, color: isEarned ? badge.color : 'var(--clr-text-dim)', marginBottom: 2, lineHeight: 1.2 }}>
                        {badge.label}
                    </div>
                    {/* FIX: was rgba(255,255,255,0.3) */}
                    <div style={{ fontSize: '0.62rem', color: 'var(--clr-text-dim)', lineHeight: 1.3 }}>
                        {badge.desc}
                    </div>
                </>
            )}

            {compact && isHovered && isEarned && (
                <div style={{
                    position: 'absolute', bottom: 'calc(100% + 8px)', left: '50%',
                    transform: 'translateX(-50%)',
                    background: 'rgba(15,10,35,0.95)',   // intentional: tooltip always dark
                    border: `1px solid ${badge.color}55`,
                    borderRadius: 8, padding: '6px 10px',
                    whiteSpace: 'nowrap', zIndex: 100,
                    fontSize: '0.72rem', color: '#fff',  // intentional: white on dark tooltip
                    boxShadow: `0 4px 20px ${badge.color}33`,
                    pointerEvents: 'none',
                }}>
                    <strong style={{ color: badge.color }}>{badge.label}</strong>
                    <br />
                    <span style={{ color: 'rgba(255,255,255,0.6)' }}>{badge.desc}</span>
                </div>
            )}
        </div>
    )
}

// ─── Confetti Blast ───────────────────────────────────────────────────────────
export function ConfettiBlast({ active, onDone }) {
    const canvasRef = useRef(null)

    useEffect(() => {
        if (!active) return
        const canvas = canvasRef.current
        if (!canvas) return
        const ctx    = canvas.getContext('2d')
        canvas.width  = window.innerWidth
        canvas.height = window.innerHeight

        const pieces = Array.from({ length: 160 }, () => ({
            x: Math.random() * canvas.width,
            y: -20 - Math.random() * 100,
            size: 6 + Math.random() * 8,
            color: Object.values(G)[Math.floor(Math.random() * Object.values(G).length)],
            vx: (Math.random() - 0.5) * 6,
            vy: 2 + Math.random() * 4,
            angle: Math.random() * 360,
            spin: (Math.random() - 0.5) * 8,
            shape: Math.random() > 0.5 ? 'rect' : 'circle',
        }))

        let frame, elapsed = 0
        const animate = () => {
            ctx.clearRect(0, 0, canvas.width, canvas.height)
            elapsed++
            pieces.forEach(p => {
                p.x += p.vx; p.y += p.vy; p.vy += 0.12; p.angle += p.spin
                ctx.save(); ctx.translate(p.x, p.y); ctx.rotate((p.angle * Math.PI) / 180)
                ctx.globalAlpha = Math.max(0, 1 - elapsed / 150)
                ctx.fillStyle = p.color
                if (p.shape === 'rect') { ctx.fillRect(-p.size / 2, -p.size / 4, p.size, p.size / 2) }
                else { ctx.beginPath(); ctx.arc(0, 0, p.size / 2, 0, Math.PI * 2); ctx.fill() }
                ctx.restore()
            })
            if (elapsed < 160) { frame = requestAnimationFrame(animate) }
            else { ctx.clearRect(0, 0, canvas.width, canvas.height); onDone?.() }
        }
        frame = requestAnimationFrame(animate)
        return () => cancelAnimationFrame(frame)
    }, [active])

    if (!active) return null
    return <canvas ref={canvasRef} style={{ position: 'fixed', inset: 0, pointerEvents: 'none', zIndex: 9999 }} />
}

// ─── Level-Up Modal ───────────────────────────────────────────────────────────
export function LevelUpModal({ level, onClose }) {
    const [show, setShow]         = useState(false)
    const [confetti, setConfetti] = useState(false)

    useEffect(() => {
        if (!level) return
        setShow(true); setConfetti(true)
    }, [level])

    if (!show || !level) return null

    return (
        <>
            <ConfettiBlast active={confetti} onDone={() => setConfetti(false)} />
            <div
                style={{ position: 'fixed', inset: 0, zIndex: 9000, background: 'rgba(0,0,0,0.75)', backdropFilter: 'blur(8px)', display: 'flex', alignItems: 'center', justifyContent: 'center', padding: '1rem' }}
                onClick={() => { setShow(false); onClose?.() }}
            >
                <div onClick={e => e.stopPropagation()} style={{
                    background: 'linear-gradient(145deg, #1a0a4a, #0f1a3a)', // intentional: modal always dark
                    border: '2px solid rgba(255,215,0,0.4)',
                    borderRadius: 24, padding: '3rem 2rem',
                    textAlign: 'center', maxWidth: 380, width: '100%',
                    boxShadow: `0 0 80px ${G.gold}44, inset 0 1px 0 rgba(255,255,255,0.1)`,
                    animation: 'popIn 0.5s cubic-bezier(.34,1.56,.64,1)',
                }}>
                    <div style={{ position: 'relative', display: 'inline-block', marginBottom: '1.5rem' }}>
                        <div style={{ width: 120, height: 120, borderRadius: '50%', background: `radial-gradient(circle, ${G.gold}33, transparent 70%)`, border: `3px solid ${G.gold}88`, boxShadow: `0 0 40px ${G.gold}66`, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '3rem', animation: 'spinGlow 3s linear infinite' }}>
                            ⭐
                        </div>
                        {[0,1,2,3,4,5].map(i => (
                            <div key={i} style={{ position: 'absolute', top: '50%', left: '50%', width: 16, height: 16, marginTop: -8, marginLeft: -8, fontSize: '0.9rem', transform: `rotate(${i * 60}deg) translateX(70px)`, animation: 'orbit 3s linear infinite', animationDelay: `${-i * 0.5}s` }}>
                                ✨
                            </div>
                        ))}
                    </div>

                    <div style={{ fontSize: '0.85rem', fontWeight: 700, color: G.gold, letterSpacing: '0.15em', textTransform: 'uppercase', marginBottom: '0.5rem' }}>
                        🎉 Level Up!
                    </div>
                    {/* intentional #fff — modal is always on dark background */}
                    <div style={{ fontSize: '4rem', fontWeight: 900, color: '#fff', textShadow: `0 0 30px ${G.gold}`, lineHeight: 1, marginBottom: '0.5rem' }}>
                        Level {level}
                    </div>
                    <p style={{ color: 'rgba(255,255,255,0.6)', fontSize: '0.95rem', marginBottom: '2rem' }}>
                        You're on fire! Keep practising to reach Level {level + 1} 🚀
                    </p>

                    <button
                        onClick={() => { setShow(false); onClose?.() }}
                        style={{ background: `linear-gradient(135deg, ${G.gold}, ${G.orange})`, border: 'none', borderRadius: 99, padding: '0.75rem 2.5rem', fontWeight: 800, fontSize: '1rem', color: '#1a0a0a', cursor: 'pointer', width: '100%', boxShadow: `0 4px 20px ${G.gold}66`, transition: 'transform 0.15s ease' }}
                        onMouseOver={e => e.target.style.transform = 'scale(1.03)'}
                        onMouseOut={e => e.target.style.transform = 'scale(1)'}
                    >
                        Awesome! Let's keep going 🔥
                    </button>
                </div>
            </div>
            <style>{`
                @keyframes popIn    { from{opacity:0;transform:scale(0.5) rotate(-5deg)} to{opacity:1;transform:scale(1) rotate(0)} }
                @keyframes spinGlow { from{transform:rotate(0deg)} to{transform:rotate(360deg)} }
                @keyframes orbit    { from{transform:rotate(0deg) translateX(70px)} to{transform:rotate(360deg) translateX(70px)} }
                @keyframes badgeBounce { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-6px)} }
            `}</style>
        </>
    )
}

// ─── Achievement Toast ────────────────────────────────────────────────────────
export function AchievementToast({ badge, onDismiss }) {
    const [visible, setVisible] = useState(false)
    const [exiting, setExiting] = useState(false)

    useEffect(() => {
        if (!badge) return
        setVisible(true); setExiting(false)
        const t = setTimeout(() => {
            setExiting(true)
            setTimeout(() => { setVisible(false); onDismiss?.() }, 400)
        }, 3800)
        return () => clearTimeout(t)
    }, [badge])

    if (!visible || !badge) return null

    return (
        // Toast is always dark (floats over any background)
        <div style={{
            position: 'fixed', bottom: '2rem', right: '1.5rem', zIndex: 8000,
            display: 'flex', alignItems: 'center', gap: '1rem',
            background: 'linear-gradient(135deg, rgba(15,5,40,0.97), rgba(20,10,50,0.97))',
            border: `1.5px solid ${badge.color}77`,
            borderRadius: 16, padding: '1rem 1.25rem',
            boxShadow: `0 8px 40px rgba(0,0,0,0.6), 0 0 30px ${badge.color}33`,
            animation: exiting ? 'toastOut 0.4s ease forwards' : 'toastIn 0.5s cubic-bezier(.34,1.56,.64,1)',
            maxWidth: 320,
        }}>
            <div style={{ width: 52, height: 52, borderRadius: 14, flexShrink: 0, background: `radial-gradient(circle, ${badge.color}33, transparent)`, border: `2px solid ${badge.color}66`, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '1.8rem', boxShadow: `0 0 20px ${badge.color}55`, animation: 'badgePop 0.6s cubic-bezier(.34,1.56,.64,1) 0.2s both' }}>
                {badge.emoji}
            </div>

            <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: '0.7rem', fontWeight: 700, color: badge.color, textTransform: 'uppercase', letterSpacing: '0.1em', marginBottom: 2 }}>
                    🏅 Badge Unlocked!
                </div>
                {/* intentional #fff — toast is always on dark bg */}
                <div style={{ fontWeight: 800, fontSize: '0.95rem', color: '#fff', marginBottom: 2 }}>
                    {badge.label}
                </div>
                <div style={{ fontSize: '0.78rem', color: 'rgba(255,255,255,0.5)' }}>
                    {badge.desc}
                </div>
            </div>

            <button
                onClick={() => { setExiting(true); setTimeout(() => { setVisible(false); onDismiss?.() }, 400) }}
                style={{ background: 'none', border: 'none', color: 'rgba(255,255,255,0.3)', cursor: 'pointer', fontSize: '1rem', flexShrink: 0, padding: 4 }}
            >✕</button>

            <style>{`
                @keyframes toastIn  { from{opacity:0;transform:translateX(120px) scale(0.8)} to{opacity:1;transform:translateX(0) scale(1)} }
                @keyframes toastOut { from{opacity:1;transform:translateX(0)} to{opacity:0;transform:translateX(120px)} }
                @keyframes badgePop { from{transform:scale(0) rotate(-20deg)} to{transform:scale(1) rotate(0)} }
            `}</style>
        </div>
    )
}

// ─── Score Hero ───────────────────────────────────────────────────────────────
export function ScoreHero({ score = 0, correct = 0, total = 0, timeTaken = null, onCelebrate }) {
    const [displayScore, setDisplayScore] = useState(0)
    const [ringProgress, setRingProgress] = useState(0)
    const [showConfetti, setShowConfetti] = useState(false)
    const [particles, setParticles]       = useState([])

    const grade = score >= 90 ? { label: 'Outstanding!', color: G.gold,   emoji: '🏆', msg: 'Incredible work!' }
                : score >= 80 ? { label: 'Excellent!',   color: G.teal,   emoji: '🌟', msg: 'Really impressive!' }
                : score >= 70 ? { label: 'Great Job!',   color: G.sky,    emoji: '🎯', msg: 'Keep it up!' }
                : score >= 60 ? { label: 'Good Work!',   color: G.violet, emoji: '💪', msg: 'Nearly there!' }
                : score >= 40 ? { label: 'Keep Going!',  color: G.amber,  emoji: '📈', msg: 'You can do it!' }
                :               { label: 'Keep Trying',  color: G.rose,   emoji: '📚', msg: 'Practice makes perfect!' }

    useEffect(() => {
        let start = 0
        const step = (ts) => {
            if (!start) start = ts
            const p = Math.min((ts - start) / 1200, 1)
            const ease = 1 - Math.pow(1 - p, 3)
            setDisplayScore(Math.round(ease * score))
            setRingProgress(ease * score)
            if (p < 1) requestAnimationFrame(step)
            else if (score >= 70) { setShowConfetti(true); onCelebrate?.() }
        }
        const rAF = requestAnimationFrame(step)
        return () => cancelAnimationFrame(rAF)
    }, [score])

    useEffect(() => {
        if (score < 70) return
        setParticles(Array.from({ length: 12 }, (_, i) => ({
            id: i, emoji: ['⭐','✨','🌟','💫'][i % 4],
            x: 20 + Math.random() * 60, delay: Math.random() * 1.5, dur: 2 + Math.random() * 2,
        })))
    }, [score])

    const radius = 72, circ = 2 * Math.PI * radius, offset = circ - (ringProgress / 100) * circ

    return (
        <div style={{ textAlign: 'center', position: 'relative' }}>
            <ConfettiBlast active={showConfetti} onDone={() => setShowConfetti(false)} />

            {particles.map(p => (
                <div key={p.id} style={{ position: 'absolute', left: `${p.x}%`, top: 0, fontSize: '1.2rem', pointerEvents: 'none', animation: `floatUp ${p.dur}s ease-out ${p.delay}s both` }}>
                    {p.emoji}
                </div>
            ))}

            <div style={{ position: 'relative', display: 'inline-flex', alignItems: 'center', justifyContent: 'center' }}>
                <svg width="190" height="190" style={{ transform: 'rotate(-90deg)' }}>
                    {/* FIX: track stroke was rgba(255,255,255,0.07) — invisible on light */}
                    <circle cx="95" cy="95" r={radius} fill="none" stroke="rgba(0,0,0,0.1)" strokeWidth={16} />
                    <circle cx="95" cy="95" r={radius} fill="none" stroke={grade.color} strokeWidth={16}
                        strokeDasharray={circ} strokeDashoffset={offset} strokeLinecap="round"
                        style={{ filter: `drop-shadow(0 0 8px ${grade.color})`, transition: 'stroke-dashoffset 0.05s linear' }}
                    />
                </svg>
                <div style={{ position: 'absolute', textAlign: 'center' }}>
                    <div style={{ fontSize: '2.4rem', fontWeight: 900, color: grade.color, textShadow: `0 0 20px ${grade.color}88`, lineHeight: 1 }}>
                        {displayScore}%
                    </div>
                    {/* FIX: was rgba(255,255,255,0.4) */}
                    <div style={{ fontSize: '0.75rem', color: 'var(--clr-text-muted)', marginTop: 2 }}>
                        Score
                    </div>
                </div>
            </div>

            <h2 style={{ fontSize: '1.8rem', fontWeight: 900, marginTop: '1rem', marginBottom: '0.25rem', color: grade.color, textShadow: `0 0 20px ${grade.color}55` }}>
                {grade.emoji} {grade.label}
            </h2>
            {/* FIX: was rgba(255,255,255,0.5) */}
            <p style={{ color: 'var(--clr-text-muted)', fontSize: '0.95rem', marginBottom: '1.25rem' }}>
                {grade.msg} · {correct}/{total} correct
                {timeTaken && ` · ${timeTaken}`}
            </p>

            <div style={{ display: 'inline-flex', alignItems: 'center', gap: 8, background: `${grade.color}22`, border: `1.5px solid ${grade.color}55`, borderRadius: 99, padding: '6px 16px', marginBottom: '1.25rem' }}>
                <span style={{ fontSize: '1rem' }}>⚡</span>
                <span style={{ fontWeight: 700, color: grade.color, fontSize: '0.9rem' }}>
                    +{correct * 10 + (score >= 80 ? 50 : 0)} XP earned
                </span>
            </div>

            <style>{`@keyframes floatUp { 0%{opacity:0;transform:translateY(0)} 20%{opacity:1} 100%{opacity:0;transform:translateY(-80px) rotate(20deg)} }`}</style>
        </div>
    )
}

// ─── Daily Challenge Banner ───────────────────────────────────────────────────
export function DailyChallenge({ challenge, onStart, completed = false }) {
    const [timeLeft, setTimeLeft] = useState('')

    useEffect(() => {
        const update = () => {
            const now = new Date(), midnight = new Date()
            midnight.setHours(24, 0, 0, 0)
            const diff = midnight - now
            setTimeLeft(`${Math.floor(diff / 3600000)}h ${Math.floor((diff % 3600000) / 60000)}m left`)
        }
        update()
        const t = setInterval(update, 60000)
        return () => clearInterval(t)
    }, [])

    const defaultChallenge = { title: "Today's Challenge", desc: 'Complete 10 Verbal Reasoning questions with 80%+ score', reward: '🏅 +150 XP + Bonus Badge', icon: '⚡', color: G.amber }
    const c = challenge || defaultChallenge

    return (
        <div style={{
            borderRadius: 16,
            background: completed ? 'linear-gradient(135deg, rgba(20,184,166,0.12), rgba(20,184,166,0.05))' : `linear-gradient(135deg, ${c.color}18, ${c.color}08)`,
            border: `1.5px solid ${completed ? G.teal : c.color}44`,
            padding: '1.25rem 1.5rem',
            display: 'flex', alignItems: 'center', gap: '1.25rem', flexWrap: 'wrap',
            position: 'relative', overflow: 'hidden',
        }}>
            <div style={{ position: 'absolute', right: -30, top: -30, width: 140, height: 140, borderRadius: '50%', background: `radial-gradient(circle, ${completed ? G.teal : c.color}18, transparent 70%)`, pointerEvents: 'none' }} />

            <div style={{ width: 56, height: 56, borderRadius: 16, flexShrink: 0, background: `${completed ? G.teal : c.color}22`, border: `2px solid ${completed ? G.teal : c.color}55`, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '1.8rem', boxShadow: `0 0 20px ${completed ? G.teal : c.color}33` }}>
                {completed ? '✅' : c.icon}
            </div>

            <div style={{ flex: 1, minWidth: 160 }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 3 }}>
                    <span style={{ fontSize: '0.65rem', fontWeight: 700, textTransform: 'uppercase', letterSpacing: '0.1em', color: completed ? G.teal : c.color }}>
                        Daily Challenge
                    </span>
                    {/* FIX: was rgba(255,255,255,0.06) bg and rgba(255,255,255,0.4) text */}
                    <span style={{ fontSize: '0.62rem', padding: '1px 7px', borderRadius: 99, background: 'var(--clr-surface)', color: 'var(--clr-text-muted)', border: '1px solid var(--clr-border)' }}>
                        {timeLeft}
                    </span>
                </div>
                {/* FIX: was color: '#fff' */}
                <div style={{ fontWeight: 700, fontSize: '0.95rem', color: 'var(--clr-text)', marginBottom: 3 }}>
                    {c.title}
                </div>
                {/* FIX: was rgba(255,255,255,0.5) */}
                <div style={{ fontSize: '0.8rem', color: 'var(--clr-text-muted)', marginBottom: 4 }}>
                    {c.desc}
                </div>
                <div style={{ fontSize: '0.78rem', fontWeight: 600, color: completed ? G.teal : c.color }}>
                    🎁 {c.reward}
                </div>
            </div>

            {!completed ? (
                <button onClick={onStart} style={{ background: `linear-gradient(135deg, ${c.color}, ${c.color}cc)`, border: 'none', borderRadius: 12, padding: '0.65rem 1.25rem', fontWeight: 700, color: '#1a0a0a', cursor: 'pointer', fontSize: '0.85rem', flexShrink: 0, boxShadow: `0 4px 16px ${c.color}55`, transition: 'transform 0.15s ease' }}
                    onMouseOver={e => e.currentTarget.style.transform = 'scale(1.05)'}
                    onMouseOut={e => e.currentTarget.style.transform = 'scale(1)'}
                >
                    Start ⚡
                </button>
            ) : (
                <div style={{ padding: '0.65rem 1.25rem', borderRadius: 12, background: 'rgba(20,184,166,0.15)', border: `1.5px solid ${G.teal}55`, fontWeight: 700, color: G.teal, fontSize: '0.85rem' }}>
                    ✓ Done!
                </div>
            )}
        </div>
    )
}

// ─── Leaderboard Mini ─────────────────────────────────────────────────────────
export function LeaderboardMini({ entries = [], currentStudentId }) {
    const medals = ['🥇', '🥈', '🥉']
    const top    = entries.slice(0, 5)

    return (
        <div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                {top.map((entry, i) => {
                    const isMe = entry.student_id === currentStudentId
                    return (
                        <div key={entry.student_id} style={{
                            display: 'flex', alignItems: 'center', gap: '0.75rem',
                            padding: '0.75rem 1rem', borderRadius: 12,
                            /* FIX: non-me was rgba(255,255,255,0.03) */
                            background: isMe ? 'rgba(124,58,237,0.12)' : 'var(--clr-surface)',
                            /* FIX: non-me border was rgba(255,255,255,0.06) */
                            border: `1.5px solid ${isMe ? G.violet + '55' : 'var(--clr-border)'}`,
                            transition: 'all 0.2s ease',
                        }}>
                            <span style={{ fontSize: '1.2rem', width: 28, textAlign: 'center', flexShrink: 0 }}>
                                {medals[i] || `${i + 1}`}
                            </span>
                            <div style={{ flex: 1 }}>
                                {/* FIX: non-me was color: '#fff' */}
                                <div style={{ fontWeight: isMe ? 700 : 500, fontSize: '0.9rem', color: isMe ? G.violet : 'var(--clr-text)' }}>
                                    {entry.name} {isMe && '(You)'}
                                </div>
                                {/* FIX: was rgba(255,255,255,0.4) */}
                                <div style={{ fontSize: '0.72rem', color: 'var(--clr-text-muted)' }}>
                                    Level {entry.level} · {entry.sessions} sessions
                                </div>
                            </div>
                            {/* FIX: last place was rgba(255,255,255,0.5) */}
                            <div style={{ fontWeight: 800, fontSize: '1rem', color: i === 0 ? G.gold : i === 1 ? '#c0c0c0' : i === 2 ? '#cd7f32' : 'var(--clr-text-dim)' }}>
                                {entry.avg_score}%
                            </div>
                        </div>
                    )
                })}
            </div>

            {/* FIX: was rgba(255,255,255,0.3) */}
            {entries.length === 0 && (
                <p style={{ textAlign: 'center', color: 'var(--clr-text-dim)', fontSize: '0.85rem', padding: '1.5rem' }}>
                    Be the first to appear here! 🌟
                </p>
            )}
        </div>
    )
}

// ─── Star Rating ──────────────────────────────────────────────────────────────
export function StarRating({ score }) {
    const stars = score >= 90 ? 3 : score >= 70 ? 2 : score >= 50 ? 1 : 0
    return (
        <div style={{ display: 'flex', gap: 8, justifyContent: 'center' }}>
            {[0, 1, 2].map(i => (
                <div key={i} style={{
                    fontSize: '2.5rem',
                    filter: i < stars ? `drop-shadow(0 0 8px ${G.gold})` : 'grayscale(1) opacity(0.25)',
                    animation: i < stars ? `starPop 0.4s cubic-bezier(.34,1.56,.64,1) ${i * 0.2}s both` : 'none',
                }}>⭐</div>
            ))}
            <style>{`@keyframes starPop { from{transform:scale(0) rotate(-30deg)} to{transform:scale(1) rotate(0)} }`}</style>
        </div>
    )
}

// ─── Combo Multiplier ─────────────────────────────────────────────────────────
export function ComboMultiplier({ combo = 0 }) {
    if (combo < 2) return null
    const color = combo >= 5 ? G.gold : combo >= 3 ? G.orange : G.amber
    return (
        <div style={{ display: 'inline-flex', alignItems: 'center', gap: 6, padding: '4px 14px', borderRadius: 99, background: `${color}22`, border: `1.5px solid ${color}66`, animation: 'comboPop 0.4s cubic-bezier(.34,1.56,.64,1)', boxShadow: `0 0 16px ${color}55` }}>
            <span style={{ fontSize: '1rem', animation: 'flamePulse 0.8s infinite' }}>🔥</span>
            <span style={{ fontWeight: 900, color, fontSize: '0.9rem' }}>{combo}x Combo!</span>
            <style>{`@keyframes comboPop { from{transform:scale(0.5)} to{transform:scale(1)} }`}</style>
        </div>
    )
}

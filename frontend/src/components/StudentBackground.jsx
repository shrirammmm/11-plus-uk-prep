// src/components/StudentBackground.jsx
// Works in both light AND dark mode — no fixed colour tint

export default function StudentBackground() {
    const particles = [
        { symbol: '+',  color: '#14b8a6', size: 36, x: 5,  y: 8,  dur: 16, delay: 0,   f: 1 },
        { symbol: '×',  color: '#14b8a6', size: 30, x: 15, y: 75, dur: 19, delay: -5,  f: 2 },
        { symbol: '÷',  color: '#0891b2', size: 28, x: 88, y: 20, dur: 14, delay: -9,  f: 3 },
        { symbol: '=',  color: '#0d9488', size: 24, x: 72, y: 65, dur: 21, delay: -3,  f: 4 },
        { symbol: '%',  color: '#14b8a6', size: 26, x: 45, y: 88, dur: 17, delay: -12, f: 1 },
        { symbol: '∑',  color: '#0891b2', size: 32, x: 92, y: 50, dur: 20, delay: -7,  f: 2 },
        { symbol: '²',  color: '#0d9488', size: 22, x: 30, y: 12, dur: 15, delay: -2,  f: 3 },
        { symbol: '√',  color: '#14b8a6', size: 28, x: 60, y: 40, dur: 23, delay: -15, f: 4 },
        { symbol: 'A',  color: '#7c3aed', size: 34, x: 20, y: 35, dur: 18, delay: -8,  f: 1 },
        { symbol: 'B',  color: '#8b5cf6', size: 26, x: 78, y: 85, dur: 22, delay: -4,  f: 2 },
        { symbol: 'Z',  color: '#6d28d9', size: 22, x: 50, y: 15, dur: 16, delay: -11, f: 3 },
        { symbol: '?',  color: '#a855f7', size: 30, x: 10, y: 55, dur: 19, delay: -6,  f: 4 },
        { symbol: '◆',  color: '#f59e0b', size: 20, x: 65, y: 10, dur: 14, delay: -13, f: 1 },
        { symbol: '▲',  color: '#d97706', size: 18, x: 38, y: 60, dur: 20, delay: -1,  f: 2 },
        { symbol: '●',  color: '#fbbf24', size: 16, x: 82, y: 38, dur: 17, delay: -9,  f: 3 },
        { symbol: '★',  color: '#FFD700', size: 26, x: 55, y: 72, dur: 18, delay: -3,  f: 1 },
        { symbol: '🏆', color: '#FFD700', size: 28, x: 8,  y: 28, dur: 21, delay: -14, f: 2 },
        { symbol: '🔥', color: '#f97316', size: 26, x: 95, y: 70, dur: 15, delay: -7,  f: 3 },
        { symbol: '⭐', color: '#FFD700', size: 24, x: 42, y: 45, dur: 19, delay: -10, f: 4 },
        { symbol: '💡', color: '#fbbf24', size: 24, x: 70, y: 25, dur: 22, delay: -5,  f: 1 },
        { symbol: '🎯', color: '#ef4444', size: 26, x: 18, y: 68, dur: 16, delay: -18, f: 2 },
        { symbol: '📖', color: '#8b5cf6', size: 24, x: 85, y: 5,  dur: 20, delay: -2,  f: 3 },
        { symbol: '🔢', color: '#14b8a6', size: 24, x: 33, y: 82, dur: 18, delay: -8,  f: 4 },
        { symbol: '🧩', color: '#f59e0b', size: 24, x: 3,  y: 45, dur: 21, delay: -6,  f: 1 },
    ]

    return (
        <>
            <div style={{ position: 'fixed', inset: 0, zIndex: 0, pointerEvents: 'none', overflow: 'hidden' }}>
                {/* Orbs — use opacity only, no fixed colours, theme handles the rest */}
                <div style={{ position:'absolute', top:'-6%', right:'-3%', width:560, height:560, borderRadius:'50%', background:'radial-gradient(circle, rgba(124,58,237,0.18) 0%, transparent 65%)', animation:'bgOrb1 20s ease-in-out infinite' }} />
                <div style={{ position:'absolute', bottom:'-6%', left:'-3%', width:660, height:660, borderRadius:'50%', background:'radial-gradient(circle, rgba(20,184,166,0.15) 0%, transparent 65%)', animation:'bgOrb2 25s ease-in-out infinite' }} />
                <div style={{ position:'absolute', top:'30%', left:'30%', width:460, height:460, borderRadius:'50%', background:'radial-gradient(circle, rgba(245,158,11,0.08) 0%, transparent 65%)', animation:'bgOrb3 18s ease-in-out infinite' }} />
                <div style={{ position:'absolute', top:'5%', left:'15%', width:320, height:320, borderRadius:'50%', background:'radial-gradient(circle, rgba(6,182,212,0.10) 0%, transparent 65%)', animation:'bgOrb1 22s ease-in-out infinite reverse' }} />

                {/* Floating symbols */}
                {particles.map((p, i) => (
                    <div key={i} style={{
                        position: 'absolute', left:`${p.x}%`, top:`${p.y}%`,
                        fontSize: p.size, color: p.color,
                        opacity: 0.20 + (i % 5) * 0.04,
                        fontWeight: 900, fontFamily: 'monospace',
                        userSelect: 'none', lineHeight: 1,
                        animation: `bgFloat${p.f} ${p.dur}s ${p.delay}s ease-in-out infinite`,
                        textShadow: `0 0 18px ${p.color}88`,
                    }}>
                        {p.symbol}
                    </div>
                ))}

                {/* Dot grid */}
                <svg style={{ position:'absolute', inset:0, width:'100%', height:'100%', opacity:0.07 }} xmlns="http://www.w3.org/2000/svg">
                    <defs>
                        <pattern id="bgDots" width="44" height="44" patternUnits="userSpaceOnUse">
                            <circle cx="2" cy="2" r="1.8" fill="#7c3aed" />
                        </pattern>
                    </defs>
                    <rect width="100%" height="100%" fill="url(#bgDots)" />
                </svg>

                {/* Beams */}
                <div style={{ position:'absolute', top:'22%', left:0, right:0, height:2, background:'linear-gradient(90deg, transparent, rgba(124,58,237,0.25), rgba(20,184,166,0.20), transparent)', animation:'bgBeam 12s 2s ease-in-out infinite', borderRadius:2 }} />
                <div style={{ position:'absolute', top:'68%', left:0, right:0, height:2, background:'linear-gradient(90deg, transparent, rgba(245,158,11,0.18), rgba(6,182,212,0.18), transparent)', animation:'bgBeam 16s 7s ease-in-out infinite reverse', borderRadius:2 }} />
            </div>

            <style>{`
                @keyframes bgOrb1 { 0%,100%{transform:translate(0,0) scale(1)} 33%{transform:translate(-40px,50px) scale(1.06)} 66%{transform:translate(25px,-25px) scale(0.96)} }
                @keyframes bgOrb2 { 0%,100%{transform:translate(0,0) scale(1)} 40%{transform:translate(50px,-40px) scale(1.08)} 70%{transform:translate(-25px,35px) scale(0.94)} }
                @keyframes bgOrb3 { 0%,100%{transform:translate(0,0)} 50%{transform:translate(-50px,-50px)} }
                @keyframes bgFloat1 { 0%,100%{transform:translateY(0) rotate(0deg)} 25%{transform:translateY(-22px) rotate(6deg)} 75%{transform:translateY(-28px) rotate(10deg)} }
                @keyframes bgFloat2 { 0%,100%{transform:translateY(0) translateX(0)} 30%{transform:translateY(-18px) translateX(12px) rotate(-5deg)} 60%{transform:translateY(-32px) translateX(-8px) rotate(8deg)} }
                @keyframes bgFloat3 { 0%,100%{transform:translateY(0) scale(1)} 20%{transform:translateY(-14px) scale(1.08) rotate(12deg)} 50%{transform:translateY(-26px) scale(0.94) rotate(-6deg)} }
                @keyframes bgFloat4 { 0%,100%{transform:translateY(0) translateX(0)} 40%{transform:translateY(-24px) translateX(-16px) rotate(-8deg)} 70%{transform:translateY(-14px) translateX(8px) rotate(4deg)} }
                @keyframes bgBeam { 0%{opacity:0;transform:translateX(-100%)} 20%{opacity:1} 80%{opacity:1} 100%{opacity:0;transform:translateX(100%)} }
            `}</style>
        </>
    )
}

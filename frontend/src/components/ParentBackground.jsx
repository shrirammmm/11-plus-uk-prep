// src/components/ParentBackground.jsx
// Theme-aware — works in both dark and light mode

export default function ParentBackground() {
    return (
        <>
            <div style={{ position: 'fixed', inset: 0, zIndex: 0, pointerEvents: 'none', overflow: 'hidden' }}>

                {/* Orbs — transparent only, theme CSS handles the base colour */}
                <div style={{ position:'absolute', top:'-5%', right:'-3%', width:600, height:600, borderRadius:'50%', background:'radial-gradient(circle, rgba(124,58,237,0.18) 0%, transparent 65%)', animation:'pOrb1 22s ease-in-out infinite' }} />
                <div style={{ position:'absolute', bottom:'-5%', left:'-3%', width:700, height:700, borderRadius:'50%', background:'radial-gradient(circle, rgba(14,165,233,0.14) 0%, transparent 65%)', animation:'pOrb2 28s ease-in-out infinite' }} />
                <div style={{ position:'absolute', top:'40%', right:'15%', width:380, height:380, borderRadius:'50%', background:'radial-gradient(circle, rgba(20,184,166,0.12) 0%, transparent 65%)', animation:'pOrb3 18s ease-in-out infinite' }} />
                <div style={{ position:'absolute', top:'10%', left:'20%', width:300, height:300, borderRadius:'50%', background:'radial-gradient(circle, rgba(124,58,237,0.10) 0%, transparent 65%)', animation:'pOrb1 15s ease-in-out infinite reverse' }} />

                {/* Grid lines */}
                <svg style={{ position:'absolute', inset:0, width:'100%', height:'100%', opacity:0.10 }} xmlns="http://www.w3.org/2000/svg">
                    <defs>
                        <pattern id="pgrid" width="70" height="70" patternUnits="userSpaceOnUse">
                            <path d="M 70 0 L 0 0 0 70" fill="none" stroke="#7c3aed" strokeWidth="0.8"/>
                        </pattern>
                    </defs>
                    <rect width="100%" height="100%" fill="url(#pgrid)" />
                </svg>

                {/* Corner fan lines — top right */}
                <svg style={{ position:'absolute', top:0, right:0, width:500, height:500, opacity:0.14 }} xmlns="http://www.w3.org/2000/svg">
                    {[0,1,2,3,4,5,6,7,8,9,10].map(i => (
                        <line key={i} x1={500 - i*48} y1={0} x2={500} y2={i*48} stroke="#7c3aed" strokeWidth="1.2" />
                    ))}
                </svg>

                {/* Corner fan lines — bottom left */}
                <svg style={{ position:'absolute', bottom:0, left:0, width:450, height:450, opacity:0.12 }} xmlns="http://www.w3.org/2000/svg">
                    {[0,1,2,3,4,5,6,7,8,9].map(i => (
                        <line key={i} x1={0} y1={450 - i*50} x2={i*50} y2={450} stroke="#0ea5e9" strokeWidth="1.2" />
                    ))}
                </svg>

                {/* Large hexagon — top left */}
                <svg style={{ position:'absolute', top:'5%', left:'-3%', opacity:0.15, animation:'pShape1 22s ease-in-out infinite' }} width="220" height="254" viewBox="0 0 220 254">
                    <polygon points="110,4 214,60 214,194 110,250 6,194 6,60" fill="none" stroke="#7c3aed" strokeWidth="2"/>
                    <polygon points="110,30 190,75 190,179 110,224 30,179 30,75" fill="none" stroke="#7c3aed" strokeWidth="1" opacity="0.5"/>
                </svg>

                {/* Large circle — bottom right */}
                <svg style={{ position:'absolute', bottom:'-5%', right:'-3%', opacity:0.13, animation:'pShape2 26s ease-in-out infinite' }} width="300" height="300" viewBox="0 0 300 300">
                    <circle cx="150" cy="150" r="145" fill="none" stroke="#0ea5e9" strokeWidth="2" strokeDasharray="10 6"/>
                    <circle cx="150" cy="150" r="110" fill="none" stroke="#0ea5e9" strokeWidth="1" strokeDasharray="6 4" opacity="0.5"/>
                </svg>

                {/* Triangle — top right */}
                <svg style={{ position:'absolute', top:'15%', right:'8%', opacity:0.12, animation:'pShape3 19s ease-in-out infinite' }} width="160" height="140" viewBox="0 0 160 140">
                    <polygon points="80,4 156,136 4,136" fill="none" stroke="#14b8a6" strokeWidth="2"/>
                    <polygon points="80,28 132,112 28,112" fill="none" stroke="#14b8a6" strokeWidth="1" opacity="0.5"/>
                </svg>

                {/* Small hexagon — mid left */}
                <svg style={{ position:'absolute', top:'45%', left:'4%', opacity:0.13, animation:'pShape2 20s ease-in-out infinite reverse' }} width="110" height="128" viewBox="0 0 110 128">
                    <polygon points="55,4 107,32 107,96 55,124 3,96 3,32" fill="none" stroke="#a855f7" strokeWidth="2"/>
                </svg>

                {/* Diamond — bottom center */}
                <svg style={{ position:'absolute', bottom:'10%', left:'40%', opacity:0.12, animation:'pShape1 24s ease-in-out infinite reverse' }} width="100" height="100" viewBox="0 0 100 100">
                    <polygon points="50,4 96,50 50,96 4,50" fill="none" stroke="#0ea5e9" strokeWidth="2"/>
                </svg>

                {/* Plus shapes */}
                <svg style={{ position:'absolute', top:'30%', left:'15%', opacity:0.12, animation:'pShape3 16s ease-in-out infinite' }} width="50" height="50" viewBox="0 0 50 50">
                    <line x1="25" y1="2" x2="25" y2="48" stroke="#7c3aed" strokeWidth="2"/>
                    <line x1="2" y1="25" x2="48" y2="25" stroke="#7c3aed" strokeWidth="2"/>
                </svg>
                <svg style={{ position:'absolute', bottom:'25%', right:'10%', opacity:0.11, animation:'pShape2 18s ease-in-out infinite' }} width="40" height="40" viewBox="0 0 40 40">
                    <line x1="20" y1="2" x2="20" y2="38" stroke="#14b8a6" strokeWidth="2"/>
                    <line x1="2" y1="20" x2="38" y2="20" stroke="#14b8a6" strokeWidth="2"/>
                </svg>

                {/* Glowing dots */}
                {[
                    { x:'8%',  y:'18%', c:'#7c3aed', s:10 },
                    { x:'72%', y:'12%', c:'#0ea5e9', s:8  },
                    { x:'92%', y:'38%', c:'#14b8a6', s:10 },
                    { x:'4%',  y:'58%', c:'#a855f7', s:8  },
                    { x:'48%', y:'4%',  c:'#0ea5e9', s:7  },
                    { x:'58%', y:'92%', c:'#14b8a6', s:9  },
                    { x:'32%', y:'78%', c:'#7c3aed', s:8  },
                    { x:'82%', y:'72%', c:'#0ea5e9', s:10 },
                    { x:'20%', y:'92%', c:'#a855f7', s:7  },
                    { x:'95%', y:'15%', c:'#14b8a6', s:8  },
                ].map((d, i) => (
                    <div key={i} style={{
                        position:'absolute', left:d.x, top:d.y,
                        width:d.s, height:d.s, borderRadius:'50%',
                        background:d.c, opacity:0.40,
                        animation:`pShape${(i%3)+1} ${14+i*2}s ${-i*3}s ease-in-out infinite`,
                        boxShadow:`0 0 16px ${d.c}cc`,
                    }} />
                ))}

                {/* Sweeping lines */}
                <div style={{ position:'absolute', top:'33%', left:0, right:0, height:1, background:'linear-gradient(90deg, transparent, rgba(124,58,237,0.22), rgba(14,165,233,0.18), transparent)', animation:'pBeam 14s ease-in-out infinite' }} />
                <div style={{ position:'absolute', top:'66%', left:0, right:0, height:1, background:'linear-gradient(90deg, transparent, rgba(20,184,166,0.18), rgba(124,58,237,0.15), transparent)', animation:'pBeam 18s 5s ease-in-out infinite reverse' }} />
            </div>

            <style>{`
                @keyframes pOrb1 { 0%,100%{transform:translate(0,0) scale(1)} 33%{transform:translate(-35px,45px) scale(1.06)} 66%{transform:translate(22px,-22px) scale(0.96)} }
                @keyframes pOrb2 { 0%,100%{transform:translate(0,0) scale(1)} 40%{transform:translate(45px,-35px) scale(1.08)} 70%{transform:translate(-22px,32px) scale(0.94)} }
                @keyframes pOrb3 { 0%,100%{transform:translate(0,0)} 50%{transform:translate(-40px,-40px)} }
                @keyframes pShape1 { 0%,100%{transform:translateY(0) rotate(0deg)} 50%{transform:translateY(-20px) rotate(8deg)} }
                @keyframes pShape2 { 0%,100%{transform:translateY(0) rotate(0deg)} 50%{transform:translateY(-15px) rotate(-6deg)} }
                @keyframes pShape3 { 0%,100%{transform:translateY(0) scale(1)} 50%{transform:translateY(-12px) scale(1.06) rotate(10deg)} }
                @keyframes pBeam { 0%{opacity:0;transform:translateX(-100%)} 25%{opacity:1} 75%{opacity:1} 100%{opacity:0;transform:translateX(100%)} }
            `}</style>
        </>
    )
}

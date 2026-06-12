import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import { navigateAfterAuth } from '../utils/navigateAfterAuth'
import { DashboardBackdrop } from '../components/DashboardShell'

const FLOATERS = [
    { emoji: '📖', x: 6,  y: 12, size: 2.2, delay: 0,   dur: 6.2 },
    { emoji: '🔢', x: 87, y: 8,  size: 2.0, delay: 1.2, dur: 7.1 },
    { emoji: '🧩', x: 4,  y: 68, size: 1.8, delay: 0.6, dur: 5.5 },
    { emoji: '🔷', x: 91, y: 62, size: 1.9, delay: 2.1, dur: 6.4 },
    { emoji: '⭐', x: 18, y: 83, size: 1.5, delay: 0.3, dur: 4.8 },
    { emoji: '🏆', x: 76, y: 80, size: 1.6, delay: 1.8, dur: 5.9 },
    { emoji: '💡', x: 48, y: 4,  size: 1.7, delay: 0.9, dur: 7.3 },
    { emoji: '🎯', x: 63, y: 87, size: 1.5, delay: 1.5, dur: 5.3 },
    { emoji: '🚀', x: 94, y: 35, size: 1.6, delay: 0.4, dur: 6.9 },
    { emoji: '✏️', x: 33, y: 91, size: 1.4, delay: 2.5, dur: 6.0 },
    { emoji: '🌟', x: 12, y: 45, size: 1.4, delay: 2.2, dur: 6.6 },
    { emoji: '📐', x: 70, y: 5,  size: 1.4, delay: 3.0, dur: 5.7 },
]

export default function LoginPage() {
    const { login }   = useAuth()
    const navigate    = useNavigate()
    const [form, setForm]       = useState({ email: '', password: '' })
    const [error, setError]     = useState('')
    const [loading, setLoading] = useState(false)
    const [showPw, setShowPw]   = useState(false)
    const [focused, setFocused] = useState(null)
    const [unverifiedEmail, setUnverifiedEmail] = useState(null)
    const [resendLoading, setResendLoading]     = useState(false)
    const [resendMsg, setResendMsg]             = useState('')

    const handleChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

    const handleSubmit = async (e) => {
        e.preventDefault()
        setError(''); setUnverifiedEmail(null); setLoading(true)
        try {
            const res = await api.post('/api/auth/login', form)
            login(res.data.token)
            await navigateAfterAuth(navigate, res.data.token)
        } catch (err) {
            const data = err.response?.data
            if (data?.requiresVerification) {
                setUnverifiedEmail(data.email || form.email)
            } else {
                setError(data?.message || 'Invalid email or password.')
            }
        } finally { setLoading(false) }
    }

    const handleResend = async () => {
        setResendLoading(true); setResendMsg('')
        try {
            await api.post('/api/auth/resend-verification', { email: unverifiedEmail })
            setResendMsg('✅ Verification email sent! Check your inbox.')
        } catch {
            setResendMsg('❌ Failed to resend. Please try again.')
        } finally { setResendLoading(false) }
    }

    return (
        <div className="auth-page" style={{ overflow: 'hidden', position: 'relative' }}>
            <DashboardBackdrop />
            <div className="orb orb-violet" /><div className="orb orb-teal" /><div className="orb orb-amber" />
            {FLOATERS.map((f, i) => (
                <div key={i} style={{ position: 'absolute', left: `${f.x}%`, top: `${f.y}%`, fontSize: `${f.size}rem`, animation: `loginFloat ${f.dur}s ease-in-out ${f.delay}s infinite`, opacity: 0.22, pointerEvents: 'none', userSelect: 'none', zIndex: 0 }}>{f.emoji}</div>
            ))}

            <div className="auth-card anim-slide-up" style={{ position: 'relative', zIndex: 1, boxShadow: '0 0 0 1.5px rgba(124,58,237,0.4), 0 0 0 3px rgba(6,182,212,0.12), 0 32px 80px rgba(0,0,0,0.5)' }}>

                <div className="text-center" style={{ marginBottom: '1.75rem' }}>
                    <div style={{ position: 'relative', display: 'inline-block', marginBottom: '1rem' }}>
                        <div style={{ width: 76, height: 76, borderRadius: 20, background: 'linear-gradient(135deg, #7c3aed 0%, #0ea5e9 100%)', display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: '2.2rem', boxShadow: '0 8px 28px rgba(124,58,237,0.55)', animation: 'loginBadgeFloat 3s ease-in-out infinite' }}>🎓</div>
                        {[{top:-5,right:-3,bg:'#f59e0b',s:10,d:0},{top:10,right:-13,bg:'#0ea5e9',s:7,d:0.4},{bottom:2,left:-12,bg:'#a78bfa',s:8,d:0.8}].map((dot,i)=>(
                            <div key={i} style={{ position:'absolute', top:dot.top, right:dot.right, bottom:dot.bottom, left:dot.left, width:dot.s, height:dot.s, borderRadius:'50%', background:dot.bg, boxShadow:`0 0 8px ${dot.bg}`, animation:`sparklePop 2s ease-in-out ${dot.d}s infinite` }} />
                        ))}
                    </div>
                    <div style={{ fontSize: '0.7rem', fontWeight: 800, letterSpacing: '0.18em', textTransform: 'uppercase', marginBottom: '0.4rem' }}>
                        <span className="gradient-text">11+ Prep Academy</span>
                    </div>
                    <h1 className="display-md" style={{ marginBottom: '0.3rem' }}>Welcome Back! 👋</h1>
                    <p className="text-muted text-sm">Sign in to your parent account</p>
                </div>

                <div style={{ display: 'flex', gap: 6, justifyContent: 'center', flexWrap: 'wrap', marginBottom: '1.75rem' }}>
                    {[{label:'📖 English',color:'#a78bfa'},{label:'🔢 Maths',color:'#5eead4'},{label:'🧩 Verbal',color:'#fcd34d'},{label:'🔷 Non-Verbal',color:'#7dd3fc'}].map(s=>(
                        <span key={s.label} style={{ fontSize:'0.68rem', fontWeight:700, padding:'3px 10px', borderRadius:'var(--r-full)', background:`${s.color}1a`, border:`1px solid ${s.color}44`, color:s.color, letterSpacing:'0.02em' }}>{s.label}</span>
                    ))}
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1rem', animation: 'loginShake 0.4s ease' }}>⚠️ {error}</div>}

                {unverifiedEmail && (
                    <div style={{ background: 'rgba(245,158,11,0.1)', border: '1.5px solid rgba(245,158,11,0.35)', borderRadius: 12, padding: '1rem', marginBottom: '1rem' }}>
                        <p style={{ color: '#f59e0b', fontWeight: 700, fontSize: '0.88rem', marginBottom: 6 }}>📧 Please verify your email first</p>
                        <p style={{ color: 'var(--clr-text-muted)', fontSize: '0.82rem', marginBottom: 10 }}>
                            We sent a link to <strong style={{ color: 'var(--clr-text)' }}>{unverifiedEmail}</strong>. Check your inbox and spam folder.
                        </p>
                        <button onClick={handleResend} disabled={resendLoading} style={{ background: 'rgba(245,158,11,0.2)', border: '1px solid rgba(245,158,11,0.4)', borderRadius: 8, padding: '6px 14px', color: '#f59e0b', fontWeight: 700, fontSize: '0.8rem', cursor: 'pointer', fontFamily: 'inherit' }}>
                            {resendLoading ? '⏳ Sending…' : '🔄 Resend verification email'}
                        </button>
                        {resendMsg && <p style={{ fontSize: '0.78rem', marginTop: 8, color: resendMsg.startsWith('✅') ? '#14b8a6' : '#f87171' }}>{resendMsg}</p>}
                    </div>
                )}

                <form onSubmit={handleSubmit} className="flex-col gap-md">
                    <div className="form-group">
                        <label className="form-label">Email address</label>
                        <div style={{ position: 'relative' }}>
                            <span style={{ position:'absolute', left:13, top:'50%', transform:'translateY(-50%)', fontSize:'1rem', pointerEvents:'none', opacity:0.4, zIndex:1 }}>✉️</span>
                            <input id="login-email" className="form-input" type="email" name="email" value={form.email} onChange={handleChange} onFocus={()=>setFocused('email')} onBlur={()=>setFocused(null)} placeholder="you@example.com" required autoComplete="email" style={{ paddingLeft: '2.5rem' }} />
                        </div>
                    </div>

                    <div className="form-group">
                        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
                            <label className="form-label" style={{ margin: 0 }}>Password</label>
                            <Link to="/forgot-password" style={{ fontSize: '0.78rem', color: '#a78bfa', fontWeight: 600, textDecoration: 'none' }}>
                                Forgot password?
                            </Link>
                        </div>
                        <div style={{ position: 'relative' }}>
                            <span style={{ position:'absolute', left:13, top:'50%', transform:'translateY(-50%)', fontSize:'1rem', pointerEvents:'none', opacity:0.4, zIndex:1 }}>🔒</span>
                            <input id="login-password" className="form-input" type={showPw?'text':'password'} name="password" value={form.password} onChange={handleChange} onFocus={()=>setFocused('pw')} onBlur={()=>setFocused(null)} placeholder="Your password" required autoComplete="current-password" style={{ paddingLeft:'2.5rem', paddingRight:'2.8rem' }} />
                            <button type="button" onClick={()=>setShowPw(v=>!v)} tabIndex={-1} style={{ position:'absolute', right:12, top:'50%', transform:'translateY(-50%)', background:'none', border:'none', cursor:'pointer', fontSize:'1rem', opacity:0.4, padding:4, color:'var(--clr-text)', fontFamily:'inherit' }}
                                onMouseOver={e=>e.currentTarget.style.opacity='0.75'} onMouseOut={e=>e.currentTarget.style.opacity='0.4'}>
                                {showPw?'🙈':'👁️'}
                            </button>
                        </div>
                    </div>

                    <button id="login-submit" className="btn btn-primary btn-lg" type="submit" disabled={loading} style={{ marginTop:'0.5rem', width:'100%' }}>
                        {loading ? '⏳ Signing in…' : '🔑 Sign In'}
                    </button>
                </form>

                <hr className="divider" />
                <p className="text-center text-sm text-muted">
                    Don't have an account?{' '}
                    <Link to="/register" style={{ color:'#a78bfa', fontWeight:700 }}>Sign up free →</Link>
                </p>

                <div style={{ display:'flex', justifyContent:'center', gap:'1rem', marginTop:'1.5rem', paddingTop:'1.25rem', borderTop:'1px solid var(--clr-border)', flexWrap:'wrap' }}>
                    {[{icon:'📚',text:'1,400+\nQuestions'},{icon:'🏆',text:'Badges &\nRewards'},{icon:'📊',text:'Progress\nTracking'},{icon:'🎯',text:'All 4\nSubjects'}].map(f=>(
                        <div key={f.icon} style={{ textAlign:'center', flex:1, minWidth:55 }}>
                            <div style={{ fontSize:'1.25rem', marginBottom:3 }}>{f.icon}</div>
                            <div className="text-dim" style={{ fontSize:'0.61rem', fontWeight:600, lineHeight:1.3, whiteSpace:'pre-line' }}>{f.text}</div>
                        </div>
                    ))}
                </div>
            </div>

            <style>{`
                @keyframes loginFloat      { 0%,100%{transform:translateY(0) rotate(-3deg)} 50%{transform:translateY(-16px) rotate(3deg)} }
                @keyframes loginBadgeFloat { 0%,100%{transform:translateY(0px)} 50%{transform:translateY(-7px)} }
                @keyframes sparklePop      { 0%,100%{transform:scale(1);opacity:0.6} 50%{transform:scale(1.55);opacity:1} }
                @keyframes loginShake      { 0%,100%{transform:translateX(0)} 20%,60%{transform:translateX(-6px)} 40%,80%{transform:translateX(6px)} }
            `}</style>
        </div>
    )
}

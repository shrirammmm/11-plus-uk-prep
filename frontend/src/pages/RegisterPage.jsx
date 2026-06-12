import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { DashboardBackdrop } from '../components/DashboardShell'

const FLOATERS = [
    { emoji: '📖', x: 6,  y: 12, size: 2.0, delay: 0,   dur: 6.2 },
    { emoji: '🔢', x: 87, y: 8,  size: 1.8, delay: 1.2, dur: 7.1 },
    { emoji: '🧩', x: 4,  y: 68, size: 1.6, delay: 0.6, dur: 5.5 },
    { emoji: '🔷', x: 91, y: 62, size: 1.7, delay: 2.1, dur: 6.4 },
    { emoji: '⭐', x: 18, y: 83, size: 1.4, delay: 0.3, dur: 4.8 },
    { emoji: '🚀', x: 76, y: 80, size: 1.5, delay: 1.8, dur: 5.9 },
    { emoji: '🎯', x: 63, y: 87, size: 1.4, delay: 1.5, dur: 5.3 },
    { emoji: '💡', x: 48, y: 4,  size: 1.5, delay: 0.9, dur: 7.3 },
]

export default function RegisterPage() {
    const navigate = useNavigate()

    const [form, setForm]             = useState({ email: '', password: '', confirm: '' })
    const [error, setError]           = useState('')
    const [loading, setLoading]       = useState(false)
    const [showPw, setShowPw]         = useState(false)
    const [showConfirm, setShowConfirm] = useState(false)
    const [focused, setFocused]       = useState(null)

    // After registration — show "check your email" screen
    const [pendingEmail, setPendingEmail] = useState(null)
    const [resendLoading, setResendLoading] = useState(false)
    const [resendMsg, setResendMsg]     = useState('')

    const handleChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

    const handleSubmit = async (e) => {
        e.preventDefault()
        setError('')
        if (form.password !== form.confirm) return setError('Passwords do not match.')
        if (form.password.length < 8)       return setError('Password must be at least 8 characters.')
        setLoading(true)
        try {
            await api.post('/api/auth/register', { email: form.email, password: form.password })
            setPendingEmail(form.email)
        } catch (err) {
            setError(err.response?.data?.message || 'Registration failed. Try again.')
        } finally {
            setLoading(false)
        }
    }

    const handleResend = async () => {
        setResendLoading(true)
        setResendMsg('')
        try {
            await api.post('/api/auth/resend-verification', { email: pendingEmail })
            setResendMsg('✅ Verification email resent! Check your inbox.')
        } catch {
            setResendMsg('❌ Failed to resend. Please try again.')
        } finally {
            setResendLoading(false)
        }
    }

    const inputStyle = (name) => ({
        width: '100%',
        background: focused === name ? 'rgba(255,255,255,0.08)' : 'rgba(255,255,255,0.05)',
        border: `1.5px solid ${focused === name ? '#7c3aed' : 'rgba(255,255,255,0.1)'}`,
        borderRadius: 12, color: 'var(--clr-text)',
        fontFamily: 'inherit', fontSize: '0.95rem',
        padding: '0.75rem 0.9rem 0.75rem 2.5rem',
        outline: 'none', transition: 'all 0.2s ease',
        boxShadow: focused === name ? '0 0 0 3px rgba(124,58,237,0.2)' : 'none',
    })

    // ── Pending verification screen ──────────────────────────────────────────
    if (pendingEmail) {
        return (
            <div className="auth-page" style={{ overflow: 'hidden', position: 'relative' }}>
                <DashboardBackdrop />
                <div className="orb orb-teal"   style={{ opacity: 0.2 }} />
                <div className="orb orb-violet" style={{ opacity: 0.15 }} />

                <div className="auth-card anim-slide-up" style={{
                    position: 'relative', zIndex: 1, textAlign: 'center',
                    boxShadow: '0 0 0 1.5px rgba(20,184,166,0.4), 0 32px 80px rgba(0,0,0,0.5)',
                }}>
                    {/* Animated envelope */}
                    <div style={{
                        width: 88, height: 88, borderRadius: 22, margin: '0 auto 1.5rem',
                        background: 'linear-gradient(135deg, #14b8a6, #0891b2)',
                        display: 'flex', alignItems: 'center', justifyContent: 'center',
                        fontSize: '2.8rem',
                        boxShadow: '0 8px 32px rgba(20,184,166,0.5)',
                        animation: 'logoFloat 3s ease-in-out infinite',
                    }}>
                        ✉️
                    </div>

                    <h1 style={{ fontSize: '1.6rem', fontWeight: 900, color: 'var(--clr-text)', marginBottom: '0.5rem' }}>
                        Check your email!
                    </h1>
                    <p style={{ color: 'var(--clr-text-muted)', fontSize: '0.9rem', marginBottom: '0.5rem' }}>
                        We sent a verification link to:
                    </p>
                    <div style={{
                        background: 'rgba(124,58,237,0.12)', border: '1.5px solid rgba(124,58,237,0.3)',
                        borderRadius: 10, padding: '0.6rem 1rem', marginBottom: '1.5rem',
                        fontWeight: 700, color: '#a78bfa', fontSize: '0.95rem',
                        wordBreak: 'break-all',
                    }}>
                        {pendingEmail}
                    </div>

                    <p style={{ color: 'var(--clr-text-muted)', fontSize: '0.85rem', marginBottom: '2rem', lineHeight: 1.6 }}>
                        Click the link in the email to activate your account.
                        The link expires in <strong style={{ color: 'var(--clr-text)' }}>24 hours</strong>.
                    </p>

                    {/* Steps */}
                    <div style={{ textAlign: 'left', marginBottom: '2rem' }}>
                        {[
                            { n: '1', text: 'Open your email inbox' },
                            { n: '2', text: 'Find the email from 11+ Prep Academy' },
                            { n: '3', text: 'Click "Verify My Email"' },
                            { n: '4', text: 'You\'ll be logged in automatically' },
                        ].map(step => (
                            <div key={step.n} style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 10 }}>
                                <div style={{
                                    width: 26, height: 26, borderRadius: '50%', flexShrink: 0,
                                    background: 'rgba(124,58,237,0.2)', border: '1.5px solid rgba(124,58,237,0.4)',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    fontSize: '0.72rem', fontWeight: 900, color: '#a78bfa',
                                }}>{step.n}</div>
                                <span style={{ fontSize: '0.88rem', color: 'var(--clr-text-muted)' }}>{step.text}</span>
                            </div>
                        ))}
                    </div>

                    {/* Resend */}
                    <p style={{ fontSize: '0.85rem', color: 'var(--clr-text-dim)', marginBottom: '0.75rem' }}>
                        Didn't get it? Check your spam folder, or
                    </p>
                    <button
                        onClick={handleResend}
                        disabled={resendLoading}
                        style={{
                            width: '100%', padding: '0.75rem', borderRadius: 12,
                            border: '1.5px solid rgba(124,58,237,0.4)',
                            background: 'rgba(124,58,237,0.1)', color: '#a78bfa',
                            fontWeight: 700, fontSize: '0.9rem', cursor: 'pointer',
                            transition: 'all 0.2s ease', marginBottom: '0.75rem',
                            fontFamily: 'inherit',
                        }}
                    >
                        {resendLoading ? '⏳ Sending…' : '🔄 Resend verification email'}
                    </button>

                    {resendMsg && (
                        <p style={{
                            fontSize: '0.83rem', padding: '0.6rem 0.9rem', borderRadius: 8,
                            background: resendMsg.startsWith('✅') ? 'rgba(20,184,166,0.1)' : 'rgba(239,68,68,0.1)',
                            color: resendMsg.startsWith('✅') ? '#14b8a6' : '#f87171',
                            border: `1px solid ${resendMsg.startsWith('✅') ? 'rgba(20,184,166,0.3)' : 'rgba(239,68,68,0.3)'}`,
                            marginBottom: '0.75rem',
                        }}>
                            {resendMsg}
                        </p>
                    )}

                    <p style={{ fontSize: '0.82rem', color: 'var(--clr-text-dim)' }}>
                        Wrong email?{' '}
                        <button onClick={() => setPendingEmail(null)} style={{ background: 'none', border: 'none', color: '#a78bfa', cursor: 'pointer', fontWeight: 600, fontSize: '0.82rem', padding: 0 }}>
                            Go back
                        </button>
                    </p>
                </div>

                <style>{`
                    @keyframes logoFloat { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-7px)} }
                    @keyframes loginFloat { 0%,100%{transform:translateY(0) rotate(-3deg)} 50%{transform:translateY(-16px) rotate(3deg)} }
                `}</style>
            </div>
        )
    }

    // ── Registration form ────────────────────────────────────────────────────
    return (
        <div className="auth-page" style={{ overflow: 'hidden', position: 'relative' }}>
            <DashboardBackdrop />
            <div className="orb orb-violet" />
            <div className="orb orb-teal"   />
            <div className="orb orb-amber"  />

            {FLOATERS.map((f, i) => (
                <div key={i} style={{
                    position: 'absolute', left: `${f.x}%`, top: `${f.y}%`,
                    fontSize: `${f.size}rem`,
                    animation: `loginFloat ${f.dur}s ease-in-out ${f.delay}s infinite`,
                    opacity: 0.22, pointerEvents: 'none', userSelect: 'none', zIndex: 0,
                }}>
                    {f.emoji}
                </div>
            ))}

            <div className="auth-card anim-slide-up" style={{
                position: 'relative', zIndex: 1,
                boxShadow: '0 0 0 1.5px rgba(124,58,237,0.4), 0 0 0 3px rgba(6,182,212,0.12), 0 32px 80px rgba(0,0,0,0.5)',
            }}>

                {/* Brand */}
                <div className="text-center" style={{ marginBottom: '1.75rem' }}>
                    <div style={{
                        width: 72, height: 72, borderRadius: 20, margin: '0 auto 1rem',
                        background: 'linear-gradient(135deg, #7c3aed, #06b6d4)',
                        display: 'flex', alignItems: 'center', justifyContent: 'center',
                        fontSize: '2.2rem',
                        boxShadow: '0 8px 28px rgba(124,58,237,0.5)',
                        animation: 'logoFloat 3s ease-in-out infinite',
                    }}>🎓</div>

                    <div style={{ fontSize: '0.7rem', fontWeight: 800, letterSpacing: '0.18em', textTransform: 'uppercase', marginBottom: '0.4rem' }}>
                        <span className="gradient-text">11+ Prep Academy</span>
                    </div>
                    <h1 className="display-md" style={{ marginBottom: '0.3rem' }}>Create Account 🚀</h1>
                    <p className="text-muted text-sm">Start your child's 11+ journey today</p>
                </div>

                {error && (
                    <div className="alert alert-error" style={{ marginBottom: '1rem', animation: 'loginShake 0.4s ease' }}>
                        ⚠️ {error}
                    </div>
                )}

                <form onSubmit={handleSubmit} className="flex-col gap-md">

                    {/* Email */}
                    <div className="form-group">
                        <label className="form-label">Email address</label>
                        <div style={{ position: 'relative' }}>
                            <span style={{ position: 'absolute', left: 13, top: '50%', transform: 'translateY(-50%)', fontSize: '1rem', pointerEvents: 'none', opacity: 0.4, zIndex: 1 }}>✉️</span>
                            <input
                                id="register-email"
                                className="form-input"
                                type="email" name="email"
                                value={form.email}
                                onChange={handleChange}
                                onFocus={() => setFocused('email')}
                                onBlur={() => setFocused(null)}
                                placeholder="you@example.com"
                                required autoComplete="email"
                                style={{ paddingLeft: '2.5rem' }}
                            />
                        </div>
                    </div>

                    {/* Password */}
                    <div className="form-group">
                        <label className="form-label">Password</label>
                        <div style={{ position: 'relative' }}>
                            <span style={{ position: 'absolute', left: 13, top: '50%', transform: 'translateY(-50%)', fontSize: '1rem', pointerEvents: 'none', opacity: 0.4, zIndex: 1 }}>🔒</span>
                            <input
                                id="register-password"
                                className="form-input"
                                type={showPw ? 'text' : 'password'} name="password"
                                value={form.password}
                                onChange={handleChange}
                                onFocus={() => setFocused('pw')}
                                onBlur={() => setFocused(null)}
                                placeholder="Min 8 characters"
                                required
                                style={{ paddingLeft: '2.5rem', paddingRight: '2.8rem' }}
                            />
                            <button type="button" onClick={() => setShowPw(v => !v)} tabIndex={-1} style={{ position: 'absolute', right: 12, top: '50%', transform: 'translateY(-50%)', background: 'none', border: 'none', cursor: 'pointer', fontSize: '1rem', opacity: 0.4, padding: 4, color: 'var(--clr-text)', fontFamily: 'inherit' }}>
                                {showPw ? '🙈' : '👁️'}
                            </button>
                        </div>
                        {/* Password strength indicator */}
                        {form.password.length > 0 && (
                            <div style={{ marginTop: 6 }}>
                                <div style={{ height: 4, borderRadius: 99, background: 'var(--clr-surface-2)', overflow: 'hidden' }}>
                                    <div style={{
                                        height: '100%', borderRadius: 99, transition: 'all 0.3s ease',
                                        width: form.password.length >= 12 ? '100%' : form.password.length >= 8 ? '60%' : '30%',
                                        background: form.password.length >= 12 ? '#16a34a' : form.password.length >= 8 ? '#f59e0b' : '#ef4444',
                                    }} />
                                </div>
                                <p style={{ fontSize: '0.7rem', marginTop: 3, color: form.password.length >= 12 ? '#16a34a' : form.password.length >= 8 ? '#f59e0b' : '#ef4444' }}>
                                    {form.password.length >= 12 ? '✓ Strong password' : form.password.length >= 8 ? '⚠ Medium — add more characters' : '✗ Too short'}
                                </p>
                            </div>
                        )}
                    </div>

                    {/* Confirm password */}
                    <div className="form-group">
                        <label className="form-label">Confirm Password</label>
                        <div style={{ position: 'relative' }}>
                            <span style={{ position: 'absolute', left: 13, top: '50%', transform: 'translateY(-50%)', fontSize: '1rem', pointerEvents: 'none', opacity: 0.4, zIndex: 1 }}>🔒</span>
                            <input
                                id="register-confirm"
                                className="form-input"
                                type={showConfirm ? 'text' : 'password'} name="confirm"
                                value={form.confirm}
                                onChange={handleChange}
                                onFocus={() => setFocused('confirm')}
                                onBlur={() => setFocused(null)}
                                placeholder="Repeat your password"
                                required
                                style={{ paddingLeft: '2.5rem', paddingRight: '2.8rem' }}
                            />
                            <button type="button" onClick={() => setShowConfirm(v => !v)} tabIndex={-1} style={{ position: 'absolute', right: 12, top: '50%', transform: 'translateY(-50%)', background: 'none', border: 'none', cursor: 'pointer', fontSize: '1rem', opacity: 0.4, padding: 4, color: 'var(--clr-text)', fontFamily: 'inherit' }}>
                                {showConfirm ? '🙈' : '👁️'}
                            </button>
                        </div>
                        {/* Match indicator */}
                        {form.confirm.length > 0 && (
                            <p style={{ fontSize: '0.7rem', marginTop: 4, color: form.password === form.confirm ? '#16a34a' : '#ef4444' }}>
                                {form.password === form.confirm ? '✓ Passwords match' : '✗ Passwords do not match'}
                            </p>
                        )}
                    </div>

                    <button
                        id="register-submit"
                        className="btn btn-primary btn-lg"
                        type="submit"
                        disabled={loading}
                        style={{ marginTop: '0.5rem', width: '100%' }}
                    >
                        {loading ? '⏳ Creating Account…' : '🚀 Get Started Free'}
                    </button>
                </form>

                <hr className="divider" />
                <p className="text-center text-sm text-muted">
                    Already have an account?{' '}
                    <Link to="/login" style={{ color: 'var(--clr-violet-lt)', fontWeight: 700 }}>
                        Sign In →
                    </Link>
                </p>
            </div>

            <style>{`
                @keyframes logoFloat  { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-7px)} }
                @keyframes loginFloat { 0%,100%{transform:translateY(0) rotate(-3deg)} 50%{transform:translateY(-16px) rotate(3deg)} }
                @keyframes loginShake { 0%,100%{transform:translateX(0)} 20%,60%{transform:translateX(-6px)} 40%,80%{transform:translateX(6px)} }
            `}</style>
        </div>
    )
}

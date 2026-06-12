// frontend/src/pages/ForgotPasswordPage.jsx
import { useState } from 'react'
import { Link } from 'react-router-dom'
import api from '../api/api'
import { DashboardBackdrop } from '../components/DashboardShell'

export default function ForgotPasswordPage() {
    const [email, setEmail]   = useState('')
    const [loading, setLoading] = useState(false)
    const [sent, setSent]     = useState(false)
    const [error, setError]   = useState('')
    const [focused, setFocused] = useState(false)

    const handleSubmit = async (e) => {
        e.preventDefault()
        setError(''); setLoading(true)
        try {
            await api.post('/api/auth/forgot-password', { email })
            setSent(true)
        } catch {
            setError('Something went wrong. Please try again.')
        } finally {
            setLoading(false)
        }
    }

    return (
        <div className="auth-page" style={{ position: 'relative' }}>
            <DashboardBackdrop />
            <div className="orb orb-violet" />
            <div className="orb orb-amber"  />

            <div className="auth-card anim-slide-up" style={{ position: 'relative', zIndex: 1 }}>

                {sent ? (
                    // ── Success state ──
                    <div style={{ textAlign: 'center' }}>
                        <div style={{
                            width: 80, height: 80, borderRadius: 20, margin: '0 auto 1.25rem',
                            background: 'linear-gradient(135deg, #14b8a6, #0891b2)',
                            display: 'flex', alignItems: 'center', justifyContent: 'center',
                            fontSize: '2.5rem',
                            boxShadow: '0 8px 28px rgba(20,184,166,0.5)',
                        }}>
                            ✉️
                        </div>
                        <h2 className="display-sm" style={{ marginBottom: '0.5rem' }}>Check your inbox</h2>
                        <p className="text-muted text-sm" style={{ marginBottom: '1.25rem', lineHeight: 1.6 }}>
                            If <strong style={{ color: 'var(--clr-text)' }}>{email}</strong> is registered,
                            we've sent a password reset link. It expires in <strong style={{ color: 'var(--clr-text)' }}>1 hour</strong>.
                        </p>
                        <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>
                            Don't see it? Check your spam folder.
                        </p>
                        <Link to="/login" className="btn btn-primary" style={{ display: 'block', textDecoration: 'none', textAlign: 'center' }}>
                            ← Back to Sign In
                        </Link>
                    </div>
                ) : (
                    // ── Request form ──
                    <>
                        <div className="text-center" style={{ marginBottom: '2rem' }}>
                            <div style={{
                                width: 72, height: 72, borderRadius: 20, margin: '0 auto 1rem',
                                background: 'linear-gradient(135deg, #7c3aed, #5b21b6)',
                                display: 'flex', alignItems: 'center', justifyContent: 'center',
                                fontSize: '2.2rem', boxShadow: '0 8px 28px rgba(124,58,237,0.5)',
                            }}>🔑</div>
                            <h1 className="display-md" style={{ marginBottom: '0.3rem' }}>Forgot Password?</h1>
                            <p className="text-muted text-sm">
                                Enter your email and we'll send you a reset link.
                            </p>
                        </div>

                        {error && (
                            <div className="alert alert-error" style={{ marginBottom: '1rem' }}>⚠️ {error}</div>
                        )}

                        <form onSubmit={handleSubmit} className="flex-col gap-md">
                            <div className="form-group">
                                <label className="form-label">Email address</label>
                                <div style={{ position: 'relative' }}>
                                    <span style={{ position: 'absolute', left: 13, top: '50%', transform: 'translateY(-50%)', fontSize: '1rem', pointerEvents: 'none', opacity: 0.4 }}>✉️</span>
                                    <input
                                        className="form-input"
                                        type="email"
                                        value={email}
                                        onChange={e => setEmail(e.target.value)}
                                        onFocus={() => setFocused(true)}
                                        onBlur={() => setFocused(false)}
                                        placeholder="you@example.com"
                                        required
                                        autoComplete="email"
                                        style={{ paddingLeft: '2.5rem' }}
                                    />
                                </div>
                            </div>

                            <button
                                className="btn btn-primary btn-lg"
                                type="submit"
                                disabled={loading}
                                style={{ width: '100%', marginTop: '0.5rem' }}
                            >
                                {loading ? '⏳ Sending…' : '📧 Send Reset Link'}
                            </button>
                        </form>

                        <hr className="divider" />
                        <p className="text-center text-sm text-muted">
                            Remember your password?{' '}
                            <Link to="/login" style={{ color: 'var(--clr-violet-lt)', fontWeight: 700 }}>
                                Sign In →
                            </Link>
                        </p>
                    </>
                )}
            </div>
        </div>
    )
}

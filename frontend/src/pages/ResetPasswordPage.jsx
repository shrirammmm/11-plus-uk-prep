// frontend/src/pages/ResetPasswordPage.jsx
import { useState } from 'react'
import { useSearchParams, useNavigate, Link } from 'react-router-dom'
import api from '../api/api'
import { DashboardBackdrop } from '../components/DashboardShell'

export default function ResetPasswordPage() {
    const [searchParams] = useSearchParams()
    const navigate       = useNavigate()
    const token          = searchParams.get('token')

    const [form, setForm]       = useState({ password: '', confirm: '' })
    const [showPw, setShowPw]   = useState(false)
    const [loading, setLoading] = useState(false)
    const [error, setError]     = useState('')
    const [done, setDone]       = useState(false)

    if (!token) {
        return (
            <div className="auth-page" style={{ position: 'relative' }}>
                <DashboardBackdrop />
                <div className="auth-card" style={{ textAlign: 'center', position: 'relative', zIndex: 1 }}>
                    <div style={{ fontSize: '3rem', marginBottom: '1rem' }}>😕</div>
                    <h2 className="display-sm" style={{ marginBottom: '0.5rem' }}>Invalid Link</h2>
                    <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>
                        This reset link is missing a token. Please request a new one.
                    </p>
                    <Link to="/forgot-password" className="btn btn-primary" style={{ textDecoration: 'none' }}>
                        Request New Link
                    </Link>
                </div>
            </div>
        )
    }

    const handleSubmit = async (e) => {
        e.preventDefault()
        setError('')
        if (form.password !== form.confirm) return setError('Passwords do not match.')
        if (form.password.length < 8)       return setError('Password must be at least 8 characters.')
        setLoading(true)
        try {
            await api.post('/api/auth/reset-password', { token, password: form.password })
            setDone(true)
            setTimeout(() => navigate('/login'), 3000)
        } catch (err) {
            setError(err.response?.data?.message || 'Reset failed. The link may have expired.')
        } finally {
            setLoading(false)
        }
    }

    return (
        <div className="auth-page" style={{ position: 'relative' }}>
            <DashboardBackdrop />
            <div className="orb orb-violet" />
            <div className="orb orb-teal"   />

            <div className="auth-card anim-slide-up" style={{ position: 'relative', zIndex: 1 }}>

                {done ? (
                    <div style={{ textAlign: 'center' }}>
                        <div style={{
                            width: 80, height: 80, borderRadius: 20, margin: '0 auto 1.25rem',
                            background: 'linear-gradient(135deg, #14b8a6, #16a34a)',
                            display: 'flex', alignItems: 'center', justifyContent: 'center',
                            fontSize: '2.5rem', boxShadow: '0 8px 28px rgba(20,184,166,0.5)',
                        }}>✅</div>
                        <h2 className="display-sm" style={{ marginBottom: '0.5rem', color: '#14b8a6' }}>Password Reset!</h2>
                        <p className="text-muted text-sm" style={{ marginBottom: '1.25rem' }}>
                            Your password has been updated. Redirecting to sign in…
                        </p>
                        <div style={{ height: 6, borderRadius: 99, background: 'var(--clr-surface-2)', overflow: 'hidden' }}>
                            <div style={{ height: '100%', borderRadius: 99, background: 'linear-gradient(90deg, #7c3aed, #14b8a6)', animation: 'loadBar 3s linear forwards' }} />
                        </div>
                    </div>
                ) : (
                    <>
                        <div className="text-center" style={{ marginBottom: '2rem' }}>
                            <div style={{
                                width: 72, height: 72, borderRadius: 20, margin: '0 auto 1rem',
                                background: 'linear-gradient(135deg, #7c3aed, #06b6d4)',
                                display: 'flex', alignItems: 'center', justifyContent: 'center',
                                fontSize: '2.2rem', boxShadow: '0 8px 28px rgba(124,58,237,0.5)',
                                animation: 'logoFloat 3s ease-in-out infinite',
                            }}>🔑</div>
                            <h1 className="display-md" style={{ marginBottom: '0.3rem' }}>Set New Password</h1>
                            <p className="text-muted text-sm">Choose a strong password for your account.</p>
                        </div>

                        {error && (
                            <div className="alert alert-error" style={{ marginBottom: '1rem' }}>⚠️ {error}</div>
                        )}

                        <form onSubmit={handleSubmit} className="flex-col gap-md">
                            <div className="form-group">
                                <label className="form-label">New Password</label>
                                <div style={{ position: 'relative' }}>
                                    <span style={{ position: 'absolute', left: 13, top: '50%', transform: 'translateY(-50%)', fontSize: '1rem', pointerEvents: 'none', opacity: 0.4 }}>🔒</span>
                                    <input
                                        className="form-input"
                                        type={showPw ? 'text' : 'password'}
                                        value={form.password}
                                        onChange={e => setForm({ ...form, password: e.target.value })}
                                        placeholder="Min 8 characters"
                                        required
                                        style={{ paddingLeft: '2.5rem', paddingRight: '2.8rem' }}
                                    />
                                    <button type="button" onClick={() => setShowPw(v => !v)} tabIndex={-1} style={{ position: 'absolute', right: 12, top: '50%', transform: 'translateY(-50%)', background: 'none', border: 'none', cursor: 'pointer', fontSize: '1rem', opacity: 0.4, padding: 4, color: 'var(--clr-text)', fontFamily: 'inherit' }}>
                                        {showPw ? '🙈' : '👁️'}
                                    </button>
                                </div>
                                {form.password.length > 0 && (
                                    <div style={{ marginTop: 6 }}>
                                        <div style={{ height: 4, borderRadius: 99, background: 'var(--clr-surface-2)', overflow: 'hidden' }}>
                                            <div style={{ height: '100%', borderRadius: 99, transition: 'all 0.3s ease', width: form.password.length >= 12 ? '100%' : form.password.length >= 8 ? '60%' : '30%', background: form.password.length >= 12 ? '#16a34a' : form.password.length >= 8 ? '#f59e0b' : '#ef4444' }} />
                                        </div>
                                        <p style={{ fontSize: '0.7rem', marginTop: 3, color: form.password.length >= 12 ? '#16a34a' : form.password.length >= 8 ? '#f59e0b' : '#ef4444' }}>
                                            {form.password.length >= 12 ? '✓ Strong' : form.password.length >= 8 ? '⚠ Medium' : '✗ Too short'}
                                        </p>
                                    </div>
                                )}
                            </div>

                            <div className="form-group">
                                <label className="form-label">Confirm New Password</label>
                                <div style={{ position: 'relative' }}>
                                    <span style={{ position: 'absolute', left: 13, top: '50%', transform: 'translateY(-50%)', fontSize: '1rem', pointerEvents: 'none', opacity: 0.4 }}>🔒</span>
                                    <input
                                        className="form-input"
                                        type={showPw ? 'text' : 'password'}
                                        value={form.confirm}
                                        onChange={e => setForm({ ...form, confirm: e.target.value })}
                                        placeholder="Repeat your password"
                                        required
                                        style={{ paddingLeft: '2.5rem' }}
                                    />
                                </div>
                                {form.confirm.length > 0 && (
                                    <p style={{ fontSize: '0.7rem', marginTop: 4, color: form.password === form.confirm ? '#16a34a' : '#ef4444' }}>
                                        {form.password === form.confirm ? '✓ Passwords match' : '✗ Do not match'}
                                    </p>
                                )}
                            </div>

                            <button className="btn btn-primary btn-lg" type="submit" disabled={loading} style={{ width: '100%', marginTop: '0.5rem' }}>
                                {loading ? '⏳ Resetting…' : '🔑 Reset Password'}
                            </button>
                        </form>

                        <hr className="divider" />
                        <p className="text-center text-sm text-muted">
                            Remember it now?{' '}
                            <Link to="/login" style={{ color: 'var(--clr-violet-lt)', fontWeight: 700 }}>Sign In →</Link>
                        </p>
                    </>
                )}
            </div>
            <style>{`
                @keyframes logoFloat { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-7px)} }
                @keyframes loadBar   { from{width:0} to{width:100%} }
            `}</style>
        </div>
    )
}

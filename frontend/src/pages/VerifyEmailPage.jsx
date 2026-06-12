// frontend/src/pages/VerifyEmailPage.jsx
// Handles GET /verify-email?token=xxx (linked from verification email)

import { useEffect, useState } from 'react'
import { useSearchParams, useNavigate, Link } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import { navigateAfterAuth } from '../utils/navigateAfterAuth'
import { DashboardBackdrop } from '../components/DashboardShell'

export default function VerifyEmailPage() {
    const [searchParams]      = useSearchParams()
    const navigate            = useNavigate()
    const { login }           = useAuth()
    const [status, setStatus] = useState('loading') // loading | success | error
    const [message, setMessage] = useState('')

    useEffect(() => {
        const token = searchParams.get('token')
        if (!token) {
            setStatus('error')
            setMessage('No verification token found in the link.')
            return
        }

        api.get(`/api/auth/verify-email?token=${token}`)
            .then(res => {
                login(res.data.token)
                setStatus('success')
                setTimeout(() => { navigateAfterAuth(navigate, res.data.token) }, 2500)
            })
            .catch(err => {
                setStatus('error')
                setMessage(err.response?.data?.message || 'Verification failed. The link may have expired.')
            })
    }, [])

    return (
        <div className="auth-page" style={{ position: 'relative' }}>
            <DashboardBackdrop />
            <div className="orb orb-violet" />
            <div className="orb orb-teal"   />

            <div className="auth-card anim-slide-up" style={{
                position: 'relative', zIndex: 1, textAlign: 'center',
            }}>
                {status === 'loading' && (
                    <>
                        <div style={{ fontSize: '3.5rem', marginBottom: '1rem', animation: 'spin 1.5s linear infinite', display: 'inline-block' }}>⏳</div>
                        <h2 className="display-sm" style={{ marginBottom: '0.5rem' }}>Verifying your email…</h2>
                        <p className="text-muted text-sm">Please wait a moment.</p>
                    </>
                )}

                {status === 'success' && (
                    <>
                        <div style={{ fontSize: '3.5rem', marginBottom: '1rem', animation: 'bounceIn 0.5s ease' }}>🎉</div>
                        <h2 className="display-sm" style={{ marginBottom: '0.5rem', color: '#14b8a6' }}>Email Verified!</h2>
                        <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>
                            Your account is now active. Redirecting you to your dashboard…
                        </p>
                        <div style={{ height: 6, borderRadius: 99, background: 'var(--clr-surface-2)', overflow: 'hidden' }}>
                            <div style={{ height: '100%', borderRadius: 99, background: 'linear-gradient(90deg, #7c3aed, #14b8a6)', animation: 'loadBar 2.5s linear forwards' }} />
                        </div>
                    </>
                )}

                {status === 'error' && (
                    <>
                        <div style={{ fontSize: '3.5rem', marginBottom: '1rem' }}>😕</div>
                        <h2 className="display-sm" style={{ marginBottom: '0.5rem', color: '#ef4444' }}>Verification Failed</h2>
                        <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>{message}</p>
                        <Link to="/login" className="btn btn-primary" style={{ display: 'inline-block', marginBottom: '0.75rem', textDecoration: 'none' }}>
                            → Go to Login
                        </Link>
                        <br />
                        <p className="text-muted text-sm">
                            Need a new link?{' '}
                            <Link to="/login" style={{ color: 'var(--clr-violet-lt)', fontWeight: 600 }}>
                                Sign in to resend
                            </Link>
                        </p>
                    </>
                )}
            </div>

            <style>{`
                @keyframes spin { to { transform: rotate(360deg); } }
                @keyframes bounceIn { 0%{transform:scale(0.3)} 60%{transform:scale(1.15)} 100%{transform:scale(1)} }
                @keyframes loadBar { from{width:0} to{width:100%} }
            `}</style>
        </div>
    )
}

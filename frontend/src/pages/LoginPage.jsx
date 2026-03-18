import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'

export default function LoginPage() {
    const { login } = useAuth()
    const navigate = useNavigate()
    const [form, setForm] = useState({ email: '', password: '' })
    const [error, setError] = useState('')
    const [loading, setLoading] = useState(false)

    const handleChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

    const handleSubmit = async (e) => {
        e.preventDefault()
        setError('')
        setLoading(true)
        try {
            const res = await api.post('/api/auth/login', form)
            login(res.data.token)
            navigate('/dashboard')
        } catch (err) {
            setError(err.response?.data?.message || 'Invalid email or password.')
        } finally {
            setLoading(false)
        }
    }

    return (
        <div className="auth-page">
            <div className="orb orb-violet" />
            <div className="orb orb-amber" />

            <div className="auth-card anim-slide-up" style={{ position: 'relative', zIndex: 1 }}>
                <div className="text-center" style={{ marginBottom: '2rem' }}>
                    <span style={{ fontSize: '3rem' }}>👋</span>
                    <h1 className="display-md" style={{ marginTop: '0.5rem' }}>Welcome Back</h1>
                    <p className="text-muted text-sm" style={{ marginTop: '0.5rem' }}>
                        Sign in to your parent account
                    </p>
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1rem' }}>{error}</div>}

                <form onSubmit={handleSubmit} className="flex-col gap-md">
                    <div className="form-group">
                        <label className="form-label">Email address</label>
                        <input
                            id="login-email"
                            className="form-input"
                            type="email" name="email"
                            value={form.email}
                            onChange={handleChange}
                            placeholder="you@example.com"
                            required autoComplete="email"
                        />
                    </div>
                    <div className="form-group">
                        <label className="form-label">Password</label>
                        <input
                            id="login-password"
                            className="form-input"
                            type="password" name="password"
                            value={form.password}
                            onChange={handleChange}
                            placeholder="Your password"
                            required autoComplete="current-password"
                        />
                    </div>
                    <button
                        id="login-submit"
                        className="btn btn-primary btn-lg"
                        type="submit"
                        disabled={loading}
                        style={{ marginTop: '0.5rem', width: '100%' }}
                    >
                        {loading ? '⏳ Signing in…' : '🔑 Sign In'}
                    </button>
                </form>

                <hr className="divider" />
                <p className="text-center text-sm text-muted">
                    Don't have an account?{' '}
                    <Link to="/register" style={{ color: 'var(--clr-violet-lt)', fontWeight: 600 }}>
                        Sign up free
                    </Link>
                </p>
            </div>
        </div>
    )
}

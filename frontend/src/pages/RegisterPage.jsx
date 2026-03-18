import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'

export default function RegisterPage() {
    const { login } = useAuth()
    const navigate = useNavigate()
    const [form, setForm] = useState({ email: '', password: '', confirm: '' })
    const [error, setError] = useState('')
    const [loading, setLoading] = useState(false)

    const handleChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

    const handleSubmit = async (e) => {
        e.preventDefault()
        setError('')
        if (form.password !== form.confirm) return setError('Passwords do not match.')
        if (form.password.length < 8) return setError('Password must be at least 8 characters.')
        setLoading(true)
        try {
            const res = await api.post('/api/auth/register', { email: form.email, password: form.password })
            login(res.data.token)
            navigate('/dashboard')
        } catch (err) {
            setError(err.response?.data?.message || 'Registration failed. Try again.')
        } finally {
            setLoading(false)
        }
    }

    return (
        <div className="auth-page">
            {/* Background orbs */}
            <div className="orb orb-violet" />
            <div className="orb orb-teal" />

            <div className="auth-card anim-slide-up" style={{ position: 'relative', zIndex: 1 }}>
                <div className="text-center" style={{ marginBottom: '2rem' }}>
                    <span style={{ fontSize: '3rem' }}>🎓</span>
                    <h1 className="display-md" style={{ marginTop: '0.5rem' }}>Create Account</h1>
                    <p className="text-muted text-sm" style={{ marginTop: '0.5rem' }}>
                        Start your child's 11+ journey today
                    </p>
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1rem' }}>{error}</div>}

                <form onSubmit={handleSubmit} className="flex-col gap-md">
                    <div className="form-group">
                        <label className="form-label">Email address</label>
                        <input
                            id="register-email"
                            className="form-input"
                            type="email" name="email"
                            value={form.email}
                            onChange={handleChange}
                            placeholder="you@example.com"
                            required
                            autoComplete="email"
                        />
                    </div>
                    <div className="form-group">
                        <label className="form-label">Password</label>
                        <input
                            id="register-password"
                            className="form-input"
                            type="password" name="password"
                            value={form.password}
                            onChange={handleChange}
                            placeholder="Min 8 characters"
                            required
                        />
                    </div>
                    <div className="form-group">
                        <label className="form-label">Confirm Password</label>
                        <input
                            id="register-confirm"
                            className="form-input"
                            type="password" name="confirm"
                            value={form.confirm}
                            onChange={handleChange}
                            placeholder="Repeat password"
                            required
                        />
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
                    <Link to="/login" style={{ color: 'var(--clr-violet-lt)', fontWeight: 600 }}>
                        Sign In
                    </Link>
                </p>
            </div>
        </div>
    )
}

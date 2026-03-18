import { useState, useEffect } from 'react'
import { useNavigate } from 'react-router-dom'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'

const FEATURES = [
    { label: 'Unlimited practice sessions', free: false, premium: true },
    { label: 'Full English question bank', free: false, premium: true },
    { label: 'Full Maths question bank', free: false, premium: true },
    { label: 'Detailed per-question explanations', free: true, premium: true },
    { label: 'Topic-level analytics', free: false, premium: true },
    { label: 'Radar & trend charts', free: false, premium: true },
    { label: 'Unlimited child profiles', free: false, premium: true },
    { label: '5 free practice questions', free: true, premium: true },
]

export default function SubscriptionPage() {
    const navigate = useNavigate()

    const [subscription, setSubscription] = useState(null)
    const [loading, setLoading] = useState(true)
    const [upgrading, setUpgrading] = useState(false)
    const [error, setError] = useState('')

    useEffect(() => {
        api.get('/api/parents/subscription')
            .then(res => setSubscription(res.data.subscription || res.data))
            .catch(() => setError('Could not load subscription info.'))
            .finally(() => setLoading(false))
    }, [])

    const handleUpgrade = async () => {
        setUpgrading(true)
        setError('')
        try {
            const res = await api.post('/api/stripe/create-checkout')
            const url = res.data.url || res.data.checkoutUrl
            if (url) window.location.href = url
            else throw new Error('No checkout URL returned')
        } catch (e) {
            setError(e.response?.data?.message || 'Could not start checkout. Try again.')
            setUpgrading(false)
        }
    }

    const isPremium = subscription?.is_active

    return (
        <div className="page-bg">
            <div className="orb orb-amber" style={{ opacity: 0.35, top: '-4rem', right: '-6rem' }} />
            <div className="orb orb-violet" style={{ opacity: 0.25, bottom: '6rem', left: '-8rem' }} />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 860 }}>
                <div style={{ textAlign: 'center', marginBottom: '2.5rem' }}>
                    <h1 className="display-md">Choose Your Plan</h1>
                    <p className="text-muted" style={{ marginTop: '0.5rem' }}>
                        Unlock the full 11+ preparation experience for your child
                    </p>
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1.5rem' }}>{error}</div>}
                {loading && <LoadingSpinner />}

                {!loading && (
                    <>
                        {isPremium && (
                            <div className="alert alert-success" style={{ marginBottom: '1.5rem', textAlign: 'center' }}>
                                🎉 You're on <strong>Premium</strong>
                                {subscription?.expires_at && ` — renews ${new Date(subscription.expires_at).toLocaleDateString()}`}
                            </div>
                        )}

                        <div className="grid-2" style={{ alignItems: 'start', gap: '1.5rem' }}>
                            {/* Free Card */}
                            <div className="card" style={{ position: 'relative' }}>
                                <div style={{ marginBottom: '1.5rem' }}>
                                    <p className="text-xs text-muted" style={{ textTransform: 'uppercase', letterSpacing: '0.1em', marginBottom: 4 }}>Free</p>
                                    <div style={{ display: 'flex', alignItems: 'baseline', gap: 4 }}>
                                        <span style={{ fontSize: '2.5rem', fontWeight: 800 }}>£0</span>
                                        <span className="text-muted">/month</span>
                                    </div>
                                    <p className="text-sm text-muted" style={{ marginTop: 6 }}>Get started at no cost</p>
                                </div>
                                <FeatureList tier="free" />
                                <button className="btn btn-outline" style={{ width: '100%', marginTop: '1.5rem' }} disabled>
                                    {isPremium ? 'Downgrade' : 'Current Plan'}
                                </button>
                            </div>

                            {/* Premium Card */}
                            <div
                                className="card"
                                style={{
                                    position: 'relative',
                                    border: '2px solid var(--clr-amber)',
                                    boxShadow: '0 0 40px rgba(251,191,36,0.15)',
                                }}
                            >
                                {/* Badge */}
                                <div style={{
                                    position: 'absolute', top: -14, left: '50%', transform: 'translateX(-50%)',
                                    background: 'linear-gradient(90deg, var(--clr-amber), #f59e0b)',
                                    color: '#000', fontWeight: 700, fontSize: '0.75rem',
                                    padding: '0.3rem 1.2rem', borderRadius: 999,
                                    whiteSpace: 'nowrap',
                                }}>
                                    ⭐ MOST POPULAR
                                </div>

                                <div style={{ marginBottom: '1.5rem', marginTop: '0.5rem' }}>
                                    <p className="text-xs text-muted" style={{ textTransform: 'uppercase', letterSpacing: '0.1em', marginBottom: 4 }}>Premium</p>
                                    <div style={{ display: 'flex', alignItems: 'baseline', gap: 4 }}>
                                        <span style={{ fontSize: '2.5rem', fontWeight: 800, color: 'var(--clr-amber)' }}>£9.99</span>
                                        <span className="text-muted">/month</span>
                                    </div>
                                    <p className="text-sm text-muted" style={{ marginTop: 6 }}>Full access for the whole family</p>
                                </div>
                                <FeatureList tier="premium" />

                                {isPremium ? (
                                    <button className="btn btn-amber" style={{ width: '100%', marginTop: '1.5rem' }} disabled>
                                        ✓ Active
                                    </button>
                                ) : (
                                    <button
                                        id="upgrade-btn"
                                        className="btn btn-amber"
                                        style={{ width: '100%', marginTop: '1.5rem' }}
                                        onClick={handleUpgrade}
                                        disabled={upgrading}
                                    >
                                        {upgrading ? 'Redirecting…' : '🚀 Upgrade Now'}
                                    </button>
                                )}
                            </div>
                        </div>

                        <p className="text-xs text-dim" style={{ textAlign: 'center', marginTop: '2rem' }}>
                            Payments are securely processed via Stripe. Cancel anytime.
                        </p>

                        <div style={{ textAlign: 'center', marginTop: '1rem' }}>
                            <button className="btn btn-ghost btn-sm" onClick={() => navigate('/dashboard')}>
                                ← Back to Dashboard
                            </button>
                        </div>
                    </>
                )}
            </div>
        </div>
    )
}

function FeatureList({ tier }) {
    return (
        <ul style={{ listStyle: 'none', padding: 0, margin: 0, display: 'flex', flexDirection: 'column', gap: '0.6rem' }}>
            {FEATURES.map((f, i) => {
                const included = tier === 'premium' ? f.premium : f.free
                return (
                    <li key={i} style={{
                        display: 'flex', alignItems: 'center', gap: '0.6rem',
                        fontSize: '0.9rem',
                        color: included ? 'var(--clr-text)' : 'var(--clr-text-dim)',
                    }}>
                        <span style={{ fontSize: '1rem', flexShrink: 0 }}>{included ? '✅' : '❌'}</span>
                        {f.label}
                    </li>
                )
            })}
        </ul>
    )
}

import { useState, useEffect } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import ParentBackground from '../components/ParentBackground'

export default function DashboardPage() {
    const { user, switchToStudent } = useAuth()
    const navigate = useNavigate()

    const [students, setStudents] = useState([])
    const [subscription, setSubscription] = useState(null)
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')

    const [showAdd, setShowAdd] = useState(false)
    const [newName, setNewName] = useState('')
    const [addLoading, setAddLoading] = useState(false)

    const [pinModal, setPinModal] = useState(null)
    const [pinValue, setPinValue] = useState('')
    const [pinError, setPinError] = useState('')
    const [pinLoading, setPinLoading] = useState(false)

    useEffect(() => { fetchData() }, [])

    const fetchData = async () => {
        setLoading(true)
        try {
            const [studRes, subRes] = await Promise.all([
                api.get('/api/parents/students'),
                api.get('/api/parents/subscription'),
            ])
            setStudents(studRes.data.students || studRes.data || [])
            setSubscription(subRes.data.subscription || subRes.data || null)
        } catch (e) {
            setError('Failed to load dashboard data.')
        } finally {
            setLoading(false)
        }
    }

    const handleAddStudent = async (e) => {
        e.preventDefault()
        if (!newName.trim()) return
        setAddLoading(true); setError('')
        try {
            await api.post('/api/parents/students', { firstName: newName.trim() })
            setNewName(''); setShowAdd(false); fetchData()
        } catch (e) {
            const resData = e.response?.data
            const errMsg = (resData?.errors && resData.errors.length > 0 ? resData.errors.msg : resData?.message) || 'Failed to add student.'
            setError(errMsg)
        } finally { setAddLoading(false) }
    }

    const handlePinAction = async () => {
        if (!pinModal) return
        if (!/^\d{4}$/.test(pinValue)) return setPinError('PIN must be exactly 4 digits.')
        setPinLoading(true); setPinError('')
        try {
            if (pinModal.mode === 'set') {
                await api.post(`/api/parents/students/${pinModal.studentId}/set-pin`, { pin: pinValue })
                setPinModal(null); setPinValue(''); fetchData()
            } else {
                const res = await api.post('/api/auth/student-login', { studentId: pinModal.studentId, pin: pinValue })
                switchToStudent(res.data.token)
                navigate(`/student/${pinModal.studentId}`)
            }
        } catch (e) {
            setPinError(e.response?.data?.message || 'Incorrect PIN.')
        } finally { setPinLoading(false) }
    }

    const isPremium = subscription?.subscription_status === 'premium' || user?.subscription_status === 'premium'

    // Cycle through soft card colours for each student
    const cardColors = [
        { bg: 'rgba(124,58,237,0.12)',  border: 'rgba(139,92,246,0.35)', accent: '#7c3aed' },
        { bg: 'rgba(20,184,166,0.12)',  border: 'rgba(20,184,166,0.35)', accent: '#0d9488' },
        { bg: 'rgba(59,130,246,0.12)',  border: 'rgba(59,130,246,0.35)', accent: '#2563eb' },
        { bg: 'rgba(245,158,11,0.12)',  border: 'rgba(245,158,11,0.35)', accent: '#d97706' },
    ]

    return (
        <div className="page-bg">
            <ParentBackground />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1 }}>
                {/* Header */}
                <div style={{
                    display: 'flex', justifyContent: 'space-between', alignItems: 'center',
                    marginBottom: '2rem', flexWrap: 'wrap', gap: '1rem',
                    background: 'var(--clr-surface)',
                    backdropFilter: 'blur(20px)',
                    borderRadius: 20,
                    padding: '1.5rem 2rem',
                    border: '1px solid var(--clr-border)',
                    boxShadow: '0 4px 24px rgba(124,58,237,0.15)',
                }}>
                    <div>
                        <h1 style={{ fontSize: '1.8rem', fontWeight: 900, margin: 0, color: 'var(--clr-text)' }}>
                            Parent Dashboard 👨‍👩‍👧
                        </h1>
                        <p style={{ color: 'var(--clr-text-muted)', marginTop: 4, fontSize: '0.9rem' }}>
                            Manage your children's 11+ preparation
                        </p>
                    </div>
                    <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem' }}>
                        <span style={{
                            padding: '0.4rem 1rem', borderRadius: 99, fontSize: '0.82rem', fontWeight: 700,
                            background: isPremium ? 'rgba(245,158,11,0.15)' : 'rgba(124,58,237,0.15)',
                            color: isPremium ? '#d97706' : '#7c3aed',
                            border: `1px solid ${isPremium ? 'rgba(245,158,11,0.4)' : 'rgba(139,92,246,0.4)'}`,
                        }}>
                            {isPremium ? '⭐ Premium' : '🆓 Free Plan'}
                        </span>
                        {!isPremium && (
                            <Link to="/subscription" style={{
                                padding: '0.5rem 1.25rem', borderRadius: 99, fontSize: '0.85rem', fontWeight: 800,
                                background: 'linear-gradient(135deg, #f59e0b, #d97706)',
                                color: '#fff', textDecoration: 'none',
                                boxShadow: '0 4px 16px rgba(245,158,11,0.4)',
                            }}>Upgrade →</Link>
                        )}
                    </div>
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1.5rem' }}>{error}</div>}

                {loading ? <LoadingSpinner /> : (
                    <>
                        {/* Your Children section */}
                        <div style={{ marginBottom: '2rem' }}>
                            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '1.25rem' }}>
                                <h2 style={{ fontWeight: 800, fontSize: '1.2rem', margin: 0, color: 'var(--clr-text)' }}>
                                    👨‍👧 Your Children
                                </h2>
                                <button onClick={() => setShowAdd(true)} style={{
                                    padding: '0.5rem 1.25rem', borderRadius: 99, border: 'none', cursor: 'pointer',
                                    background: 'linear-gradient(135deg, #7c3aed, #6d28d9)',
                                    color: '#fff', fontWeight: 700, fontSize: '0.85rem',
                                    boxShadow: '0 4px 16px rgba(124,58,237,0.35)',
                                    transition: 'all 0.2s ease',
                                }}>+ Add Child</button>
                            </div>

                            {showAdd && (
                                <form onSubmit={handleAddStudent} style={{
                                    padding: '1rem', marginBottom: '1rem',
                                    display: 'flex', gap: '0.75rem', flexWrap: 'wrap',
                                    background: 'var(--clr-surface)',
                                    backdropFilter: 'blur(12px)',
                                    borderRadius: 16, border: '1px solid rgba(139,92,246,0.25)',
                                }}>
                                    <input
                                        className="form-input"
                                        style={{ flex: 1, minWidth: 160 }}
                                        placeholder="Child's first name"
                                        value={newName}
                                        onChange={(e) => setNewName(e.target.value)}
                                        required
                                    />
                                    <button className="btn btn-primary btn-sm" type="submit" disabled={addLoading}>
                                        {addLoading ? '…' : 'Add'}
                                    </button>
                                    <button className="btn btn-ghost btn-sm" type="button" onClick={() => setShowAdd(false)}>Cancel</button>
                                </form>
                            )}

                            {students.length === 0 ? (
                                <div style={{
                                    padding: '3rem', textAlign: 'center', borderRadius: 20,
                                    background: 'var(--clr-surface)', backdropFilter: 'blur(16px)',
                                    border: '1px solid rgba(139,92,246,0.20)',
                                }}>
                                    <span style={{ fontSize: '3rem' }}>🧒</span>
                                    <p style={{ color: 'var(--clr-text-muted)', marginTop: '1rem' }}>No children added yet. Add your first child above.</p>
                                </div>
                            ) : (
                                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(300px, 1fr))', gap: '1.25rem' }}>
                                    {students.map((s, idx) => {
                                        const clr = cardColors[idx % cardColors.length]
                                        return (
                                            <StudentCard
                                                key={s.id}
                                                student={s}
                                                colors={clr}
                                                onSetPin={() => { setPinModal({ studentId: s.id, mode: 'set' }); setPinValue(''); setPinError('') }}
                                                onSwitch={() => { setPinModal({ studentId: s.id, mode: 'switch' }); setPinValue(''); setPinError('') }}
                                                onAnalytics={() => navigate(`/analytics/${s.id}`)}
                                            />
                                        )
                                    })}
                                </div>
                            )}
                        </div>

                        {/* Subscription card */}
                        <div style={{
                            borderRadius: 20, padding: '1.75rem 2rem',
                            background: 'var(--clr-surface)',
                            backdropFilter: 'blur(16px)',
                            border: '1px solid var(--clr-border)',
                            boxShadow: '0 4px 16px rgba(0,0,0,0.15)',
                        }}>
                            <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '1rem' }}>
                                <div>
                                    <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 8 }}>
                                        <span style={{ fontSize: '1.6rem' }}>{isPremium ? '👑' : '⏳'}</span>
                                        <h2 style={{ fontWeight: 800, fontSize: '1.1rem', margin: 0, color: 'var(--clr-text)' }}>Subscription</h2>
                                    </div>
                                    <p style={{ fontSize: '0.8rem', color: 'var(--clr-text-muted)', margin: '0 0 4px' }}>Current Plan</p>
                                    <p style={{ fontWeight: 800, fontSize: '1.15rem', margin: 0, color: isPremium ? '#d97706' : '#7c3aed' }}>
                                        {isPremium ? 'Premium Plan 👑' : 'Free Trial ⏳'}
                                    </p>
                                    {!isPremium && (
                                        <p style={{ fontSize: '0.78rem', color: 'var(--clr-text-muted)', marginTop: 6 }}>
                                            Upgrade to unlock unlimited tests, all subjects and detailed analytics
                                        </p>
                                    )}
                                </div>
                                {!isPremium ? (
                                    <Link to="/subscription" style={{
                                        padding: '0.75rem 2rem', borderRadius: 14, fontWeight: 800, fontSize: '0.95rem',
                                        background: 'linear-gradient(135deg, #f59e0b, #d97706)',
                                        color: '#fff', textDecoration: 'none',
                                        boxShadow: '0 4px 20px rgba(245,158,11,0.45)',
                                        transition: 'all 0.2s ease',
                                    }}>🚀 Upgrade to Premium</Link>
                                ) : (
                                    <div style={{
                                        padding: '0.6rem 1.5rem', borderRadius: 99,
                                        background: 'rgba(20,184,166,0.15)',
                                        border: '1.5px solid rgba(20,184,166,0.4)',
                                        color: '#0d9488', fontWeight: 700, fontSize: '0.9rem',
                                    }}>✓ Active</div>
                                )}
                            </div>
                        </div>
                    </>
                )}
            </div>

            {/* PIN Modal */}
            {pinModal && (
                <div className="modal-overlay" onClick={() => setPinModal(null)}>
                    <div className="modal-box" onClick={(e) => e.stopPropagation()}>
                        <h2 className="display-sm" style={{ marginBottom: '0.5rem' }}>
                            {pinModal.mode === 'set' ? '🔒 Set Student PIN' : '🧒 Switch to Student View'}
                        </h2>
                        <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>
                            {pinModal.mode === 'set'
                                ? 'Set a 4-digit PIN that your child will use to log into their profile.'
                                : "Enter your child's 4-digit PIN to access their student view."}
                        </p>
                        {pinError && <div className="alert alert-error" style={{ marginBottom: '1rem' }}>{pinError}</div>}
                        <input
                            className="form-input"
                            type="password"
                            inputMode="numeric"
                            maxLength={4}
                            placeholder="4-digit PIN"
                            value={pinValue}
                            onChange={(e) => { if (/^\d{0,4}$/.test(e.target.value)) setPinValue(e.target.value) }}
                            autoFocus
                            style={{ fontSize: '1.5rem', letterSpacing: '0.5em', textAlign: 'center', marginBottom: '1rem' }}
                        />
                        <div className="flex gap-md">
                            <button className="btn btn-primary" style={{ flex: 1 }} onClick={handlePinAction} disabled={pinLoading}>
                                {pinLoading ? '…' : pinModal.mode === 'set' ? 'Save PIN' : 'Confirm'}
                            </button>
                            <button className="btn btn-ghost" onClick={() => setPinModal(null)}>Cancel</button>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}

function StudentCard({ student, colors, onSetPin, onSwitch, onAnalytics }) {
    return (
        <div style={{
            borderRadius: 20,
            background: colors.bg,
            backdropFilter: 'blur(12px)',
            border: `1.5px solid ${colors.border}`,
            padding: '1.5rem',
            boxShadow: `0 4px 24px ${colors.border}`,
            transition: 'transform 0.2s ease, box-shadow 0.2s ease',
        }}
            onMouseEnter={e => { e.currentTarget.style.transform = 'translateY(-3px)'; e.currentTarget.style.boxShadow = `0 8px 32px ${colors.border}` }}
            onMouseLeave={e => { e.currentTarget.style.transform = 'translateY(0)'; e.currentTarget.style.boxShadow = `0 4px 24px ${colors.border}` }}
        >
            {/* Student info */}
            <div style={{ display: 'flex', alignItems: 'center', gap: '1rem', marginBottom: '1.25rem' }}>
                <div style={{
                    width: 56, height: 56, borderRadius: '50%',
                    background: `linear-gradient(135deg, ${colors.accent}33, ${colors.accent}18)`,
                    border: `2.5px solid ${colors.accent}55`,
                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                    fontSize: '1.6rem',
                    boxShadow: `0 0 16px ${colors.accent}33`,
                }}>🧒</div>
                <div>
                    <p style={{ fontWeight: 800, fontSize: '1.1rem', margin: 0, color: 'var(--clr-text)', textTransform: 'capitalize' }}>
                        {student.first_name}
                    </p>
                    <p style={{ fontSize: '0.75rem', margin: '2px 0 0', color: colors.accent, fontWeight: 600 }}>
                        {student.has_pin ? '🔒 PIN set' : '⚠️ No PIN set'}
                    </p>
                </div>
            </div>

            {/* Action buttons */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: '0.6rem' }}>
                <button onClick={onSwitch} style={{
                    width: '100%', padding: '0.7rem', borderRadius: 12, border: 'none', cursor: 'pointer',
                    background: `linear-gradient(135deg, ${colors.accent}, ${colors.accent}cc)`,
                    color: '#fff', fontWeight: 700, fontSize: '0.88rem',
                    boxShadow: `0 4px 16px ${colors.accent}44`,
                    transition: 'all 0.2s ease',
                }}>👤 Switch to Student Profile</button>

                <div style={{ display: 'flex', gap: '0.6rem' }}>
                    <button onClick={onSetPin} style={{
                        flex: 1, padding: '0.6rem', borderRadius: 12, cursor: 'pointer',
                        background: 'var(--clr-surface)',
                        border: `1.5px solid ${colors.border}`,
                        color: colors.accent, fontWeight: 700, fontSize: '0.82rem',
                        transition: 'all 0.2s ease',
                    }}>
                        {student.has_pin ? '✏️ Change PIN' : '🔒 Set PIN'}
                    </button>
                    <button onClick={onAnalytics} style={{
                        flex: 1, padding: '0.6rem', borderRadius: 12, border: 'none', cursor: 'pointer',
                        background: 'var(--clr-surface)',
                        border: `1.5px solid ${colors.border}`,
                        color: colors.accent, fontWeight: 700, fontSize: '0.82rem',
                        transition: 'all 0.2s ease',
                    }}>📊 Analytics</button>
                </div>
            </div>
        </div>
    )
}

import { useState, useEffect } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'

export default function DashboardPage() {
    const { user, switchToStudent } = useAuth()
    const navigate = useNavigate()

    const [students, setStudents] = useState([])
    const [subscription, setSubscription] = useState(null)
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')

    // Add student form
    const [showAdd, setShowAdd] = useState(false)
    const [newName, setNewName] = useState('')
    const [addLoading, setAddLoading] = useState(false)

    // PIN modal state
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
        
        setAddLoading(true)
        setError('') 
        try {
            await api.post('/api/parents/students', { firstName: newName.trim() })
            setNewName('')
            setShowAdd(false)
            fetchData()
        } catch (e) {
            // FIXED: Removed the ?. syntax so Vite/Babel doesn't crash
            const resData = e.response?.data;
            const errMsg = (resData?.errors && resData.errors.length > 0 ? resData.errors.msg : resData?.message) || 'Failed to add student.';
            setError(errMsg);
        } finally {
            setAddLoading(false)
        }
    }

    const handlePinAction = async () => {
        if (!pinModal) return
        if (!/^\d{4}$/.test(pinValue)) return setPinError('PIN must be exactly 4 digits.')
        setPinLoading(true); setPinError('')
        try {
            if (pinModal.mode === 'set') {
                await api.post(`/api/parents/students/${pinModal.studentId}/set-pin`, { pin: pinValue })
                setPinModal(null); setPinValue('')
                fetchData()
            } else {
                const res = await api.post('/api/auth/student-login', { studentId: pinModal.studentId, pin: pinValue })
                switchToStudent(res.data.token)
                navigate(`/student/${pinModal.studentId}`)
            }
        } catch (e) {
            setPinError(e.response?.data?.message || 'Incorrect PIN.')
        } finally {
            setPinLoading(false)
        }
    }

    // FIX: Match the database column exactly! Check user object too just in case.
    const isPremium = subscription?.subscription_status === 'premium' || user?.subscription_status === 'premium';

    return (
        <div className="page-bg">
            <div className="orb orb-violet" style={{ opacity: 0.5 }} />
            <div className="orb orb-teal" style={{ opacity: 0.4 }} />
            <Navbar />

            <div className="container section" style={{ position: 'relative', zIndex: 1 }}>
                {/* Header */}
                <div className="flex justify-between items-center" style={{ marginBottom: '2rem', flexWrap: 'wrap', gap: '1rem' }}>
                    <div>
                        <h1 className="display-md">Parent Dashboard 👨‍👩‍👧</h1>
                        <p className="text-muted" style={{ marginTop: 4 }}>
                            Manage your children's 11+ preparation
                        </p>
                    </div>
                    <div className="flex items-center gap-md">
                        <span className={`badge ${isPremium ? 'badge-amber' : 'badge-violet'}`}>
                            {isPremium ? '⭐ Premium' : '🆓 Free Plan'}
                        </span>
                        {!isPremium && (
                            <Link to="/subscription" className="btn btn-amber btn-sm">Upgrade →</Link>
                        )}
                    </div>
                </div>

                {error && <div className="alert alert-error" style={{ marginBottom: '1.5rem' }}>{error}</div>}

                {loading ? <LoadingSpinner /> : (
                    <>
                        {/* Students grid */}
                        <div style={{ marginBottom: '2rem' }}>
                            <div className="flex justify-between items-center" style={{ marginBottom: '1rem' }}>
                                <h2 className="display-sm">Your Children</h2>
                                <button id="add-student-btn" className="btn btn-primary btn-sm" onClick={() => setShowAdd(true)}>
                                    + Add Child
                                </button>
                            </div>

                            {showAdd && (
                                <form onSubmit={handleAddStudent} className="glass" style={{ padding: '1rem', marginBottom: '1rem', display: 'flex', gap: '0.75rem', flexWrap: 'wrap' }}>
                                    <input
                                        id="new-student-name"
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
                                <div className="card text-center" style={{ padding: '3rem' }}>
                                    <span style={{ fontSize: '3rem' }}>🧒</span>
                                    <p className="text-muted" style={{ marginTop: '1rem' }}>No children added yet. Add your first child above.</p>
                                </div>
                            ) : (
                                <div className="grid-2">
                                    {students.map((s) => (
                                        <StudentCard
                                            key={s.id}
                                            student={s}
                                            onSetPin={() => { setPinModal({ studentId: s.id, mode: 'set' }); setPinValue(''); setPinError('') }}
                                            onSwitch={() => { setPinModal({ studentId: s.id, mode: 'switch' }); setPinValue(''); setPinError('') }}
                                            onAnalytics={() => navigate(`/analytics/${s.id}`)}
                                        />
                                    ))}
                                </div>
                            )}
                        </div>

                        {/* Subscription summary */}
                        <div className="card">
                            <h2 className="display-sm" style={{ marginBottom: '1rem' }}>Subscription</h2>
                            <div className="flex items-center justify-between flex-wrap gap-md">
                                <div>
                                    <p className="text-muted text-sm">Current Plan</p>
                                    <p style={{ fontWeight: 700, fontSize: '1.1rem' }}>
                                        {isPremium ? 'Premium Plan 👑' : 'Free Trial ⏳'}
                                    </p>
                                </div>
                                {!isPremium ? (
                                    <Link to="/subscription" className="btn btn-amber">Upgrade to Premium</Link>
                                ) : (
                                    <span className="badge badge-green" style={{ padding: '0.5rem 1rem', fontSize: '0.9rem' }}>Active ✓</span>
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
                                : 'Enter your child\'s 4-digit PIN to access their student view.'}
                        </p>
                        {pinError && <div className="alert alert-error" style={{ marginBottom: '1rem' }}>{pinError}</div>}
                        <input
                            id="pin-input"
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
                            <button id="pin-confirm" className="btn btn-primary" style={{ flex: 1 }} onClick={handlePinAction} disabled={pinLoading}>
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

function StudentCard({ student, onSetPin, onSwitch, onAnalytics }) {
    return (
        <div className="card">
            <div className="flex items-center gap-md" style={{ marginBottom: '1rem' }}>
                <div className="avatar-ring">
                    <div className="avatar">🧒</div>
                </div>
                <div>
                    <p style={{ fontWeight: 700 }}>{student.first_name}</p>
                    <p className="text-xs text-muted">
                        {student.has_pin ? '🔒 PIN set' : '⚠️ No PIN set'}
                    </p>
                </div>
            </div>

            <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem' }}>
                <button id={`switch-${student.id}`} className="btn btn-primary btn-sm" onClick={onSwitch}>
                    👤 Switch to Student Profile
                </button>
                <div className="flex gap-sm">
                    <button id={`setpin-${student.id}`} className="btn btn-outline btn-sm" style={{ flex: 1 }} onClick={onSetPin}>
                        {student.has_pin ? '✏️ Change PIN' : '🔒 Set PIN'}
                    </button>
                    <button id={`analytics-${student.id}`} className="btn btn-teal btn-sm" style={{ flex: 1 }} onClick={onAnalytics}>
                        📊 Analytics
                    </button>
                </div>
            </div>
        </div>
    )
}
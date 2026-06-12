import { useState, useEffect } from 'react'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'
import LoadingSpinner from './LoadingSpinner'
import { DashboardBackdrop } from './DashboardShell'

const PARENT_UNLOCK_KEY = 'parentDashboardUnlocked'

export default function ParentPinGate({ children }) {
    const { user } = useAuth()
    const [status, setStatus] = useState('loading') // loading | open | needPin
    const [students, setStudents] = useState([])
    const [studentId, setStudentId] = useState('')
    const [pinValue, setPinValue] = useState('')
    const [pinError, setPinError] = useState('')
    const [pinLoading, setPinLoading] = useState(false)

    useEffect(() => {
        if (!user || user.role !== 'parent') {
            setStatus('open')
            return
        }
        if (sessionStorage.getItem(PARENT_UNLOCK_KEY) === 'true') {
            setStatus('open')
            return
        }
        let cancelled = false
        ;(async () => {
            try {
                const res = await api.get('/api/parents/students')
                const list = res.data.students || res.data || []
                if (cancelled) return
                setStudents(list)
                const needPin = list.some((s) => s.has_pin)
                if (!needPin || list.length === 0) {
                    sessionStorage.setItem(PARENT_UNLOCK_KEY, 'true')
                    setStatus('open')
                } else {
                    const firstWith = list.find((s) => s.has_pin)
                    setStudentId(String(firstWith?.id))
                    setStatus('needPin')
                }
            } catch {
                if (!cancelled) setStatus('open')
            }
        })()
        return () => { cancelled = true }
    }, [user])

    const handleUnlock = async () => {
        if (!studentId) return
        if (!/^\d{4}$/.test(pinValue)) {
            setPinError('PIN must be exactly 4 digits.')
            return
        }
        setPinLoading(true)
        setPinError('')
        try {
            await api.post('/api/auth/verify-student-pin', {
                studentId: Number(studentId),
                pin: pinValue,
            })
            sessionStorage.setItem(PARENT_UNLOCK_KEY, 'true')
            setStatus('open')
        } catch (e) {
            setPinError(e.response?.data?.message || 'Incorrect PIN.')
        } finally {
            setPinLoading(false)
        }
    }

    if (user?.role !== 'parent') return children
    if (status === 'loading') {
        return (
            <div className="page-bg" style={{ minHeight: '60vh', display: 'flex', alignItems: 'center', justifyContent: 'center', position: 'relative' }}>
                <DashboardBackdrop />
                <div style={{ position: 'relative', zIndex: 1 }}>
                    <LoadingSpinner />
                </div>
            </div>
        )
    }
    if (status === 'open') return children

    const withPin = students.filter((s) => s.has_pin)

    return (
        <div className="page-bg" style={{ position: 'relative' }}>
            <DashboardBackdrop />
            <div className="container section" style={{ maxWidth: 440, margin: '0 auto', paddingTop: '3rem', position: 'relative', zIndex: 1 }}>
                <div className="card" style={{ padding: '2rem' }}>
                    <h1 className="display-sm" style={{ marginBottom: '0.5rem' }}>🔒 Parent area</h1>
                    <p className="text-muted text-sm" style={{ marginBottom: '1.5rem' }}>
                        Enter your child&apos;s 4-digit PIN to manage subscription, children, and analytics.
                    </p>
                    {withPin.length > 1 && (
                        <div className="form-group" style={{ marginBottom: '1rem' }}>
                            <label className="form-label">Child</label>
                            <select
                                className="form-input"
                                value={studentId}
                                onChange={(e) => setStudentId(e.target.value)}
                            >
                                {withPin.map((s) => (
                                    <option key={s.id} value={s.id}>{s.first_name}</option>
                                ))}
                            </select>
                        </div>
                    )}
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
                    <button
                        type="button"
                        className="btn btn-primary"
                        style={{ width: '100%' }}
                        onClick={handleUnlock}
                        disabled={pinLoading}
                    >
                        {pinLoading ? '…' : 'Unlock'}
                    </button>
                </div>
            </div>
        </div>
    )
}

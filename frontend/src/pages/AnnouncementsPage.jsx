import { useState, useEffect } from 'react'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'
import useUnreadAnnouncements from '../hooks/useUnreadAnnouncements'

const STATUS_OPTS = [
    { value: 'unexpired', label: 'Active' },
    { value: 'expired', label: 'Expired' },
    { value: 'all', label: 'All' },
]

const RANGE_OPTS = [
    { value: '7days', label: '7 days' },
    { value: '30days', label: '30 days' },
    { value: '3months', label: '3 months' },
    { value: '6months', label: '6 months' },
    { value: '12months', label: '12 months' },
    { value: 'all', label: 'All time' },
]

const PRIORITY_STYLE = {
    H: { bg: 'rgba(239,68,68,0.15)', color: '#ef4444', label: 'High' },
    M: { bg: 'rgba(245,158,11,0.15)', color: '#d97706', label: 'Medium' },
    L: { bg: 'rgba(136,135,128,0.15)', color: '#888780', label: 'Low' },
}

export default function AnnouncementsPage() {
    const { refresh: refreshUnread } = useUnreadAnnouncements(0)
    const [status, setStatus] = useState('unexpired')
    const [range, setRange] = useState('all')
    const [search, setSearch] = useState('')
    const [items, setItems] = useState([])
    const [loading, setLoading] = useState(true)
    const [expandedId, setExpandedId] = useState(null)
    const [error, setError] = useState('')

    const load = () => {
        setLoading(true)
        setError('')
        api.get('/api/announcements/my', { params: { status, range, search } })
            .then(r => setItems(r.data.announcements || []))
            .catch(() => setError('Could not load announcements.'))
            .finally(() => setLoading(false))
    }

    useEffect(() => { load() }, [status, range])

    const handleSearch = (e) => {
        e.preventDefault()
        load()
    }

    const markRead = async (id) => {
        await api.patch(`/api/announcements/${id}/read`)
        setItems(prev => prev.map(a => a.id === id ? { ...a, is_read: true } : a))
        refreshUnread()
    }

    const toggleExpand = async (item) => {
        if (expandedId === item.id) {
            setExpandedId(null)
            return
        }
        setExpandedId(item.id)
        if (!item.is_read) {
            try {
                const res = await api.get(`/api/announcements/${item.id}`)
                setItems(prev => prev.map(a => a.id === item.id ? res.data.announcement : a))
                refreshUnread()
            } catch { /* ignore */ }
        }
    }

    const unreadCount = items.filter(a => !a.is_read).length

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 900 }}>
                <DashboardHero
                    title="Announcements 📬"
                    subtitle="Platform updates and reminders for your account."
                    right={<span className="glass" style={{ padding: '4px 12px', borderRadius: 99, fontSize: '0.82rem' }}>{unreadCount} unread</span>}
                />

                <div className="card" style={{ marginBottom: '1.5rem', padding: '1.25rem' }}>
                    <form onSubmit={handleSearch}>
                        <div style={{ marginBottom: '1rem' }}>
                            <p className="text-xs text-muted" style={{ marginBottom: 6, fontWeight: 700 }}>Status</p>
                            <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                                {STATUS_OPTS.map(o => (
                                    <label key={o.value} className="flex items-center gap-sm" style={{ cursor: 'pointer', fontSize: '0.85rem' }}>
                                        <input type="radio" name="status" checked={status === o.value} onChange={() => setStatus(o.value)} />
                                        {o.label}
                                    </label>
                                ))}
                            </div>
                        </div>
                        <div style={{ marginBottom: '1rem' }}>
                            <p className="text-xs text-muted" style={{ marginBottom: 6, fontWeight: 700 }}>Date range</p>
                            <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                                {RANGE_OPTS.map(o => (
                                    <label key={o.value} className="flex items-center gap-sm" style={{ cursor: 'pointer', fontSize: '0.85rem' }}>
                                        <input type="radio" name="range" checked={range === o.value} onChange={() => setRange(o.value)} />
                                        {o.label}
                                    </label>
                                ))}
                            </div>
                        </div>
                        <div className="flex gap-sm" style={{ flexWrap: 'wrap' }}>
                            <input className="form-input" style={{ flex: 1, minWidth: 200 }} placeholder="Search title or content…" value={search} onChange={e => setSearch(e.target.value)} />
                            <button type="submit" className="btn btn-primary btn-sm">Search</button>
                        </div>
                    </form>
                </div>

                {error && <div className="alert alert-error">{error}</div>}
                {loading ? <LoadingSpinner /> : (
                    <div className="card" style={{ overflow: 'hidden', padding: 0 }}>
                        <div style={{ display: 'grid', gridTemplateColumns: '120px 1fr 100px 100px', gap: 8, padding: '0.75rem 1rem', background: 'var(--clr-surface-2)', fontSize: '0.75rem', fontWeight: 700, color: 'var(--clr-text-muted)' }}>
                            <span>Date</span><span>Title</span><span>Priority</span><span>Read</span>
                        </div>
                        {items.length === 0 ? (
                            <p className="text-muted text-sm" style={{ padding: '2rem', textAlign: 'center' }}>No announcements match your filters.</p>
                        ) : items.map(item => {
                            const pri = PRIORITY_STYLE[item.priority] || PRIORITY_STYLE.M
                            const isOpen = expandedId === item.id
                            return (
                                <div key={item.id} style={{ borderTop: '1px solid var(--clr-border)' }}>
                                    <div
                                        role="button"
                                        tabIndex={0}
                                        onClick={() => toggleExpand(item)}
                                        onKeyDown={e => { if (e.key === 'Enter') toggleExpand(item) }}
                                        style={{
                                            display: 'grid', gridTemplateColumns: '120px 1fr 100px 100px', gap: 8,
                                            padding: '0.85rem 1rem', cursor: 'pointer', alignItems: 'center',
                                            background: isOpen ? 'var(--clr-surface-2)' : 'transparent',
                                        }}
                                    >
                                        <span className="text-xs text-muted">
                                            {new Date(item.created_at).toLocaleDateString('en-GB')}
                                        </span>
                                        <span style={{ fontWeight: item.is_read ? 500 : 800, color: 'var(--clr-text)' }}>
                                            {!item.is_read && '✉️ '}{item.title}
                                        </span>
                                        <span style={{ fontSize: '0.72rem', padding: '2px 8px', borderRadius: 8, background: pri.bg, color: pri.color, fontWeight: 700, width: 'fit-content' }}>
                                            {pri.label}
                                        </span>
                                        <span>
                                            {!item.is_read ? (
                                                <button type="button" className="btn btn-ghost btn-sm" onClick={e => { e.stopPropagation(); markRead(item.id) }}>Mark read</button>
                                            ) : <span className="text-xs text-muted">✓ Read</span>}
                                        </span>
                                    </div>
                                    {isOpen && (
                                        <div style={{ padding: '0 1rem 1rem 1rem', borderTop: '1px dashed var(--clr-border)' }}>
                                            <p style={{ fontSize: '0.9rem', lineHeight: 1.6, color: 'var(--clr-text-muted)', whiteSpace: 'pre-wrap' }}>{item.content}</p>
                                            {item.expires_at && (
                                                <p className="text-xs text-muted" style={{ marginTop: 8 }}>Expires {new Date(item.expires_at).toLocaleString('en-GB')}</p>
                                            )}
                                        </div>
                                    )}
                                </div>
                            )
                        })}
                    </div>
                )}
            </div>
        </div>
    )
}

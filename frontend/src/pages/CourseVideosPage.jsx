import { useState, useEffect } from 'react'
import { useParams } from 'react-router-dom'
import api from '../api/api'
import Navbar from '../components/Navbar'
import LoadingSpinner from '../components/LoadingSpinner'
import { DashboardBackdrop, DashboardHero } from '../components/DashboardShell'

function fmtDuration(sec) {
    if (!sec) return '—'
    const m = Math.floor(sec / 60)
    return m ? `${m}m` : `${sec}s`
}

export default function CourseVideosPage() {
    const { studentId } = useParams()

    const [subjects, setSubjects] = useState([])
    const [topics, setTopics] = useState([])
    const [subtopics, setSubtopics] = useState([])
    const [filters, setFilters] = useState({
        subject_id: '', topic_id: '', subtopic_id: '', video_type: 'all', name: '',
    })
    const [videos, setVideos] = useState([])
    const [total, setTotal] = useState(0)
    const [watchedCount, setWatchedCount] = useState(0)
    const [page, setPage] = useState(1)
    const [loading, setLoading] = useState(false)
    const [error, setError] = useState('')
    const [player, setPlayer] = useState(null)

    useEffect(() => {
        api.get('/api/sessions/subjects').then(r => setSubjects(r.data.subjects || r.data || []))
    }, [])

    useEffect(() => {
        if (!filters.subject_id) { setTopics([]); return }
        api.get(`/api/sessions/subjects/${filters.subject_id}/topics`)
            .then(r => setTopics(r.data.topics || r.data || []))
    }, [filters.subject_id])

    useEffect(() => {
        if (!filters.topic_id) { setSubtopics([]); return }
        api.get(`/api/sessions/topics/${filters.topic_id}/subtopics`)
            .then(r => setSubtopics(r.data.subtopics || r.data || []))
    }, [filters.topic_id])

    const search = (p = 1) => {
        setLoading(true)
        setError('')
        const params = { ...filters, page: p, limit: 25, student_id: studentId }
        Object.keys(params).forEach(k => { if (!params[k] || params[k] === 'all') delete params[k] })
        api.get('/api/videos', { params })
            .then(r => {
                setVideos(r.data.videos || [])
                setTotal(r.data.total || 0)
                setWatchedCount(r.data.watched_count ?? 0)
                setPage(p)
            })
            .catch(() => setError('Could not load videos.'))
            .finally(() => setLoading(false))
    }

    useEffect(() => { search(1) }, [studentId])

    const clearFilters = () => {
        setFilters({ subject_id: '', topic_id: '', subtopic_id: '', video_type: 'all', name: '' })
        setTopics([]); setSubtopics([])
    }

    const openVideo = async (video) => {
        setPlayer(video)
        try {
            await api.post(`/api/videos/${video.id}/view`, { student_id: Number(studentId) })
            search(page)
        } catch { /* ignore */ }
    }

    const exportCsv = () => {
        const params = new URLSearchParams(filters)
        Object.keys(filters).forEach(k => { if (!filters[k] || filters[k] === 'all') params.delete(k) })
        window.open(`${import.meta.env.VITE_API_URL || 'http://localhost:5000'}/api/videos/export/csv?${params}`, '_blank')
    }

    return (
        <div className="page-bg">
            <DashboardBackdrop />
            <Navbar />
            <div className="container section" style={{ position: 'relative', zIndex: 1, maxWidth: 1100 }}>
                <DashboardHero title="Course videos 🎬" subtitle="Topic lessons and revision clips for your subjects." />

                <div className="card" style={{ marginBottom: '1.5rem', padding: '1.25rem' }}>
                    <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(160px, 1fr))', gap: '0.75rem', marginBottom: '1rem' }}>
                        <select className="form-input" value={filters.subject_id} onChange={e => setFilters(f => ({ ...f, subject_id: e.target.value, topic_id: '', subtopic_id: '' }))}>
                            <option value="">All subjects</option>
                            {subjects.map(s => <option key={s.id} value={s.id}>{s.name}</option>)}
                        </select>
                        <select className="form-input" value={filters.topic_id} onChange={e => setFilters(f => ({ ...f, topic_id: e.target.value, subtopic_id: '' }))} disabled={!filters.subject_id}>
                            <option value="">All topics</option>
                            {topics.map(t => <option key={t.id} value={t.id}>{t.name}</option>)}
                        </select>
                        <select className="form-input" value={filters.subtopic_id} onChange={e => setFilters(f => ({ ...f, subtopic_id: e.target.value }))} disabled={!filters.topic_id}>
                            <option value="">All subtopics</option>
                            {subtopics.map(st => <option key={st.id} value={st.id}>{st.name}</option>)}
                        </select>
                        <select className="form-input" value={filters.video_type} onChange={e => setFilters(f => ({ ...f, video_type: e.target.value }))}>
                            <option value="all">All types</option>
                            <option value="Topic">Topic</option>
                        </select>
                        <input className="form-input" placeholder="Video name…" value={filters.name} onChange={e => setFilters(f => ({ ...f, name: e.target.value }))} />
                    </div>
                    <div className="flex gap-sm">
                        <button type="button" className="btn btn-primary btn-sm" onClick={() => search(1)}>Search</button>
                        <button type="button" className="btn btn-ghost btn-sm" onClick={() => { clearFilters(); search(1) }}>Clear</button>
                        <button type="button" className="btn btn-outline btn-sm" onClick={exportCsv}>CSV</button>
                    </div>
                </div>

                {error && <div className="alert alert-error">{error}</div>}
                <p className="text-sm text-muted" style={{ marginBottom: '1rem' }}>Videos watched: {watchedCount} · {total} total</p>

                {loading ? <LoadingSpinner /> : (
                    <div className="card" style={{ overflow: 'auto' }}>
                        <table style={{ width: '100%', borderCollapse: 'collapse', fontSize: '0.85rem' }}>
                            <thead>
                                <tr style={{ textAlign: 'left', color: 'var(--clr-text-muted)', borderBottom: '1px solid var(--clr-border)' }}>
                                    <th style={{ padding: '0.75rem' }}>Title</th>
                                    <th>Type</th><th>Subject</th><th>Topic</th><th>Duration</th><th>Last viewed</th><th></th>
                                </tr>
                            </thead>
                            <tbody>
                                {videos.map(v => (
                                    <tr key={v.id} style={{ borderBottom: '1px solid var(--clr-border)' }}>
                                        <td style={{ padding: '0.75rem', fontWeight: 600 }}>{v.title}</td>
                                        <td>{v.video_type}</td>
                                        <td>{v.subject_name || '—'}</td>
                                        <td>{v.topic_name || '—'}</td>
                                        <td>{fmtDuration(v.duration_seconds)}</td>
                                        <td className="text-xs text-muted">
                                            {v.last_viewed_at ? new Date(v.last_viewed_at).toLocaleDateString('en-GB') : '—'}
                                        </td>
                                        <td>
                                            <button type="button" className="btn btn-primary btn-sm" onClick={() => openVideo(v)}>▶</button>
                                        </td>
                                    </tr>
                                ))}
                            </tbody>
                        </table>
                    </div>
                )}

                {player && (
                    <div className="modal-overlay" onClick={() => setPlayer(null)}>
                        <div className="modal-box" style={{ maxWidth: 720, width: '95%' }} onClick={e => e.stopPropagation()}>
                            <h2 className="display-sm" style={{ marginBottom: '1rem' }}>{player.title}</h2>
                            <video controls autoPlay style={{ width: '100%', borderRadius: 12, background: '#000' }} src={player.video_url} />
                            <button type="button" className="btn btn-ghost" style={{ marginTop: '1rem' }} onClick={() => setPlayer(null)}>Close</button>
                        </div>
                    </div>
                )}
            </div>
        </div>
    )
}

import { useState, useEffect, useCallback } from 'react'
import api from '../api/api'
import { useAuth } from '../context/AuthContext'

export default function useUnreadAnnouncements(pollMs = 60000) {
    const { token } = useAuth()
    const [count, setCount] = useState(0)

    const refresh = useCallback(async () => {
        if (!token) { setCount(0); return }
        try {
            const res = await api.get('/api/announcements/unread-count')
            setCount(res.data.count || 0)
        } catch {
            /* ignore */
        }
    }, [token])

    useEffect(() => {
        refresh()
        if (!token) return undefined
        const id = setInterval(refresh, pollMs)
        const onFocus = () => refresh()
        window.addEventListener('focus', onFocus)
        return () => {
            clearInterval(id)
            window.removeEventListener('focus', onFocus)
        }
    }, [refresh, pollMs, token])

    return { count, refresh }
}

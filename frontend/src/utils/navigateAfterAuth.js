import { jwtDecode } from 'jwt-decode'
import api from '../api/api'

/**
 * After login or email verification, send parents to the first child's student home
 * when they have at least one student; otherwise the parent dashboard (e.g. add a child).
 */
export async function navigateAfterAuth(navigate, token) {
    try {
        const payload = jwtDecode(token)
        if (payload.role === 'student' && payload.studentId) {
            navigate(`/student/${payload.studentId}`, { replace: true })
            return
        }
        if (payload.role !== 'parent') {
            navigate('/dashboard', { replace: true })
            return
        }
        const st = await api.get('/api/parents/students')
        const students = st.data.students || st.data || []
        if (students.length > 0) {
            navigate(`/student/${students[0].id}`, { replace: true })
        } else {
            navigate('/dashboard', { replace: true })
        }
    } catch {
        navigate('/dashboard', { replace: true })
    }
}

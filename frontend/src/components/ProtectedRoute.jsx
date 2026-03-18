import { Navigate } from 'react-router-dom'
import { useAuth } from '../context/AuthContext'
import LoadingSpinner from './LoadingSpinner'

export default function ProtectedRoute({ children, allowedRoles }) {
    const { token, user } = useAuth()

    if (!token) return <Navigate to="/login" replace />

    if (allowedRoles && user && !allowedRoles.includes(user.role)) {
        // Student trying to access parent route → redirect to their home
        if (user.role === 'student') return <Navigate to={`/student/${user.studentId}`} replace />
        return <Navigate to="/dashboard" replace />
    }

    return children
}

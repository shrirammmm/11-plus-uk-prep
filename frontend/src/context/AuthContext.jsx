import { createContext, useContext, useState, useCallback } from 'react'
import { jwtDecode } from 'jwt-decode'

const AuthContext = createContext(null)

export function AuthProvider({ children }) {
    const [token, setToken] = useState(() => localStorage.getItem('token') || null)
    const [parentToken, setParentToken] = useState(
        () => localStorage.getItem('parentToken') || null
    )

    const user = (() => {
        try { return token ? jwtDecode(token) : null }
        catch { return null }
    })()

    const login = useCallback((newToken) => {
        localStorage.setItem('token', newToken)
        localStorage.removeItem('parentToken')
        setToken(newToken)
        setParentToken(null)
    }, [])

    // Called when Parent switches to a student profile
    const switchToStudent = useCallback((studentToken) => {
        setParentToken(token)
        localStorage.setItem('parentToken', token)      // persist parent token
        localStorage.setItem('token', studentToken)
        setToken(studentToken)
    }, [token])

    // Called when parent switches back from a student profile
    const switchToParent = useCallback(() => {
        if (!parentToken) return
        localStorage.setItem('token', parentToken)
        localStorage.removeItem('parentToken')          // clean up
        setToken(parentToken)
        setParentToken(null)
    }, [parentToken])

    const logout = useCallback(() => {
        localStorage.removeItem('token')
        localStorage.removeItem('parentToken')          // clean up
        sessionStorage.removeItem('parentDashboardUnlocked')
        setToken(null)
        setParentToken(null)
    }, [])

    return (
        <AuthContext.Provider value={{ token, user, parentToken, login, logout, switchToStudent, switchToParent }}>
            {children}
        </AuthContext.Provider>
    )
}

export const useAuth = () => useContext(AuthContext)
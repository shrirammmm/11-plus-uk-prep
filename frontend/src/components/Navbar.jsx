import { useState, useEffect } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../context/AuthContext'

export default function Navbar() {
    const { user, logout, parentToken, switchToParent } = useAuth()
    const navigate = useNavigate()

    const [isLightMode, setIsLightMode] = useState(false);

    // Check if they already picked light mode before
    useEffect(() => {
        const savedTheme = localStorage.getItem('theme');
        if (savedTheme === 'light') {
            setIsLightMode(true);
            document.documentElement.setAttribute('data-theme', 'light');
        }
    }, []);

    // Flips the switch
    const toggleTheme = () => {
        if (isLightMode) {
            document.documentElement.removeAttribute('data-theme');
            localStorage.setItem('theme', 'dark');
            setIsLightMode(false);
        } else {
            document.documentElement.setAttribute('data-theme', 'light');
            localStorage.setItem('theme', 'light');
            setIsLightMode(true);
        }
    };

    const handleLogout = () => {
        logout()
        navigate('/login')
    }

    return (
        <nav className="navbar">
            <Link to="/" className="flex items-center gap-sm" style={{ textDecoration: 'none' }}>
                <span style={{ fontSize: '1.4rem' }}>🎓</span>
                <span className="display-sm gradient-text">11+ Prep</span>
            </Link>

            <div className="flex items-center gap-md">
                
                {/* ☀️/🌙 THEME TOGGLE BUTTON */}
                <button 
                    onClick={toggleTheme} 
                    className="btn btn-ghost btn-sm"
                    style={{ fontSize: '1.2rem', padding: '0.4rem', border: 'none', background: 'transparent' }}
                    title="Toggle Theme"
                >
                    {isLightMode ? '🌙' : '☀️'}
                </button>

                {user ? (
                    <>
                        {user.role === 'student' && parentToken && (
                            <button
                                className="btn btn-outline btn-sm"
                                onClick={() => { switchToParent(); navigate('/dashboard') }}
                            >
                                ← Back to Parent View
                            </button>
                        )}
                        {user.role === 'parent' && (
                            <>
                                <Link to="/dashboard" className="btn btn-ghost btn-sm">Dashboard</Link>
                                <Link to="/subscription" className="btn btn-ghost btn-sm">Subscription</Link>
                            </>
                        )}
                        <div className="flex items-center gap-sm">
                            <div className="avatar-ring">
                                <div className="avatar" style={{ width: 36, height: 36, fontSize: '1rem' }}>
                                    {user.role === 'parent' ? '👤' : '🧒'}
                                </div>
                            </div>
                            <button className="btn btn-ghost btn-sm" onClick={handleLogout}>Logout</button>
                        </div>
                    </>
                ) : (
                    <>
                        <Link to="/login" className="btn btn-ghost btn-sm">Login</Link>
                        <Link to="/register" className="btn btn-primary btn-sm">Get Started</Link>
                    </>
                )}
            </div>
        </nav>
    )
}
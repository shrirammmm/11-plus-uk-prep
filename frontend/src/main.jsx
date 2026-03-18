import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App.jsx'
import './index.css'

// Apply saved theme BEFORE React renders — prevents flash/black page
const saved = localStorage.getItem('theme')
if (saved === 'light') {
    document.documentElement.setAttribute('data-theme', 'light')
} else {
    document.documentElement.removeAttribute('data-theme')
}

ReactDOM.createRoot(document.getElementById('root')).render(
    <React.StrictMode>
        <App />
    </React.StrictMode>,
)

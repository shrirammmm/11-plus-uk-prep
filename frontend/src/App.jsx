import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import { AuthProvider } from './context/AuthContext'
import ProtectedRoute from './components/ProtectedRoute'

// Pages
import LoginPage from './pages/LoginPage'
import RegisterPage from './pages/RegisterPage'
import DashboardPage from './pages/DashboardPage'
import AnalyticsPage from './pages/AnalyticsPage'
import SubscriptionPage from './pages/SubscriptionPage'
import StudentHomePage from './pages/StudentHomePage'
import TestPage from './pages/TestPage'
import ResultsPage from './pages/ResultsPage'

export default function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <Routes>
          {/* Public */}
          <Route path="/login" element={<LoginPage />} />
          <Route path="/register" element={<RegisterPage />} />

          {/* Parent-only */}
          <Route path="/dashboard" element={
            <ProtectedRoute allowedRoles={['parent']}>
              <DashboardPage />
            </ProtectedRoute>
          } />
          <Route path="/analytics/:studentId" element={
            <ProtectedRoute allowedRoles={['parent']}>
              <AnalyticsPage />
            </ProtectedRoute>
          } />
          <Route path="/subscription" element={
            <ProtectedRoute allowedRoles={['parent']}>
              <SubscriptionPage />
            </ProtectedRoute>
          } />

          {/* Student (and parent allowed to view) */}
          <Route path="/student/:studentId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <StudentHomePage />
            </ProtectedRoute>
          } />
          <Route path="/test/:sessionId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <TestPage />
            </ProtectedRoute>
          } />
          <Route path="/results/:sessionId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <ResultsPage />
            </ProtectedRoute>
          } />

          {/* Default redirect */}
          <Route path="/" element={<Navigate to="/login" replace />} />
          <Route path="*" element={<Navigate to="/login" replace />} />
        </Routes>
      </BrowserRouter>
    </AuthProvider>
  )
}

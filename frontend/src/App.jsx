import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import { AuthProvider } from './context/AuthContext'
import ProtectedRoute from './components/ProtectedRoute'
import ParentPinGate from './components/ParentPinGate'

// Pages
import LoginPage          from './pages/LoginPage'
import RegisterPage       from './pages/RegisterPage'
import VerifyEmailPage    from './pages/VerifyEmailPage'
import ForgotPasswordPage from './pages/ForgotPasswordPage'
import ResetPasswordPage  from './pages/ResetPasswordPage'
import DashboardPage      from './pages/DashboardPage'
import AnalyticsPage      from './pages/AnalyticsPage'
import SubscriptionPage   from './pages/SubscriptionPage'
import StudentHomePage    from './pages/StudentHomePage'
import TestPage           from './pages/TestPage'
import ResultsPage        from './pages/ResultsPage'
import MindmapPage         from './pages/MindmapPage'
import AnnouncementsPage   from './pages/AnnouncementsPage'
import AssignmentsPage     from './pages/AssignmentsPage'
import CourseVideosPage    from './pages/CourseVideosPage'
import TestScoresPage      from './pages/TestScoresPage'

export default function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <Routes>

          {/* ── Public ── */}
          <Route path="/login"           element={<LoginPage />} />
          <Route path="/register"        element={<RegisterPage />} />
          <Route path="/verify-email"    element={<VerifyEmailPage />} />
          <Route path="/forgot-password" element={<ForgotPasswordPage />} />
          <Route path="/reset-password"  element={<ResetPasswordPage />} />

          {/* ── Parent-only ── */}
          <Route path="/dashboard" element={
            <ProtectedRoute allowedRoles={['parent']}>
              <ParentPinGate>
                <DashboardPage />
              </ParentPinGate>
            </ProtectedRoute>
          } />
          <Route path="/analytics/:studentId" element={
            <ProtectedRoute allowedRoles={['parent']}>
              <ParentPinGate>
                <AnalyticsPage />
              </ParentPinGate>
            </ProtectedRoute>
          } />
          <Route path="/subscription" element={
            <ProtectedRoute allowedRoles={['parent']}>
              <ParentPinGate>
                <SubscriptionPage />
              </ParentPinGate>
            </ProtectedRoute>
          } />

          {/* ── Student (and parent allowed to view) ── */}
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
          <Route path="/mindmap/:studentId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <MindmapPage />
            </ProtectedRoute>
          } />
          <Route path="/announcements" element={
            <ProtectedRoute allowedRoles={['student', 'parent', 'admin']}>
              <AnnouncementsPage />
            </ProtectedRoute>
          } />
          <Route path="/assignments/:studentId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <AssignmentsPage />
            </ProtectedRoute>
          } />
          <Route path="/videos/:studentId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <CourseVideosPage />
            </ProtectedRoute>
          } />
          <Route path="/scores/:studentId" element={
            <ProtectedRoute allowedRoles={['student', 'parent']}>
              <TestScoresPage />
            </ProtectedRoute>
          } />

          {/* ── Default ── */}
          <Route path="/"  element={<Navigate to="/login" replace />} />
          <Route path="*"  element={<Navigate to="/login" replace />} />

        </Routes>
      </BrowserRouter>
    </AuthProvider>
  )
}

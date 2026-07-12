require('dotenv').config();
const express    = require('express');
const helmet     = require('helmet');
const cors       = require('cors');

// Route imports
const authRoutes      = require('./routes/auth.routes');
const parentRoutes    = require('./routes/parent.routes');
const testRoutes      = require('./routes/test.routes');
const answerRoutes    = require('./routes/answer.routes');
const analyticsRoutes = require('./routes/analytics.routes');
const stripeRoutes    = require('./routes/stripe.routes');
const historyRoutes   = require('./routes/history.routes');
const announcementRoutes = require('./routes/announcement.routes');
const assignmentRoutes   = require('./routes/assignment.routes');
const videoRoutes        = require('./routes/video.routes');

const app  = express();
const PORT = process.env.PORT || 5000;

// ── Security headers
app.use(helmet());

// ── CORS
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5173',
  credentials: true,
}));

// ── Stripe webhook needs raw body — mount BEFORE express.json()
app.use('/api/webhooks/stripe', express.raw({ type: 'application/json' }));

// ── JSON body parser for all other routes
app.use(express.json());

// ── Health check
app.get('/api/health', (_req, res) => res.json({ status: 'ok', timestamp: new Date().toISOString() }));

// ── Routes
app.use('/api/auth',       authRoutes);
app.use('/api/parents',    parentRoutes);
app.use('/api/sessions',   testRoutes);
app.use('/api/sessions',   answerRoutes);
app.use('/api/analytics',  analyticsRoutes);
app.use('/api',            stripeRoutes);
app.use('/api/history',    historyRoutes);
app.use('/api/announcements', announcementRoutes);
app.use('/api/assignments',   assignmentRoutes);
app.use('/api/videos',        videoRoutes);

// ── 404
app.use((_req, res) => res.status(404).json({ error: 'Route not found' }));

// ── Global error handler
// eslint-disable-next-line no-unused-vars
app.use((err, _req, res, _next) => {
  console.error(err.stack);
  res.status(err.status || 500).json({ error: err.message || 'Internal server error' });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT} [${process.env.NODE_ENV}]`);
});

// ── Weekly report cron job (Sunday 18:00 GMT)
// Only start in production or if explicitly enabled in dev
if (process.env.NODE_ENV === 'production' || process.env.ENABLE_CRON === 'true') {
  require('./jobs/weeklyReport.job');
  console.log('📅 Weekly report cron job started');
}

// ── DB connection check
const db = require('./db');
db.query('SELECT NOW()')
  .then(() => console.log('🚀 DB connected successfully'))
  .catch(err => console.error('❌ DB ERROR:', err.message));

module.exports = app;

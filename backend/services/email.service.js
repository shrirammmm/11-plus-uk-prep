// backend/services/email.service.js
// Handles all outbound email: verification, password reset, weekly reports
// Uses Nodemailer + Gmail App Password

const nodemailer = require('nodemailer')

// ── Transporter ──────────────────────────────────────────────────────────────
function createTransporter() {
    return nodemailer.createTransport({
        service: 'gmail',
        auth: {
            user: process.env.EMAIL_FROM,        // your Gmail address
            pass: process.env.EMAIL_APP_PASSWORD, // Gmail App Password (not your real password)
        },
    })
}

const APP_NAME = '11+ Prep Academy'
const APP_URL  = process.env.FRONTEND_URL || 'http://localhost:5173'

// ── Shared styles ─────────────────────────────────────────────────────────────
const BASE_STYLE = `
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f0f4ff;
    margin: 0; padding: 0;
`
const CARD_STYLE = `
    max-width: 580px; margin: 32px auto; background: #fff;
    border-radius: 16px; overflow: hidden;
    box-shadow: 0 4px 24px rgba(0,0,0,0.08);
`
const HEADER_STYLE = `
    background: linear-gradient(135deg, #7c3aed, #06b6d4);
    padding: 32px 40px; text-align: center;
`
const BODY_STYLE = `padding: 36px 40px;`
const FOOTER_STYLE = `
    background: #f8fafc; padding: 20px 40px;
    text-align: center; font-size: 12px; color: #94a3b8;
    border-top: 1px solid #e2e8f0;
`
const BTN_STYLE = `
    display: inline-block; background: linear-gradient(135deg, #7c3aed, #5b21b6);
    color: #fff !important; text-decoration: none; padding: 14px 36px;
    border-radius: 99px; font-weight: 700; font-size: 16px;
    margin: 24px 0; letter-spacing: 0.02em;
`

// ── 1. Email Verification ─────────────────────────────────────────────────────
exports.sendVerificationEmail = async ({ to, name, token }) => {
    const verifyUrl = `${APP_URL}/verify-email?token=${token}`
    const transporter = createTransporter()

    const html = `
    <body style="${BASE_STYLE}">
      <div style="${CARD_STYLE}">
        <div style="${HEADER_STYLE}">
          <div style="font-size:48px;margin-bottom:8px;">🎓</div>
          <h1 style="color:#fff;font-size:24px;margin:0;font-weight:800;">
            Welcome to ${APP_NAME}!
          </h1>
        </div>
        <div style="${BODY_STYLE}">
          <h2 style="color:#1e1b4b;font-size:20px;margin:0 0 12px;">
            Hi${name ? ` ${name}` : ''}! Please verify your email 👋
          </h2>
          <p style="color:#475569;line-height:1.7;margin:0 0 8px;">
            You're almost ready to start your child's 11+ preparation journey.
            Just click the button below to verify your email address.
          </p>
          <p style="color:#475569;line-height:1.7;margin:0 0 24px;">
            This link expires in <strong>24 hours</strong>.
          </p>
          <div style="text-align:center;">
            <a href="${verifyUrl}" style="${BTN_STYLE}">
              ✅ Verify My Email
            </a>
          </div>
          <p style="color:#94a3b8;font-size:13px;margin:16px 0 0;">
            Or copy this link into your browser:<br/>
            <a href="${verifyUrl}" style="color:#7c3aed;word-break:break-all;">${verifyUrl}</a>
          </p>
          <hr style="border:none;border-top:1px solid #e2e8f0;margin:28px 0;" />
          <p style="color:#94a3b8;font-size:13px;margin:0;">
            If you didn't create an account, you can safely ignore this email.
          </p>
        </div>
        <div style="${FOOTER_STYLE}">
          © ${new Date().getFullYear()} ${APP_NAME} · Helping children succeed in the 11+
        </div>
      </div>
    </body>`

    await transporter.sendMail({
        from: `"${APP_NAME}" <${process.env.EMAIL_FROM}>`,
        to,
        subject: `✅ Verify your email — ${APP_NAME}`,
        html,
    })
}

// ── 2. Forgot Password / Reset ────────────────────────────────────────────────
exports.sendPasswordResetEmail = async ({ to, token }) => {
    const resetUrl = `${APP_URL}/reset-password?token=${token}`
    const transporter = createTransporter()

    const html = `
    <body style="${BASE_STYLE}">
      <div style="${CARD_STYLE}">
        <div style="${HEADER_STYLE}">
          <div style="font-size:48px;margin-bottom:8px;">🔑</div>
          <h1 style="color:#fff;font-size:24px;margin:0;font-weight:800;">
            Reset Your Password
          </h1>
        </div>
        <div style="${BODY_STYLE}">
          <h2 style="color:#1e1b4b;font-size:20px;margin:0 0 12px;">
            Password reset requested
          </h2>
          <p style="color:#475569;line-height:1.7;margin:0 0 8px;">
            We received a request to reset your ${APP_NAME} password.
            Click the button below to choose a new password.
          </p>
          <p style="color:#475569;line-height:1.7;margin:0 0 24px;">
            This link expires in <strong>1 hour</strong>. If you didn't request this, you can safely ignore this email.
          </p>
          <div style="text-align:center;">
            <a href="${resetUrl}" style="${BTN_STYLE}">
              🔑 Reset My Password
            </a>
          </div>
          <p style="color:#94a3b8;font-size:13px;margin:16px 0 0;">
            Or copy this link:<br/>
            <a href="${resetUrl}" style="color:#7c3aed;word-break:break-all;">${resetUrl}</a>
          </p>
          <hr style="border:none;border-top:1px solid #e2e8f0;margin:28px 0;" />
          <div style="background:#fef9c3;border:1px solid #fde047;border-radius:8px;padding:14px 16px;">
            <p style="color:#713f12;font-size:13px;margin:0;">
              ⚠️ For your security, this link can only be used once and expires in 1 hour.
              Never share this link with anyone.
            </p>
          </div>
        </div>
        <div style="${FOOTER_STYLE}">
          © ${new Date().getFullYear()} ${APP_NAME}
        </div>
      </div>
    </body>`

    await transporter.sendMail({
        from: `"${APP_NAME}" <${process.env.EMAIL_FROM}>`,
        to,
        subject: `🔑 Reset your password — ${APP_NAME}`,
        html,
    })
}

// ── 3. Weekly Progress Report ─────────────────────────────────────────────────
exports.sendWeeklyReport = async ({ to, parentName, students }) => {
    // students = array of { name, sessions, avgScore, prevAvgScore, streak, weakTopics, badges }
    const transporter = createTransporter()

    const studentBlocks = students.map(s => {
        const scoreDiff  = s.avgScore - (s.prevAvgScore || 0)
        const scoreArrow = scoreDiff > 0 ? `<span style="color:#16a34a;">▲ +${scoreDiff}%</span>`
                         : scoreDiff < 0 ? `<span style="color:#dc2626;">▼ ${scoreDiff}%</span>`
                         : `<span style="color:#64748b;">→ No change</span>`

        const weakList = s.weakTopics?.length > 0
            ? s.weakTopics.slice(0, 3).map(t =>
                `<li style="color:#475569;padding:4px 0;">${t.topic_name} — <strong style="color:#dc2626;">${Math.round(t.accuracy_percentage)}%</strong></li>`
              ).join('')
            : `<li style="color:#16a34a;">All topics looking good! 🌟</li>`

        const badgeList = s.badges?.length > 0
            ? s.badges.map(b => `<span style="display:inline-block;background:#f3f4f6;border-radius:99px;padding:3px 10px;font-size:12px;margin:2px;">${b}</span>`).join('')
            : `<span style="color:#94a3b8;font-size:13px;">No new badges this week</span>`

        const streakColor = s.streak >= 7 ? '#16a34a' : s.streak >= 3 ? '#d97706' : '#64748b'

        return `
        <div style="background:#f8fafc;border-radius:12px;padding:24px;margin-bottom:20px;border:1px solid #e2e8f0;">
          <div style="display:flex;align-items:center;gap:12px;margin-bottom:16px;">
            <div style="width:44px;height:44px;border-radius:50%;background:linear-gradient(135deg,#7c3aed,#06b6d4);display:flex;align-items:center;justify-content:center;font-size:20px;">🎒</div>
            <div>
              <h3 style="color:#1e1b4b;margin:0;font-size:18px;">${s.name}</h3>
              <span style="color:${streakColor};font-size:13px;font-weight:600;">🔥 ${s.streak}-day streak</span>
            </div>
          </div>

          <!-- Stats row -->
          <table style="width:100%;border-collapse:collapse;margin-bottom:16px;">
            <tr>
              <td style="text-align:center;padding:12px;background:#fff;border-radius:8px;border:1px solid #e2e8f0;">
                <div style="font-size:22px;font-weight:800;color:#7c3aed;">${s.sessions}</div>
                <div style="font-size:12px;color:#64748b;">Sessions</div>
              </td>
              <td style="width:8px;"></td>
              <td style="text-align:center;padding:12px;background:#fff;border-radius:8px;border:1px solid #e2e8f0;">
                <div style="font-size:22px;font-weight:800;color:#0891b2;">${Math.round(s.avgScore)}%</div>
                <div style="font-size:12px;color:#64748b;">Avg Score</div>
              </td>
              <td style="width:8px;"></td>
              <td style="text-align:center;padding:12px;background:#fff;border-radius:8px;border:1px solid #e2e8f0;">
                <div style="font-size:16px;font-weight:700;">${scoreArrow}</div>
                <div style="font-size:12px;color:#64748b;">vs Last Week</div>
              </td>
            </tr>
          </table>

          <!-- Weak topics -->
          <div style="margin-bottom:14px;">
            <h4 style="color:#1e1b4b;font-size:14px;margin:0 0 8px;">⚠️ Topics Needing Attention</h4>
            <ul style="margin:0;padding-left:18px;">${weakList}</ul>
          </div>

          <!-- Badges -->
          <div>
            <h4 style="color:#1e1b4b;font-size:14px;margin:0 0 8px;">🏅 Badges This Week</h4>
            ${badgeList}
          </div>
        </div>`
    }).join('')

    const html = `
    <body style="${BASE_STYLE}">
      <div style="${CARD_STYLE}">
        <div style="${HEADER_STYLE}">
          <div style="font-size:48px;margin-bottom:8px;">📊</div>
          <h1 style="color:#fff;font-size:24px;margin:0;font-weight:800;">
            Weekly Progress Report
          </h1>
          <p style="color:rgba(255,255,255,0.85);margin:8px 0 0;font-size:14px;">
            Week ending ${new Date().toLocaleDateString('en-GB', { weekday: 'long', day: 'numeric', month: 'long' })}
          </p>
        </div>

        <div style="${BODY_STYLE}">
          <p style="color:#475569;line-height:1.7;margin:0 0 24px;">
            Hi ${parentName || 'there'}! Here's how your child${students.length > 1 ? 'ren' : ''} got on this week. 🌟
          </p>

          ${studentBlocks}

          <div style="text-align:center;margin-top:28px;">
            <a href="${APP_URL}/dashboard" style="${BTN_STYLE}">
              📊 View Full Analytics
            </a>
          </div>

          <hr style="border:none;border-top:1px solid #e2e8f0;margin:28px 0;" />
          <div style="background:#f0fdf4;border:1px solid #bbf7d0;border-radius:8px;padding:16px;">
            <p style="color:#166534;font-size:13px;margin:0;line-height:1.6;">
              💡 <strong>Tip of the week:</strong> Research shows that 15–20 minutes of daily practice
              is more effective than one long session per week. Encourage short daily sessions
              for the best results!
            </p>
          </div>
        </div>

        <div style="${FOOTER_STYLE}">
          © ${new Date().getFullYear()} ${APP_NAME} · You're receiving this because you're a registered parent.<br/>
          <a href="${APP_URL}/dashboard" style="color:#7c3aed;">Manage notification preferences</a>
        </div>
      </div>
    </body>`

    await transporter.sendMail({
        from: `"${APP_NAME}" <${process.env.EMAIL_FROM}>`,
        to,
        subject: `📊 Weekly Progress Report — ${new Date().toLocaleDateString('en-GB', { day: 'numeric', month: 'short' })}`,
        html,
    })
}

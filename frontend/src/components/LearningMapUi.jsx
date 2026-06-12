/**
 * Shared UI primitives matching MindmapPage — cards, rings, bars, legend, pills.
 */

export function fmtTime(seconds) {
    if (!seconds) return '—'
    if (seconds < 60) return `${seconds}s`
    const m = Math.floor(seconds / 60)
    if (m < 60) return `${m}m`
    return `${Math.floor(m / 60)}h ${m % 60}m`
}

export function statusOf(sessions, accuracy) {
    if (!sessions) return 'todo'
    if (accuracy >= 70) return 'done'
    return 'partial'
}

export const STATUS_COLOR = {
    done:    'var(--clr-success, #639922)',
    partial: 'var(--clr-warning, #BA7517)',
    todo:    'var(--clr-text-muted, #888780)',
}

/** Same order as Mindmap — cycles by subject index */
export const LM_SUBJECT_PALETTE = [
    { bg: '#534AB7', light: 'rgba(83,74,183,0.12)', border: 'rgba(83,74,183,0.35)' },
    { bg: '#0F6E56', light: 'rgba(15,110,86,0.12)',  border: 'rgba(15,110,86,0.35)'  },
    { bg: '#993C1D', light: 'rgba(153,60,29,0.12)',  border: 'rgba(153,60,29,0.35)'  },
    { bg: '#185FA5', light: 'rgba(24,95,165,0.12)',  border: 'rgba(24,95,165,0.35)'  },
]

export const LM_SUBJECT_EMOJI = {
    'English':              '📖',
    'Mathematics':          '🔢',
    'Maths':                '🔢',
    'Verbal Reasoning':     '🧩',
    'Non-Verbal Reasoning': '🔷',
}

export function lmPaletteAt(index) {
    return LM_SUBJECT_PALETTE[index % LM_SUBJECT_PALETTE.length]
}

export const lmCardStyle = {
    border: '0.5px solid var(--clr-border, rgba(128,128,128,0.2))',
    borderRadius: 12,
    overflow: 'hidden',
    background: 'var(--clr-surface)',
}

export const lmPanelStyle = {
    padding: '14px 16px',
    border: '0.5px solid var(--clr-border, rgba(128,128,128,0.2))',
    borderRadius: 12,
    background: 'var(--clr-surface)',
}

export const lmCloseBtnStyle = {
    background: 'none', border: 'none', cursor: 'pointer',
    fontSize: 16, color: 'var(--clr-text-muted)', lineHeight: 1, padding: 0,
}

export const lmStatBoxStyle = {
    padding: '10px 12px', borderRadius: 10,
    background: 'var(--clr-surface-2, rgba(128,128,128,0.08))',
    textAlign: 'center', flex: 1, minWidth: 0,
}

export const lmHeaderPillStyle = {
    fontSize: 12, padding: '4px 12px', borderRadius: 20,
    background: 'var(--clr-surface-2, rgba(128,128,128,0.1))',
    border: '0.5px solid var(--clr-border, rgba(128,128,128,0.2))',
    color: 'var(--clr-text-muted)',
}

export const lmBackBtnStyle = {
    background: 'none', border: 'none', cursor: 'pointer',
    fontSize: 20, color: 'var(--clr-text-muted)', padding: 0, lineHeight: 1,
}

export function ProgressRing({ pct, color, size = 42 }) {
    const r = (size - 6) / 2
    const circ = 2 * Math.PI * r
    const dash = (pct / 100) * circ
    return (
        <svg width={size} height={size} style={{ flexShrink: 0 }}>
            <circle cx={size/2} cy={size/2} r={r} fill="none"
                stroke="var(--clr-surface-2, rgba(128,128,128,0.15))" strokeWidth="3" />
            <circle cx={size/2} cy={size/2} r={r} fill="none"
                stroke={color} strokeWidth="3"
                strokeDasharray={`${dash.toFixed(1)} ${circ.toFixed(1)}`}
                strokeLinecap="round"
                transform={`rotate(-90 ${size/2} ${size/2})`} />
            <text x={size/2} y={size/2} textAnchor="middle" dominantBaseline="central"
                style={{ fontSize: '10px', fill: color, fontWeight: 500 }}>
                {pct}%
            </text>
        </svg>
    )
}

export function MiniBar({ pct, color }) {
    return (
        <div style={{ height: 4, background: 'var(--clr-surface-2, rgba(128,128,128,0.15))',
            borderRadius: 2, overflow: 'hidden' }}>
            <div style={{ width: `${Math.min(100, Math.max(0, pct))}%`, height: '100%', background: color,
                borderRadius: 2, transition: 'width 0.4s' }} />
        </div>
    )
}

export function StatusBadge({ sessions, accuracy }) {
    const s = statusOf(sessions, accuracy)
    const map = {
        done:    { label: 'Mastered',    bg: 'rgba(99,153,34,0.15)',  color: '#3B6D11' },
        partial: { label: 'In progress', bg: 'rgba(186,117,23,0.15)', color: '#633806' },
        todo:    { label: 'Not started', bg: 'rgba(136,135,128,0.15)',color: '#5F5E5A' },
    }
    const { label, bg, color } = map[s]
    return (
        <span style={{ fontSize: 11, padding: '2px 8px', borderRadius: 10,
            background: bg, color, fontWeight: 500, flexShrink: 0 }}>
            {label}
        </span>
    )
}

const LM_LEGEND_DEFAULT = [
    { color: '#639922', label: 'Mastered (≥70% acc)' },
    { color: '#BA7517', label: 'In progress' },
    { color: '#888780', label: 'Not started' },
]

export function LearningMapLegend({ items = LM_LEGEND_DEFAULT, style }) {
    return (
        <div style={{ display: 'flex', gap: 16, marginBottom: 20, flexWrap: 'wrap', ...style }}>
            {items.map(({ color, label }) => (
                <div key={label} style={{ display: 'flex', alignItems: 'center', gap: 6,
                    fontSize: 12, color: 'var(--clr-text-muted)' }}>
                    <span style={{ width: 10, height: 10, borderRadius: '50%', background: color }} />
                    {label}
                </div>
            ))}
        </div>
    )
}

/** Compact filter chip — same border language as mindmap topic rows */
export function LmFilterChip({ active, onClick, children, accentBorder, accentLight }) {
    return (
        <button
            type="button"
            onClick={onClick}
            style={{
                padding: '6px 12px', borderRadius: 10, cursor: 'pointer', fontSize: 12, fontWeight: 500,
                border: `0.5px solid ${active ? accentBorder : 'var(--clr-border, rgba(128,128,128,0.25))'}`,
                background: active ? accentLight : 'var(--clr-surface-2, rgba(128,128,128,0.06))',
                color: active ? 'var(--clr-text)' : 'var(--clr-text-muted)',
                transition: 'border-color 0.15s, background 0.15s',
            }}
        >
            {children}
        </button>
    )
}

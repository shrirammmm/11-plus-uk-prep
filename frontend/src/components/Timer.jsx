export default function Timer({ seconds }) {
const safeSeconds = isNaN(seconds) || seconds === null ? 0 : seconds;

const mins = String(Math.floor(safeSeconds / 60)).padStart(2, '0')
const secs = String(safeSeconds % 60).padStart(2, '0')

const cls = safeSeconds <= 30
    ? 'timer-display danger'
    : safeSeconds <= 120
        ? 'timer-display warning'
        : 'timer-display'

return (
    <div className="flex items-center gap-sm">
        <span style={{ fontSize: '1.2rem' }}>⏱</span>
        <span className={cls}>{mins}:{secs}</span>
    </div>
)
}
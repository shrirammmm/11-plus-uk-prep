export default function ProgressBar({ value = 0, max = 100, label }) {
    const pct = Math.min(100, Math.max(0, (value / max) * 100))
    return (
        <div>
            {label && (
                <div className="flex justify-between text-xs text-muted" style={{ marginBottom: 4 }}>
                    <span>{label}</span>
                    <span>{Math.round(pct)}%</span>
                </div>
            )}
            <div className="progress-track">
                <div className="progress-fill" style={{ width: `${pct}%` }} />
            </div>
        </div>
    )
}

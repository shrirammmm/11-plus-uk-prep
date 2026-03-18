export default function LoadingSpinner({ size = 40, color = 'var(--clr-violet)' }) {
    return (
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', padding: '2rem' }}>
            <svg
                width={size} height={size}
                viewBox="0 0 24 24"
                fill="none"
                stroke={color}
                strokeWidth="2.5"
                strokeLinecap="round"
                className="anim-spin"
            >
                <circle cx="12" cy="12" r="10" stroke="rgba(255,255,255,0.1)" />
                <path d="M12 2 A10 10 0 0 1 22 12" />
            </svg>
        </div>
    )
}

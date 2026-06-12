import ParentBackground from './ParentBackground'

/** Same full-page decorative layer as the parent dashboard (orbs, grid, shapes). */
export function DashboardBackdrop() {
    return <ParentBackground />
}

const heroCardStyle = {
    display: 'flex',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: '2rem',
    flexWrap: 'wrap',
    gap: '1rem',
    background: 'var(--clr-surface)',
    backdropFilter: 'blur(20px)',
    borderRadius: 20,
    padding: '1.5rem 2rem',
    border: '1px solid var(--clr-border)',
    boxShadow: '0 4px 24px rgba(124,58,237,0.15)',
}

/**
 * Glass hero strip — matches `DashboardPage` header styling.
 * Use under `<Navbar />` inside `.container.section` (or full-width column).
 */
export function DashboardHero({ title, subtitle, right }) {
    return (
        <div style={heroCardStyle}>
            <div style={{ flex: '1 1 220px', minWidth: 0 }}>
                <h1 style={{
                    fontSize: '1.8rem',
                    fontWeight: 900,
                    margin: 0,
                    color: 'var(--clr-text)',
                    fontFamily: 'var(--font-display, Outfit), system-ui, sans-serif',
                    lineHeight: 1.15,
                }}>
                    {title}
                </h1>
                {subtitle && (
                    <p style={{
                        color: 'var(--clr-text-muted)',
                        marginTop: 6,
                        fontSize: '0.9rem',
                        marginBottom: 0,
                        lineHeight: 1.5,
                    }}>
                        {subtitle}
                    </p>
                )}
            </div>
            {right != null && right !== false && (
                <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', flexWrap: 'wrap' }}>
                    {right}
                </div>
            )}
        </div>
    )
}

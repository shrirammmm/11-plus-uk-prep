/**
 * DiagramRenderer.jsx
 * Renders SVG diagrams from a JSON string stored in question.image_description
 *
 * Supported types:
 *   clock          – { type, hour, minute }
 *   angle          – { type, degrees, label }
 *   bar_chart      – { type, title, labels[], values[], unit }
 *   pictogram      – { type, title, rows[{label, count}], symbol, scale }
 *   number_line    – { type, min, max, marked[], arrow_to }
 *   fraction_bar   – { type, numerator, denominator, label }
 *   coordinate     – { type, points[{x,y,label}], lines[], x_label, y_label }
 *   shapes         – { type, items[{shape, color, label}] }
 *   venn           – { type, left_label, right_label, left[], right[], both[] }
 *   table          – { type, headers[], rows[][] }
 */
export default function DiagramRenderer({ imageDescription }) {
    if (!imageDescription) return null

    let data
    try {
        data = JSON.parse(imageDescription)
    } catch {
        // Not JSON — render as plain text description
        return (
            <div className="glass" style={{
                padding: '0.75rem 1rem', marginBottom: '1rem',
                borderLeft: '3px solid var(--clr-amber)',
                fontSize: '0.875rem', color: 'var(--clr-text-muted)',
                borderRadius: 'var(--radius-md)',
            }}>
                📷 <em>{imageDescription}</em>
            </div>
        )
    }

    const wrapDiagram = (svg) => (
        <div style={{
            background: 'var(--clr-surface)',
            border: '1px solid var(--clr-border)',
            borderRadius: 'var(--radius-md)',
            padding: '1.25rem',
            marginBottom: '1.25rem',
            display: 'flex',
            justifyContent: 'center',
            alignItems: 'center',
        }}>
            {svg}
        </div>
    )

    switch (data.type) {

        case 'clock': return wrapDiagram(<ClockDiagram {...data} />)
        case 'angle': return wrapDiagram(<AngleDiagram {...data} />)
        case 'bar_chart': return wrapDiagram(<BarChart {...data} />)
        case 'pictogram': return wrapDiagram(<Pictogram {...data} />)
        case 'number_line': return wrapDiagram(<NumberLine {...data} />)
        case 'fraction_bar': return wrapDiagram(<FractionBar {...data} />)
        case 'coordinate': return wrapDiagram(<CoordinateGrid {...data} />)
        case 'shapes': return wrapDiagram(<ShapesDiagram {...data} />)
        case 'venn': return wrapDiagram(<VennDiagram {...data} />)
        case 'table': return wrapDiagram(<TableDiagram {...data} />)

        default: return (
            <div className="glass" style={{
                padding: '0.75rem 1rem', marginBottom: '1rem',
                borderLeft: '3px solid var(--clr-amber)',
                fontSize: '0.875rem', color: 'var(--clr-text-muted)',
                borderRadius: 'var(--radius-md)',
            }}>
                📷 <em>{imageDescription}</em>
            </div>
        )
    }
}

// ── Clock Face ────────────────────────────────────────────
function ClockDiagram({ hour, minute }) {
    const cx = 100, cy = 100, r = 85
    const minAngle = (minute / 60) * 360 - 90
    const hrAngle = ((hour % 12 + minute / 60) / 12) * 360 - 90
    const toRad = (deg) => (deg * Math.PI) / 180
    const minX = cx + 70 * Math.cos(toRad(minAngle))
    const minY = cy + 70 * Math.sin(toRad(minAngle))
    const hrX = cx + 48 * Math.cos(toRad(hrAngle))
    const hrY = cy + 48 * Math.sin(toRad(hrAngle))

    const hourMarks = Array.from({ length: 12 }, (_, i) => {
        const a = toRad((i / 12) * 360 - 90)
        return {
            x1: cx + 72 * Math.cos(a), y1: cy + 72 * Math.sin(a),
            x2: cx + 82 * Math.cos(a), y2: cy + 82 * Math.sin(a),
            tx: cx + 60 * Math.cos(a), ty: cy + 60 * Math.sin(a),
            label: i === 0 ? 12 : i,
        }
    })

    return (
        <svg width="200" height="220" viewBox="0 0 200 220">
            <circle cx={cx} cy={cy} r={r} fill="white" stroke="#6b7280" strokeWidth="3" />
            {hourMarks.map((m, i) => (
                <g key={i}>
                    <line x1={m.x1} y1={m.y1} x2={m.x2} y2={m.y2} stroke="#374151" strokeWidth="2" />
                    <text x={m.tx} y={m.ty + 4} textAnchor="middle" fontSize="10" fill="#374151" fontWeight="bold">{m.label}</text>
                </g>
            ))}
            {/* Minute hand */}
            <line x1={cx} y1={cy} x2={minX} y2={minY} stroke="#1d4ed8" strokeWidth="3" strokeLinecap="round" />
            {/* Hour hand */}
            <line x1={cx} y1={cy} x2={hrX} y2={hrY} stroke="#111827" strokeWidth="5" strokeLinecap="round" />
            <circle cx={cx} cy={cy} r="4" fill="#111827" />
            <text x={cx} y={210} textAnchor="middle" fontSize="11" fill="#6b7280">
                What time does the clock show?
            </text>
        </svg>
    )
}

// ── Angle Diagram ─────────────────────────────────────────
function AngleDiagram({ degrees, label, show_protractor }) {
    const cx = 130, cy = 140
    const len = 90
    const toRad = (d) => (d * Math.PI) / 180
    const x2 = cx + len * Math.cos(toRad(-degrees))
    const y2 = cy + len * Math.sin(toRad(-degrees))
    const arcR = 35
    const arcX = cx + arcR * Math.cos(toRad(-degrees / 2))
    const arcY = cy + arcR * Math.sin(toRad(-degrees / 2))
    const largeArc = degrees > 180 ? 1 : 0

    return (
        <svg width="260" height="180" viewBox="0 0 260 180">
            {/* Base line */}
            <line x1={cx - len} y1={cy} x2={cx + len} y2={cy} stroke="#374151" strokeWidth="2" />
            {/* Angle arm */}
            <line x1={cx} y1={cy} x2={x2} y2={y2} stroke="#374151" strokeWidth="2" />
            {/* Arc */}
            <path
                d={`M ${cx + arcR} ${cy} A ${arcR} ${arcR} 0 ${largeArc} 0 ${arcX + (arcX - cx)} ${arcY + (arcY - cy)}`}
                fill="none" stroke="#7c3aed" strokeWidth="2"
            />
            {/* Angle label */}
            <text x={cx + 48} y={cy - 14} fontSize="13" fill="#7c3aed" fontWeight="bold">
                {label || `${degrees}°`}
            </text>
            {/* Vertex dot */}
            <circle cx={cx} cy={cy} r="3" fill="#111827" />
            <text x={cx} y={cy + 16} textAnchor="middle" fontSize="10" fill="#6b7280">
                Find angle x
            </text>
        </svg>
    )
}

// ── Bar Chart ─────────────────────────────────────────────
function BarChart({ title, labels = [], values = [], unit = '', color }) {
    const w = 280, h = 180
    const padL = 40, padB = 40, padT = 30, padR = 15
    const chartW = w - padL - padR
    const chartH = h - padB - padT
    const maxVal = Math.max(...values, 1)
    const barW = Math.min(40, (chartW / labels.length) * 0.6)
    const gap = chartW / labels.length

    const barColor = color || '#7c3aed'

    return (
        <svg width={w} height={h + 20} viewBox={`0 0 ${w} ${h + 20}`}>
            {title && <text x={w / 2} y={16} textAnchor="middle" fontSize="11" fill="#374151" fontWeight="bold">{title}</text>}
            {/* Y axis */}
            <line x1={padL} y1={padT} x2={padL} y2={padT + chartH} stroke="#9ca3af" strokeWidth="1.5" />
            {/* X axis */}
            <line x1={padL} y1={padT + chartH} x2={padL + chartW} y2={padT + chartH} stroke="#9ca3af" strokeWidth="1.5" />
            {/* Y gridlines + labels */}
            {[0, 0.25, 0.5, 0.75, 1].map((frac, i) => {
                const y = padT + chartH - frac * chartH
                const val = Math.round(frac * maxVal)
                return (
                    <g key={i}>
                        <line x1={padL} y1={y} x2={padL + chartW} y2={y} stroke="#e5e7eb" strokeWidth="1" />
                        <text x={padL - 5} y={y + 4} textAnchor="end" fontSize="9" fill="#6b7280">{val}{unit}</text>
                    </g>
                )
            })}
            {/* Bars */}
            {values.map((val, i) => {
                const barH = (val / maxVal) * chartH
                const x = padL + i * gap + gap / 2 - barW / 2
                const y = padT + chartH - barH
                return (
                    <g key={i}>
                        <rect x={x} y={y} width={barW} height={barH} fill={barColor} rx="3" opacity="0.85" />
                        <text x={x + barW / 2} y={y - 4} textAnchor="middle" fontSize="9" fill="#374151" fontWeight="bold">{val}</text>
                        <text x={x + barW / 2} y={padT + chartH + 14} textAnchor="middle" fontSize="9" fill="#374151">{labels[i]}</text>
                    </g>
                )
            })}
        </svg>
    )
}

// ── Pictogram ─────────────────────────────────────────────
function Pictogram({ title, rows = [], symbol = '⭐', scale = 1 }) {
    const rowH = 28
    const labelW = 80
    const h = rows.length * rowH + 50
    const maxCount = Math.max(...rows.map(r => r.count), 1)

    return (
        <svg width="300" height={h} viewBox={`0 0 300 ${h}`}>
            {title && <text x={150} y={16} textAnchor="middle" fontSize="11" fill="#374151" fontWeight="bold">{title}</text>}
            <text x={labelW + 5} y={32} fontSize="9" fill="#6b7280">Each {symbol} = {scale}</text>
            {rows.map((row, i) => {
                const y = 40 + i * rowH
                const symbols = Math.round(row.count / scale)
                return (
                    <g key={i}>
                        <text x={labelW - 5} y={y + 14} textAnchor="end" fontSize="10" fill="#374151">{row.label}</text>
                        {Array.from({ length: symbols }).map((_, j) => (
                            <text key={j} x={labelW + 10 + j * 20} y={y + 16} fontSize="14">{symbol}</text>
                        ))}
                    </g>
                )
            })}
        </svg>
    )
}

// ── Number Line ───────────────────────────────────────────
function NumberLine({ min = 0, max = 10, marked = [], arrow_to }) {
    const w = 280, padX = 30
    const lineY = 60
    const lineW = w - 2 * padX
    const range = max - min
    const toX = (val) => padX + ((val - min) / range) * lineW

    const ticks = []
    for (let v = min; v <= max; v++) ticks.push(v)

    return (
        <svg width={w} height={100} viewBox={`0 0 ${w} 100`}>
            {/* Main line */}
            <line x1={padX} y1={lineY} x2={w - padX} y2={lineY} stroke="#374151" strokeWidth="2" />
            {/* Arrowhead */}
            <polygon points={`${w - padX},${lineY} ${w - padX - 8},${lineY - 4} ${w - padX - 8},${lineY + 4}`} fill="#374151" />
            {/* Ticks and labels */}
            {ticks.map((v) => (
                <g key={v}>
                    <line x1={toX(v)} y1={lineY - 6} x2={toX(v)} y2={lineY + 6} stroke="#374151" strokeWidth="1.5" />
                    <text x={toX(v)} y={lineY + 18} textAnchor="middle" fontSize="10" fill="#374151">{v}</text>
                </g>
            ))}
            {/* Marked points */}
            {marked.map((v, i) => (
                <g key={i}>
                    <circle cx={toX(v)} cy={lineY} r="6" fill="#7c3aed" opacity="0.85" />
                    <text x={toX(v)} y={lineY - 12} textAnchor="middle" fontSize="10" fill="#7c3aed" fontWeight="bold">{v}</text>
                </g>
            ))}
            {/* Arrow to unknown */}
            {arrow_to !== undefined && (
                <g>
                    <circle cx={toX(arrow_to)} cy={lineY} r="6" fill="none" stroke="#ef4444" strokeWidth="2" strokeDasharray="3" />
                    <text x={toX(arrow_to)} y={lineY - 12} textAnchor="middle" fontSize="11" fill="#ef4444" fontWeight="bold">?</text>
                </g>
            )}
        </svg>
    )
}

// ── Fraction Bar ──────────────────────────────────────────
function FractionBar({ numerator = 1, denominator = 4, label, compare }) {
    const w = 260, barH = 36, padX = 20, y = 30

    const segW = (w - 2 * padX) / denominator

    return (
        <svg width={w} height={compare ? 130 : 90} viewBox={`0 0 ${w} ${compare ? 130 : 90}`}>
            {/* Full bar outline */}
            <rect x={padX} y={y} width={w - 2 * padX} height={barH} fill="#f3f4f6" stroke="#9ca3af" strokeWidth="1.5" rx="4" />
            {/* Segments */}
            {Array.from({ length: denominator }).map((_, i) => (
                <g key={i}>
                    <rect
                        x={padX + i * segW} y={y}
                        width={segW} height={barH}
                        fill={i < numerator ? '#7c3aed' : 'transparent'}
                        stroke="#9ca3af" strokeWidth="0.5"
                        opacity="0.8"
                        rx={i === 0 ? "4" : i === denominator - 1 ? "4" : "0"}
                    />
                    <text x={padX + i * segW + segW / 2} y={y + barH / 2 + 4} textAnchor="middle" fontSize="10" fill={i < numerator ? 'white' : '#9ca3af'}>
                        1/{denominator}
                    </text>
                </g>
            ))}
            {/* Fraction label */}
            <text x={w / 2} y={y + barH + 18} textAnchor="middle" fontSize="13" fill="#374151" fontWeight="bold">
                {label || `${numerator}/${denominator}`}
            </text>
            {/* Compare bar */}
            {compare && (
                <g>
                    <text x={w / 2} y={y + barH + 36} textAnchor="middle" fontSize="10" fill="#6b7280">Compare with:</text>
                    <FractionBarInner numerator={compare.numerator} denominator={compare.denominator} y={y + barH + 44} w={w} padX={padX} />
                </g>
            )}
        </svg>
    )
}

function FractionBarInner({ numerator, denominator, y, w, padX }) {
    const segW = (w - 2 * padX) / denominator
    return (
        <g>
            <rect x={padX} y={y} width={w - 2 * padX} height={30} fill="#f3f4f6" stroke="#9ca3af" strokeWidth="1.5" rx="4" />
            {Array.from({ length: denominator }).map((_, i) => (
                <rect key={i} x={padX + i * segW} y={y} width={segW} height={30} fill={i < numerator ? '#0d9488' : 'transparent'} stroke="#9ca3af" strokeWidth="0.5" opacity="0.8" />
            ))}
            <text x={w / 2} y={y + 44} textAnchor="middle" fontSize="13" fill="#374151" fontWeight="bold">{numerator}/{denominator}</text>
        </g>
    )
}

// ── Coordinate Grid ───────────────────────────────────────
function CoordinateGrid({ points = [], lines = [], x_label = 'x', y_label = 'y', grid_size = 5 }) {
    const size = 220, pad = 30
    const chartSize = size - 2 * pad
    const toSVG = (v) => pad + ((v + grid_size) / (2 * grid_size)) * chartSize
    const cx = pad + chartSize / 2
    const cy = pad + chartSize / 2

    const gridLines = []
    for (let i = -grid_size; i <= grid_size; i++) {
        gridLines.push(i)
    }

    const colors = ['#7c3aed', '#0d9488', '#ef4444', '#f59e0b', '#3b82f6']

    return (
        <svg width={size} height={size} viewBox={`0 0 ${size} ${size}`}>
            {/* Grid */}
            {gridLines.map((v) => (
                <g key={v}>
                    <line x1={toSVG(v)} y1={pad} x2={toSVG(v)} y2={size - pad} stroke="#e5e7eb" strokeWidth="0.5" />
                    <line x1={pad} y1={toSVG(v)} x2={size - pad} y2={toSVG(v)} stroke="#e5e7eb" strokeWidth="0.5" />
                </g>
            ))}
            {/* Axes */}
            <line x1={pad} y1={cy} x2={size - pad} y2={cy} stroke="#374151" strokeWidth="1.5" />
            <line x1={cx} y1={pad} x2={cx} y2={size - pad} stroke="#374151" strokeWidth="1.5" />
            {/* Axis labels */}
            {gridLines.filter(v => v !== 0 && v % 1 === 0).map((v) => (
                <g key={v}>
                    <text x={toSVG(v)} y={cy + 14} textAnchor="middle" fontSize="8" fill="#6b7280">{v}</text>
                    <text x={cx - 10} y={toSVG(v) + 3} textAnchor="end" fontSize="8" fill="#6b7280">{-v}</text>
                </g>
            ))}
            <text x={size - pad + 8} y={cy + 4} fontSize="10" fill="#374151" fontWeight="bold">{x_label}</text>
            <text x={cx} y={pad - 6} textAnchor="middle" fontSize="10" fill="#374151" fontWeight="bold">{y_label}</text>
            {/* Lines between points */}
            {lines.map((line, i) => (
                <line key={i}
                    x1={toSVG(line[0])} y1={toSVG(-line[1])}
                    x2={toSVG(line[2])} y2={toSVG(-line[3])}
                    stroke={colors[i % colors.length]} strokeWidth="2" strokeDasharray="4"
                />
            ))}
            {/* Points */}
            {points.map((pt, i) => (
                <g key={i}>
                    <circle cx={toSVG(pt.x)} cy={toSVG(-pt.y)} r="5" fill={colors[i % colors.length]} />
                    <text x={toSVG(pt.x) + 8} y={toSVG(-pt.y) - 4} fontSize="10" fill={colors[i % colors.length]} fontWeight="bold">
                        {pt.label || `(${pt.x},${pt.y})`}
                    </text>
                </g>
            ))}
        </svg>
    )
}

// ── Shapes Diagram ────────────────────────────────────────
function ShapesDiagram({ items = [] }) {
    const shapeW = 80, gap = 20
    const totalW = items.length * (shapeW + gap) + gap
    const colors = ['#7c3aed', '#0d9488', '#f59e0b', '#ef4444', '#3b82f6']

    const renderShape = (shape, x, y, color, label, dims) => {
        const s = shapeW
        switch (shape) {
            case 'square':
                return <g key={x}><rect x={x} y={y} width={s} height={s} fill={color} opacity="0.7" rx="2" /><text x={x + s / 2} y={y + s + 14} textAnchor="middle" fontSize="10" fill="#374151">{label || 'Square'}</text>{dims && <text x={x + s / 2} y={y + s / 2 + 4} textAnchor="middle" fontSize="9" fill="white">{dims}</text>}</g>
            case 'rectangle':
                return <g key={x}><rect x={x} y={y + 15} width={s} height={s * 0.6} fill={color} opacity="0.7" rx="2" /><text x={x + s / 2} y={y + s + 14} textAnchor="middle" fontSize="10" fill="#374151">{label || 'Rectangle'}</text>{dims && <text x={x + s / 2} y={y + s * 0.3 + 19} textAnchor="middle" fontSize="9" fill="white">{dims}</text>}</g>
            case 'triangle':
                return <g key={x}><polygon points={`${x + s / 2},${y} ${x},${y + s} ${x + s},${y + s}`} fill={color} opacity="0.7" /><text x={x + s / 2} y={y + s + 14} textAnchor="middle" fontSize="10" fill="#374151">{label || 'Triangle'}</text></g>
            case 'circle':
                return <g key={x}><circle cx={x + s / 2} cy={y + s / 2} r={s / 2} fill={color} opacity="0.7" /><text x={x + s / 2} y={y + s + 14} textAnchor="middle" fontSize="10" fill="#374151">{label || 'Circle'}</text>{dims && <text x={x + s / 2} y={y + s / 2 + 4} textAnchor="middle" fontSize="9" fill="white">{dims}</text>}</g>
            case 'pentagon':
                const pts = Array.from({ length: 5 }, (_, i) => {
                    const a = (i * 72 - 90) * Math.PI / 180
                    return `${x + s / 2 + (s / 2) * Math.cos(a)},${y + s / 2 + (s / 2) * Math.sin(a)}`
                }).join(' ')
                return <g key={x}><polygon points={pts} fill={color} opacity="0.7" /><text x={x + s / 2} y={y + s + 14} textAnchor="middle" fontSize="10" fill="#374151">{label || 'Pentagon'}</text></g>
            default:
                return <g key={x}><rect x={x} y={y} width={s} height={s} fill={color} opacity="0.7" rx="4" /><text x={x + s / 2} y={y + s + 14} textAnchor="middle" fontSize="10" fill="#374151">{label || shape}</text></g>
        }
    }

    return (
        <svg width={Math.max(totalW, 200)} height={130} viewBox={`0 0 ${Math.max(totalW, 200)} 130`}>
            {items.map((item, i) => {
                const x = gap + i * (shapeW + gap)
                const color = item.color || colors[i % colors.length]
                return renderShape(item.shape, x, 10, color, item.label, item.dims)
            })}
        </svg>
    )
}

// ── Venn Diagram ──────────────────────────────────────────
function VennDiagram({ left_label = 'A', right_label = 'B', left = [], right = [], both = [] }) {
    const w = 280, h = 160
    const r = 65, lx = 95, rx = 185, cy = 80

    return (
        <svg width={w} height={h} viewBox={`0 0 ${w} ${h}`}>
            <circle cx={lx} cy={cy} r={r} fill="#7c3aed" fillOpacity="0.2" stroke="#7c3aed" strokeWidth="2" />
            <circle cx={rx} cy={cy} r={r} fill="#0d9488" fillOpacity="0.2" stroke="#0d9488" strokeWidth="2" />
            <text x={lx - 30} y={20} textAnchor="middle" fontSize="11" fill="#7c3aed" fontWeight="bold">{left_label}</text>
            <text x={rx + 30} y={20} textAnchor="middle" fontSize="11" fill="#0d9488" fontWeight="bold">{right_label}</text>
            {left.map((v, i) => <text key={i} x={lx - 25} y={cy - 10 + i * 16} textAnchor="middle" fontSize="10" fill="#374151">{v}</text>)}
            {both.map((v, i) => <text key={i} x={(lx + rx) / 2} y={cy - 10 + i * 16} textAnchor="middle" fontSize="10" fill="#374151">{v}</text>)}
            {right.map((v, i) => <text key={i} x={rx + 25} y={cy - 10 + i * 16} textAnchor="middle" fontSize="10" fill="#374151">{v}</text>)}
        </svg>
    )
}

// ── Table ─────────────────────────────────────────────────
function TableDiagram({ headers = [], rows = [], title }) {
    const colW = Math.max(60, Math.floor(260 / Math.max(headers.length, 1)))
    const rowH = 28
    const totalW = colW * headers.length + 20
    const totalH = (rows.length + 1) * rowH + (title ? 25 : 10)
    const startY = title ? 25 : 10

    return (
        <svg width={totalW} height={totalH} viewBox={`0 0 ${totalW} ${totalH}`}>
            {title && <text x={totalW / 2} y={16} textAnchor="middle" fontSize="11" fill="#374151" fontWeight="bold">{title}</text>}
            {/* Header row */}
            {headers.map((h, i) => (
                <g key={i}>
                    <rect x={10 + i * colW} y={startY} width={colW} height={rowH} fill="#7c3aed" opacity="0.15" stroke="#9ca3af" strokeWidth="0.5" />
                    <text x={10 + i * colW + colW / 2} y={startY + rowH / 2 + 4} textAnchor="middle" fontSize="10" fill="#374151" fontWeight="bold">{h}</text>
                </g>
            ))}
            {/* Data rows */}
            {rows.map((row, ri) => (
                row.map((cell, ci) => (
                    <g key={`${ri}-${ci}`}>
                        <rect x={10 + ci * colW} y={startY + (ri + 1) * rowH} width={colW} height={rowH} fill={ri % 2 === 0 ? '#f9fafb' : 'white'} stroke="#e5e7eb" strokeWidth="0.5" />
                        <text x={10 + ci * colW + colW / 2} y={startY + (ri + 1) * rowH + rowH / 2 + 4} textAnchor="middle" fontSize="10" fill="#374151">{cell}</text>
                    </g>
                ))
            ))}
        </svg>
    )
}

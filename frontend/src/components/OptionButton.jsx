export default function OptionButton({ option, selected, correct, incorrect, disabled, onClick }) {
let cls = 'option-btn'
if (correct) cls += ' correct'
else if (incorrect) cls += ' incorrect'
else if (selected) cls += ' selected'

const letters = ["A", "B", "C", "D", "E", "F"];
const label = option?.display_order ? letters[option.display_order - 1] : "•";

return (
    <button className={cls} disabled={disabled} onClick={onClick}>
        <span className="option-label" style={{ fontWeight: 'bold', marginRight: '10px' }}>{label}</span>
        <span style={{ flex: 1, textAlign: 'left' }}>{option?.option_text}</span>
        {correct && <span>✅</span>}
        {incorrect && <span>❌</span>}
    </button>
)
}
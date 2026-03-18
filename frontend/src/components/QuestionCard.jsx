import OptionButton from './OptionButton'
import DiagramRenderer from './DiagramRenderer'

/**
 * Renders one question with its options.
 * Props:
 *  question    – { id, question_text, ui_type, image_description, question_options }
 *  selected    – currently selected option id
 *  onSelect    – (optionId) => void
 *  showResult  – bool: show correct/incorrect feedback
 *  index       – question number (1-based)
 *  total       – total question count
 */
export default function QuestionCard({ question, selected, onSelect, showResult, index, total }) {
    if (!question) return null
    const labels = ['A', 'B', 'C', 'D', 'E']

    return (
        <div className="card anim-slide-up" style={{ marginBottom: '1rem' }}>
            <div className="flex justify-between items-center" style={{ marginBottom: '0.75rem' }}>
                <span className="badge badge-violet">Q {index} of {total}</span>
                <span className="text-xs text-muted" style={{ textTransform: 'capitalize' }}>
                    {question.ui_type?.replace('_', ' ')}
                </span>
            </div>

            {/* Diagram or image — renders SVG if JSON, plain text otherwise */}
            {question.image_description && (
                <DiagramRenderer imageDescription={question.image_description} />
            )}

            <p style={{ marginBottom: '1.25rem', lineHeight: 1.7, fontSize: '1rem' }}>
                {question.question_text}
            </p>

            {question.ui_type === 'multiple_choice' && (
                <div className="flex-col gap-sm">
                    {question.question_options?.map((opt, i) => {
                        const isCorrect = showResult && opt.is_correct
                        const isIncorrect = showResult && opt.id === selected && !opt.is_correct
                        return (
                            <OptionButton
                                key={opt.id}
                                label={labels[i]}
                                text={opt.option_text}
                                selected={opt.id === selected}
                                correct={isCorrect}
                                incorrect={isIncorrect}
                                disabled={showResult}
                                onClick={() => onSelect(opt.id)}
                            />
                        )
                    })}
                </div>
            )}

            {(question.ui_type === 'text_input' || question.ui_type === 'numerical_input') && (
                <input
                    type={question.ui_type === 'numerical_input' ? 'number' : 'text'}
                    className="form-input"
                    placeholder={question.ui_type === 'numerical_input' ? 'Enter a number…' : 'Type your answer…'}
                    value={selected || ''}
                    onChange={(e) => onSelect(e.target.value)}
                    disabled={showResult}
                />
            )}
        </div>
    )
}

-- ============================================================
-- NVR PICTORIAL QUESTIONS WITH SVG DIAGRAMS
-- Uses image_description field to store SVG markup
-- DiagramRenderer.jsx renders these inline in the app
-- Run AFTER seed_verbal_topup.sql
-- Subtopics fetched dynamically by name under topic_id=32
-- ============================================================

SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

-- ============================================================
-- Pattern Sequences — SVG pictorial questions
-- ============================================================

-- Q1: Arrow rotation sequence
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Look at the sequence of shapes. Which option completes the pattern?',
'The arrow rotates 90° clockwise each step: right → down → left → up. The missing shape is an arrow pointing UP.',
'Track which direction the arrow points in each step.',
2, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 500 120" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="500" height="120" fill="#f8f9fa" rx="8"/>
  <!-- Step 1: arrow right -->
  <g transform="translate(30,60)">
    <polygon points="0,-12 30,0 0,12" fill="#2c3e50"/>
    <rect x="-25" y="-6" width="25" height="12" fill="#2c3e50"/>
  </g>
  <text x="75" y="65" font-size="22" fill="#999">→</text>
  <!-- Step 2: arrow down -->
  <g transform="translate(120,60) rotate(90)">
    <polygon points="0,-12 30,0 0,12" fill="#2c3e50"/>
    <rect x="-25" y="-6" width="25" height="12" fill="#2c3e50"/>
  </g>
  <text x="155" y="65" font-size="22" fill="#999">→</text>
  <!-- Step 3: arrow left -->
  <g transform="translate(200,60) rotate(180)">
    <polygon points="0,-12 30,0 0,12" fill="#2c3e50"/>
    <rect x="-25" y="-6" width="25" height="12" fill="#2c3e50"/>
  </g>
  <text x="235" y="65" font-size="22" fill="#999">→</text>
  <!-- Step 4: question mark box -->
  <rect x="260" y="30" width="60" height="60" fill="white" stroke="#2c3e50" stroke-width="2" rx="4"/>
  <text x="290" y="68" font-size="28" fill="#2c3e50" text-anchor="middle">?</text>
  <!-- Answer options -->
  <text x="30" y="110" font-size="11" fill="#666">A</text>
  <text x="120" y="110" font-size="11" fill="#666">B</text>
  <text x="200" y="110" font-size="11" fill="#666">C</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Arrow pointing right','Arrow pointing down','Arrow pointing up','Arrow pointing left']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- Q2: Growing squares sequence
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'The sequence shows squares getting larger. How many small squares make up the 4th shape in the pattern?',
'Shape 1 = 1 square. Shape 2 = 4 squares (2×2). Shape 3 = 9 squares (3×3). Shape 4 = 16 squares (4×4).',
'Each shape is a grid: 1×1, 2×2, 3×3 — what comes next?',
2, 'Numerical', 'GL',
'<svg viewBox="0 0 460 120" xmlns="http://www.w3.org/2000/svg">
  <rect width="460" height="120" fill="#f8f9fa" rx="8"/>
  <!-- Shape 1: 1x1 -->
  <rect x="20" y="45" width="30" height="30" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="35" y="105" font-size="12" fill="#666" text-anchor="middle">1</text>
  <!-- Shape 2: 2x2 -->
  <rect x="80" y="30" width="30" height="30" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="110" y="30" width="30" height="30" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="80" y="60" width="30" height="30" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="110" y="60" width="30" height="30" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="110" y="105" font-size="12" fill="#666" text-anchor="middle">2</text>
  <!-- Shape 3: 3x3 -->
  <rect x="175" y="15" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="200" y="15" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="225" y="15" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="175" y="40" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="200" y="40" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="225" y="40" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="175" y="65" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="200" y="65" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <rect x="225" y="65" width="25" height="25" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="212" y="105" font-size="12" fill="#666" text-anchor="middle">3</text>
  <!-- Question mark -->
  <rect x="310" y="20" width="80" height="70" fill="white" stroke="#2c3e50" stroke-width="2" rx="4" stroke-dasharray="6,3"/>
  <text x="350" y="63" font-size="30" fill="#2c3e50" text-anchor="middle">?</text>
  <text x="350" y="105" font-size="12" fill="#666" text-anchor="middle">4</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '16', true, 1 FROM q;

-- Q3: Dot pattern sequence
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Look at the pattern. The dots move one position clockwise around the corners of a square each step. In which corner is the dot at step 4?',
'Step 1: top-left. Step 2: top-right (clockwise). Step 3: bottom-right. Step 4: bottom-left.',
'Track the dot moving clockwise around the four corners.',
2, 'Multiple Choice', 'CEM',
'<svg viewBox="0 0 480 130" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="130" fill="#f8f9fa" rx="8"/>
  <!-- Step 1: dot top-left -->
  <rect x="15" y="15" width="70" height="70" fill="white" stroke="#aaa" stroke-width="1.5" rx="3"/>
  <circle cx="30" cy="30" r="8" fill="#e74c3c"/>
  <text x="50" y="105" font-size="11" fill="#555" text-anchor="middle">Step 1</text>
  <!-- Step 2: dot top-right -->
  <rect x="105" y="15" width="70" height="70" fill="white" stroke="#aaa" stroke-width="1.5" rx="3"/>
  <circle cx="160" cy="30" r="8" fill="#e74c3c"/>
  <text x="140" y="105" font-size="11" fill="#555" text-anchor="middle">Step 2</text>
  <!-- Step 3: dot bottom-right -->
  <rect x="195" y="15" width="70" height="70" fill="white" stroke="#aaa" stroke-width="1.5" rx="3"/>
  <circle cx="250" cy="70" r="8" fill="#e74c3c"/>
  <text x="230" y="105" font-size="11" fill="#555" text-anchor="middle">Step 3</text>
  <!-- Step 4: question box -->
  <rect x="285" y="15" width="70" height="70" fill="white" stroke="#2c3e50" stroke-width="2" rx="3" stroke-dasharray="5,3"/>
  <text x="320" y="58" font-size="24" fill="#2c3e50" text-anchor="middle">?</text>
  <text x="320" y="105" font-size="11" fill="#555" text-anchor="middle">Step 4</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Top-left','Top-right','Bottom-right','Bottom-left']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Reflections and Rotations — SVG pictorial questions
-- ============================================================

-- Q4: Reflected L-shape
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Shape A is shown on the left of a mirror line. Which option shows the correct reflection?',
'When reflected in a vertical mirror line, the shape flips left-to-right. The L-shape opens to the right in the original, so the reflection opens to the left.',
'Imagine folding the page along the mirror line — what would you see?',
2, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 480 140" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="140" fill="#f8f9fa" rx="8"/>
  <!-- Original L shape (opens right) -->
  <rect x="30" y="30" width="20" height="60" fill="#3498db"/>
  <rect x="30" y="70" width="40" height="20" fill="#3498db"/>
  <text x="50" y="115" font-size="11" fill="#555" text-anchor="middle">Original</text>
  <!-- Mirror line -->
  <line x1="100" y1="10" x2="100" y2="130" stroke="#e74c3c" stroke-width="2" stroke-dasharray="6,4"/>
  <text x="100" y="8" font-size="10" fill="#e74c3c" text-anchor="middle">mirror</text>
  <!-- Option A: correct reflection (opens left) -->
  <rect x="130" y="30" width="20" height="60" fill="#27ae60"/>
  <rect x="110" y="70" width="40" height="20" fill="#27ae60"/>
  <text x="140" y="115" font-size="11" fill="#555" text-anchor="middle">A ✓</text>
  <!-- Option B: same as original (wrong) -->
  <rect x="200" y="30" width="20" height="60" fill="#95a5a6"/>
  <rect x="200" y="70" width="40" height="20" fill="#95a5a6"/>
  <text x="220" y="115" font-size="11" fill="#555" text-anchor="middle">B</text>
  <!-- Option C: upside down (wrong) -->
  <rect x="280" y="50" width="20" height="60" fill="#95a5a6"/>
  <rect x="280" y="50" width="40" height="20" fill="#95a5a6"/>
  <text x="300" y="115" font-size="11" fill="#555" text-anchor="middle">C</text>
  <!-- Option D: rotated 90 (wrong) -->
  <rect x="360" y="30" width="60" height="20" fill="#95a5a6"/>
  <rect x="360" y="30" width="20" height="40" fill="#95a5a6"/>
  <text x="390" y="115" font-size="11" fill="#555" text-anchor="middle">D</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','D']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- Q5: 90 degree rotation
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Shape A is rotated 90° clockwise to make Shape B. Which option shows the correct Shape B?',
'A 90° clockwise rotation turns the top to the right, right to the bottom, bottom to the left, left to the top. The flag on the right of the shape moves to the bottom after rotation.',
'Turn the shape a quarter turn to the right.',
2, 'Multiple Choice', 'CEM',
'<svg viewBox="0 0 460 140" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="460" height="140" fill="#f8f9fa" rx="8"/>
  <!-- Shape A: rectangle with flag on right -->
  <rect x="20" y="40" width="50" height="60" fill="#3498db" rx="3"/>
  <polygon points="70,40 90,50 70,60" fill="#e74c3c"/>
  <text x="45" y="120" font-size="11" fill="#555" text-anchor="middle">A (original)</text>
  <!-- Arrow -->
  <text x="120" y="75" font-size="24" fill="#2c3e50">→</text>
  <text x="120" y="92" font-size="9" fill="#888" text-anchor="middle">90° CW</text>
  <!-- Option A correct: rectangle with flag at bottom -->
  <rect x="160" y="30" width="60" height="50" fill="#27ae60" rx="3"/>
  <polygon points="160,80 170,98 180,80" fill="#e74c3c"/>
  <text x="190" y="120" font-size="11" fill="#555" text-anchor="middle">A ✓</text>
  <!-- Option B wrong: flag at top -->
  <rect x="250" y="50" width="60" height="50" fill="#95a5a6" rx="3"/>
  <polygon points="260,50 270,32 280,50" fill="#bdc3c7"/>
  <text x="280" y="120" font-size="11" fill="#555" text-anchor="middle">B</text>
  <!-- Option C wrong: flag on left -->
  <rect x="340" y="40" width="50" height="60" fill="#95a5a6" rx="3"/>
  <polygon points="340,40 320,50 340,60" fill="#bdc3c7"/>
  <text x="365" y="120" font-size="11" fill="#555" text-anchor="middle">C</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','Same as original']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Matrices — SVG pictorial questions
-- ============================================================

-- Q6: 2x2 matrix with shapes
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Look at the 2×2 grid. What shape completes the bottom-right cell?',
'Row 1: circle, square. Row 2: filled circle, ?. The rule is: row 2 shapes are filled versions of row 1 shapes. So the missing shape is a filled square.',
'Each shape in row 2 is a filled (black) version of the shape above it.',
2, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 300 200" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="300" height="200" fill="#f8f9fa" rx="8"/>
  <!-- Grid lines -->
  <rect x="30" y="20" width="120" height="160" fill="white" stroke="#555" stroke-width="2" rx="4"/>
  <line x1="90" y1="20" x2="90" y2="180" stroke="#555" stroke-width="2"/>
  <line x1="30" y1="100" x2="150" y2="100" stroke="#555" stroke-width="2"/>
  <!-- Row 1, Col 1: outline circle -->
  <circle cx="60" cy="60" r="22" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <!-- Row 1, Col 2: outline square -->
  <rect x="98" y="38" width="44" height="44" fill="white" stroke="#2c3e50" stroke-width="2.5" rx="2"/>
  <!-- Row 2, Col 1: filled circle -->
  <circle cx="60" cy="140" r="22" fill="#2c3e50"/>
  <!-- Row 2, Col 2: question mark -->
  <text x="120" y="148" font-size="30" fill="#e74c3c" text-anchor="middle">?</text>
  <!-- Options -->
  <text x="175" y="40" font-size="12" fill="#555" font-weight="bold">Options:</text>
  <rect x="175" y="50" width="35" height="35" fill="#2c3e50" rx="2"/>
  <text x="193" y="100" font-size="10" fill="#555" text-anchor="middle">A</text>
  <rect x="225" y="50" width="35" height="35" fill="white" stroke="#2c3e50" stroke-width="2" rx="2"/>
  <text x="243" y="100" font-size="10" fill="#555" text-anchor="middle">B</text>
  <circle cx="193" cy="140" r="17" fill="#2c3e50"/>
  <text x="193" y="170" font-size="10" fill="#555" text-anchor="middle">C</text>
  <circle cx="243" cy="140" r="17" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <text x="243" y="170" font-size="10" fill="#555" text-anchor="middle">D</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A — filled square','B — outline square','C — filled circle','D — outline circle']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- Q7: 3x3 matrix dots
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'The 3×3 grid follows a rule. How many dots should go in the bottom-right cell marked ?',
'Each row''s dots increase by 1 across each column (col1=1,col2=2,col3=3) AND each column adds 1 going down (row1=1,row2=2,row3=3). The cell at row 3, col 3 = 3+3-1=5? Actually looking at it as row×col: 1×1=1, 1×2=2, 1×3=3, 2×1=2, 2×2=4, 2×3=6, 3×1=3, 3×2=6, 3×3=9. The missing value is 9.',
'Multiply the row number by the column number.',
3, 'Numerical', 'CEM',
'<svg viewBox="0 0 260 220" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="260" height="220" fill="#f8f9fa" rx="8"/>
  <rect x="20" y="20" width="220" height="185" fill="white" stroke="#555" stroke-width="2" rx="4"/>
  <!-- Grid lines -->
  <line x1="93" y1="20" x2="93" y2="205" stroke="#555" stroke-width="1.5"/>
  <line x1="167" y1="20" x2="167" y2="205" stroke="#555" stroke-width="1.5"/>
  <line x1="20" y1="82" x2="240" y2="82" stroke="#555" stroke-width="1.5"/>
  <line x1="20" y1="143" x2="240" y2="143" stroke="#555" stroke-width="1.5"/>
  <!-- Row 1: 1 dot, 2 dots, 3 dots -->
  <circle cx="56" cy="51" r="6" fill="#2c3e50"/>
  <circle cx="117" cy="46" r="6" fill="#2c3e50"/><circle cx="133" cy="46" r="6" fill="#2c3e50"/>
  <circle cx="178" cy="46" r="6" fill="#2c3e50"/><circle cx="194" cy="46" r="6" fill="#2c3e50"/><circle cx="210" cy="46" r="6" fill="#2c3e50"/>
  <!-- Row 2: 2 dots, 4 dots, 6 dots -->
  <circle cx="49" cy="107" r="6" fill="#2c3e50"/><circle cx="65" cy="107" r="6" fill="#2c3e50"/>
  <circle cx="108" cy="102" r="6" fill="#2c3e50"/><circle cx="124" cy="102" r="6" fill="#2c3e50"/>
  <circle cx="108" cy="118" r="6" fill="#2c3e50"/><circle cx="124" cy="118" r="6" fill="#2c3e50"/>
  <circle cx="175" cy="102" r="6" fill="#2c3e50"/><circle cx="191" cy="102" r="6" fill="#2c3e50"/><circle cx="207" cy="102" r="6" fill="#2c3e50"/>
  <circle cx="175" cy="118" r="6" fill="#2c3e50"/><circle cx="191" cy="118" r="6" fill="#2c3e50"/><circle cx="207" cy="118" r="6" fill="#2c3e50"/>
  <!-- Row 3: 3 dots, 6 dots, ? -->
  <circle cx="42" cy="163" r="5" fill="#2c3e50"/><circle cx="56" cy="163" r="5" fill="#2c3e50"/><circle cx="70" cy="163" r="5" fill="#2c3e50"/>
  <circle cx="105" cy="158" r="5" fill="#2c3e50"/><circle cx="120" cy="158" r="5" fill="#2c3e50"/><circle cx="135" cy="158" r="5" fill="#2c3e50"/>
  <circle cx="105" cy="174" r="5" fill="#2c3e50"/><circle cx="120" cy="174" r="5" fill="#2c3e50"/><circle cx="135" cy="174" r="5" fill="#2c3e50"/>
  <!-- Question cell bottom-right -->
  <rect x="167" y="143" width="73" height="62" fill="#fff9e6"/>
  <text x="204" y="181" font-size="30" fill="#e74c3c" text-anchor="middle">?</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '9', true, 1 FROM q;

-- ============================================================
-- Odd Shape Out — SVG pictorial questions
-- ============================================================

-- Q8: Four shapes, one without a dot
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Three of these shapes follow the same rule. Which is the odd one out?',
'Shapes A, B, and D all contain a small black dot inside. Shape C has no dot inside — it is the odd one out.',
'Look carefully inside each shape for a small dot.',
1, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 480 140" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="140" fill="#f8f9fa" rx="8"/>
  <!-- Shape A: circle with dot -->
  <circle cx="60" cy="65" r="40" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <circle cx="60" cy="65" r="7" fill="#2c3e50"/>
  <text x="60" y="120" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">A</text>
  <!-- Shape B: square with dot -->
  <rect x="130" y="25" width="80" height="80" fill="white" stroke="#2c3e50" stroke-width="2.5" rx="3"/>
  <circle cx="170" cy="65" r="7" fill="#2c3e50"/>
  <text x="170" y="120" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">B</text>
  <!-- Shape C: triangle WITHOUT dot (odd one out) -->
  <polygon points="290,25 250,105 330,105" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <text x="290" y="120" font-size="13" fill="#e74c3c" text-anchor="middle" font-weight="bold">C</text>
  <!-- Shape D: pentagon with dot -->
  <polygon points="410,25 440,48 428,82 392,82 380,48" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <circle cx="410" cy="58" r="7" fill="#2c3e50"/>
  <text x="410" y="120" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">D</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','D']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- Q9: Shapes with different shading rule
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Three shapes follow the same shading rule. Which one is the odd one out?',
'Shapes A, B, and D are all shaded on the left half only. Shape C is shaded on the right half — it breaks the rule and is the odd one out.',
'Look at which side of each shape is shaded.',
2, 'Multiple Choice', 'CEM',
'<svg viewBox="0 0 480 140" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="140" fill="#f8f9fa" rx="8"/>
  <!-- Shape A: left-half shaded square -->
  <rect x="20" y="25" width="80" height="80" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <rect x="20" y="25" width="40" height="80" fill="#2c3e50"/>
  <rect x="20" y="25" width="80" height="80" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="60" y="120" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">A</text>
  <!-- Shape B: left-half shaded circle -->
  <circle cx="170" cy="65" r="40" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <path d="M170,25 A40,40 0 0,0 170,105 Z" fill="#2c3e50"/>
  <circle cx="170" cy="65" r="40" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="170" y="120" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">B</text>
  <!-- Shape C: RIGHT-half shaded triangle (ODD ONE OUT) -->
  <polygon points="280,25 240,105 320,105" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <polygon points="280,25 280,105 320,105" fill="#2c3e50"/>
  <polygon points="280,25 240,105 320,105" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="280" y="120" font-size="13" fill="#e74c3c" text-anchor="middle" font-weight="bold">C</text>
  <!-- Shape D: left-half shaded pentagon -->
  <polygon points="410,25 440,48 428,82 392,82 380,48" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <polygon points="410,25 410,82 392,82 380,48" fill="#2c3e50"/>
  <polygon points="410,25 440,48 428,82 392,82 380,48" fill="none" stroke="#2c3e50" stroke-width="2"/>
  <text x="410" y="120" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">D</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','D']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Complete the Series — SVG pictorial questions
-- ============================================================

-- Q10: Shape series with size and fill changes
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'What shape completes the series?',
'The pattern alternates: outline shape → filled shape, and each pair the size grows. Step 1: small outline circle. Step 2: small filled circle. Step 3: medium outline circle. Step 4: medium filled circle. Step 5: large outline circle. The missing shape is a large FILLED circle.',
'Size grows every two steps; fill alternates outline/filled each step.',
3, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 520 130" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="520" height="130" fill="#f8f9fa" rx="8"/>
  <!-- Step 1: small outline circle -->
  <circle cx="45" cy="65" r="18" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <text x="45" y="100" font-size="10" fill="#666" text-anchor="middle">1</text>
  <!-- Step 2: small filled circle -->
  <circle cx="115" cy="65" r="18" fill="#2c3e50"/>
  <text x="115" y="100" font-size="10" fill="#666" text-anchor="middle">2</text>
  <!-- Step 3: medium outline circle -->
  <circle cx="195" cy="65" r="27" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <text x="195" y="105" font-size="10" fill="#666" text-anchor="middle">3</text>
  <!-- Step 4: medium filled circle -->
  <circle cx="275" cy="65" r="27" fill="#2c3e50"/>
  <text x="275" y="105" font-size="10" fill="#666" text-anchor="middle">4</text>
  <!-- Step 5: large outline circle -->
  <circle cx="365" cy="65" r="38" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <text x="365" y="115" font-size="10" fill="#666" text-anchor="middle">5</text>
  <!-- Step 6: question -->
  <rect x="420" y="15" width="85" height="100" fill="white" stroke="#e74c3c" stroke-width="2" rx="4" stroke-dasharray="6,3"/>
  <text x="463" y="72" font-size="32" fill="#e74c3c" text-anchor="middle">?</text>
  <text x="463" y="125" font-size="10" fill="#666" text-anchor="middle">6</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Large outline circle','Large filled circle','Medium filled circle','Large filled square']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Similarities and Differences — SVG
-- ============================================================

-- Q11: Two shapes compared
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Look at Shape A and Shape B. What is DIFFERENT between them?',
'Shape A is a large black square. Shape B is a large white (outline) square. The only difference is the fill/colour — both are the same size and type (square).',
'Compare size, shape type, and fill/colour carefully.',
1, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 320 140" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="320" height="140" fill="#f8f9fa" rx="8"/>
  <!-- Shape A: large filled black square -->
  <rect x="30" y="25" width="90" height="90" fill="#2c3e50" rx="3"/>
  <text x="75" y="130" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">A</text>
  <!-- VS label -->
  <text x="160" y="78" font-size="16" fill="#888" text-anchor="middle" font-weight="bold">vs</text>
  <!-- Shape B: large outline white square -->
  <rect x="200" y="25" width="90" height="90" fill="white" stroke="#2c3e50" stroke-width="3" rx="3"/>
  <text x="245" y="130" font-size="13" fill="#555" text-anchor="middle" font-weight="bold">B</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Size','Shape type','Fill (one is black, one is outline)','Number of sides']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Figure Classification — SVG
-- ============================================================

-- Q12: Which shape belongs in the group
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'The box contains shapes that all follow the same rule. Which of the four options also follows the rule and belongs in the box?',
'All shapes in the box are filled (black) and have exactly 4 sides. Option A is a filled quadrilateral (rhombus) — it follows both rules. Option B is an outline shape. Option C is a triangle (3 sides). Option D is filled but has 6 sides.',
'Look for a shape that is filled AND has exactly 4 sides.',
2, 'Multiple Choice', 'CEM',
'<svg viewBox="0 0 480 180" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="180" fill="#f8f9fa" rx="8"/>
  <!-- Group box -->
  <rect x="10" y="10" width="190" height="100" fill="white" stroke="#2c3e50" stroke-width="2" rx="6"/>
  <text x="105" y="8" font-size="10" fill="#2c3e50" text-anchor="middle" font-weight="bold">GROUP</text>
  <!-- Filled square in group -->
  <rect x="25" y="25" width="45" height="45" fill="#2c3e50" rx="2"/>
  <!-- Filled rectangle in group -->
  <rect x="85" y="30" width="60" height="35" fill="#2c3e50" rx="2"/>
  <!-- Filled trapezium in group -->
  <polygon points="30,90 80,90 70,70 40,70" fill="#2c3e50"/>
  <!-- Filled parallelogram in group -->
  <polygon points="95,90 155,90 145,70 85,70" fill="#2c3e50"/>
  <!-- Options label -->
  <text x="245" y="20" font-size="11" fill="#555" font-weight="bold">Which belongs?</text>
  <!-- Option A: filled rhombus (CORRECT) -->
  <polygon points="255,70 280,40 305,70 280,100" fill="#27ae60"/>
  <text x="280" y="120" font-size="11" fill="#555" text-anchor="middle" font-weight="bold">A ✓</text>
  <!-- Option B: outline square (wrong - not filled) -->
  <rect x="325" y="40" width="45" height="45" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <text x="348" y="120" font-size="11" fill="#555" text-anchor="middle" font-weight="bold">B</text>
  <!-- Option C: filled triangle (wrong - 3 sides) -->
  <polygon points="255,155 235,170 275,170" fill="#95a5a6"/>
  <text x="255" y="178" font-size="11" fill="#555" text-anchor="middle" font-weight="bold">C</text>
  <!-- Option D: filled hexagon (wrong - 6 sides) -->
  <polygon points="370,140 390,130 410,140 410,158 390,168 370,158" fill="#95a5a6"/>
  <text x="390" y="178" font-size="11" fill="#555" text-anchor="middle" font-weight="bold">D</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A — filled rhombus','B — outline square','C — filled triangle','D — filled hexagon']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Spatial Reasoning — SVG
-- ============================================================

-- Q13: Count the cubes
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'How many cubes are used to make this 3D structure? (Count all cubes, including hidden ones.)',
'Bottom layer: 2×2 = 4 cubes. Top layer: 1 cube in the back-left position. Total = 4 + 1 = 5 cubes.',
'Count each layer separately, including any cubes hidden behind others.',
2, 'Numerical', 'GL',
'<svg viewBox="0 0 300 200" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="300" height="200" fill="#f8f9fa" rx="8"/>
  <!-- Isometric cube drawing -->
  <!-- Bottom layer: 2x2 grid of cubes -->
  <!-- Cube front-left bottom -->
  <polygon points="50,140 90,120 90,160 50,180" fill="#5dade2" stroke="white" stroke-width="1"/>
  <polygon points="90,120 130,140 130,180 90,160" fill="#2e86c1" stroke="white" stroke-width="1"/>
  <polygon points="50,140 90,120 130,140 90,160" fill="#85c1e9" stroke="white" stroke-width="1"/>
  <!-- Cube front-right bottom -->
  <polygon points="90,140 130,120 130,160 90,180" fill="#5dade2" stroke="white" stroke-width="1"/>
  <polygon points="130,120 170,140 170,180 130,160" fill="#2e86c1" stroke="white" stroke-width="1"/>
  <polygon points="90,140 130,120 170,140 130,160" fill="#85c1e9" stroke="white" stroke-width="1"/>
  <!-- Cube back-left bottom -->
  <polygon points="50,100 90,80 90,120 50,140" fill="#5dade2" stroke="white" stroke-width="1"/>
  <polygon points="90,80 130,100 130,140 90,120" fill="#2e86c1" stroke="white" stroke-width="1"/>
  <polygon points="50,100 90,80 130,100 90,120" fill="#85c1e9" stroke="white" stroke-width="1"/>
  <!-- Cube back-right bottom -->
  <polygon points="90,100 130,80 130,120 90,140" fill="#5dade2" stroke="white" stroke-width="1"/>
  <polygon points="130,80 170,100 170,140 130,120" fill="#2e86c1" stroke="white" stroke-width="1"/>
  <polygon points="90,100 130,80 170,100 130,120" fill="#85c1e9" stroke="white" stroke-width="1"/>
  <!-- Top cube (back-left) -->
  <polygon points="50,60 90,40 90,80 50,100" fill="#5dade2" stroke="white" stroke-width="1"/>
  <polygon points="90,40 130,60 130,100 90,80" fill="#2e86c1" stroke="white" stroke-width="1"/>
  <polygon points="50,60 90,40 130,60 90,80" fill="#85c1e9" stroke="white" stroke-width="1"/>
  <text x="200" y="120" font-size="14" fill="#555">Total cubes = ?</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '5', true, 1 FROM q;

-- ============================================================
-- Nets of 3D Shapes — SVG
-- ============================================================

-- Q14: Which net folds to a cube
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Which of these nets can be folded to make a cube?',
'Net A is the classic cross-shaped net with 6 squares that folds into a cube. Net B has squares arranged in an L-shape — it cannot fold into a cube. Net C has only 5 squares — not enough for a cube.',
'A cube has 6 faces — the net must have exactly 6 squares arranged so no two overlap when folded.',
2, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 480 160" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="160" fill="#f8f9fa" rx="8"/>
  <!-- Net A: correct cross net -->
  <rect x="45" y="10" width="30" height="30" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <rect x="15" y="40" width="30" height="30" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <rect x="45" y="40" width="30" height="30" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <rect x="75" y="40" width="30" height="30" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <rect x="45" y="70" width="30" height="30" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <rect x="45" y="100" width="30" height="30" fill="white" stroke="#2c3e50" stroke-width="2"/>
  <text x="60" y="148" font-size="13" fill="#27ae60" text-anchor="middle" font-weight="bold">A ✓</text>
  <!-- Net B: invalid L-shape net -->
  <rect x="185" y="10" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="185" y="40" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="185" y="70" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="215" y="70" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="215" y="100" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="185" y="100" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <text x="210" y="148" font-size="13" fill="#95a5a6" text-anchor="middle" font-weight="bold">B ✗</text>
  <!-- Net C: only 5 squares (invalid) -->
  <rect x="335" y="25" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="305" y="55" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="335" y="55" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="365" y="55" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <rect x="335" y="85" width="30" height="30" fill="white" stroke="#95a5a6" stroke-width="2"/>
  <text x="348" y="148" font-size="13" fill="#95a5a6" text-anchor="middle" font-weight="bold">C ✗</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','None of them']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Codes and Rules — SVG
-- ============================================================

-- Q15: Shape coding system
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, image_description, is_active)
SELECT st.id,
'Each shape is given a two-letter code. The first letter shows the shape type, the second shows fill. Study the examples then answer: what is the code for the shape marked ?',
'From the examples: C = circle, S = square, T = triangle. F = filled (black), O = outline (white). The shape marked ? is a filled triangle → code TF.',
'Identify the shape type (first letter) and whether it is filled or outline (second letter).',
2, 'Multiple Choice', 'GL',
'<svg viewBox="0 0 480 180" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
  <rect width="480" height="180" fill="#f8f9fa" rx="8"/>
  <text x="240" y="18" font-size="12" fill="#333" text-anchor="middle" font-weight="bold">Shape Coding Examples</text>
  <!-- CF: filled circle -->
  <circle cx="50" cy="70" r="28" fill="#2c3e50"/>
  <text x="50" y="115" font-size="13" fill="#2c3e50" text-anchor="middle" font-weight="bold">CF</text>
  <!-- CO: outline circle -->
  <circle cx="130" cy="70" r="28" fill="white" stroke="#2c3e50" stroke-width="2.5"/>
  <text x="130" y="115" font-size="13" fill="#2c3e50" text-anchor="middle" font-weight="bold">CO</text>
  <!-- SF: filled square -->
  <rect x="172" y="42" width="56" height="56" fill="#2c3e50" rx="2"/>
  <text x="200" y="115" font-size="13" fill="#2c3e50" text-anchor="middle" font-weight="bold">SF</text>
  <!-- SO: outline square -->
  <rect x="252" y="42" width="56" height="56" fill="white" stroke="#2c3e50" stroke-width="2.5" rx="2"/>
  <text x="280" y="115" font-size="13" fill="#2c3e50" text-anchor="middle" font-weight="bold">SO</text>
  <!-- Divider -->
  <line x1="340" y1="30" x2="340" y2="130" stroke="#ccc" stroke-width="1.5" stroke-dasharray="4,3"/>
  <text x="400" y="35" font-size="12" fill="#e74c3c" text-anchor="middle" font-weight="bold">What is this?</text>
  <!-- Question shape: filled triangle -->
  <polygon points="400,50 370,110 430,110" fill="#2c3e50"/>
  <text x="400" y="140" font-size="20" fill="#e74c3c" text-anchor="middle" font-weight="bold">?</text>
</svg>',
true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TO','CF','TF','SF']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- Final sequence fix
SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

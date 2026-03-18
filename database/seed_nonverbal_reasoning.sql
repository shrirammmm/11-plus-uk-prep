-- ============================================================
-- SEED: Non-Verbal Reasoning (subject_id = 4, topic_id = 32)
-- Run AFTER seed_verbal_reasoning.sql
-- ============================================================

-- Fix sequences before starting
SELECT setval('subtopics_id_seq', (SELECT MAX(id) FROM subtopics));
SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

-- ============================================================
-- SUBTOPICS for Non-Verbal Reasoning (topic_id = 32)
-- ============================================================
INSERT INTO subtopics (topic_id, name) VALUES
(32, 'Similarities and Differences'),
(32, 'Pattern Sequences'),
(32, 'Matrices'),
(32, 'Reflections and Rotations'),
(32, 'Odd Shape Out'),
(32, 'Codes and Rules'),
(32, 'Nets of 3D Shapes'),
(32, 'Spatial Reasoning'),
(32, 'Figure Classification'),
(32, 'Complete the Series');

-- ============================================================
-- Get the new subtopic IDs to use in questions
-- We use a subquery approach to dynamically reference them
-- ============================================================

-- QUESTIONS: Similarities and Differences
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Look at these four shapes: Circle, Oval, Square, Ellipse. Which one is different from the others?', 'Circle, oval, and ellipse are all curved shapes with no corners. A square has four straight sides and four corners.', 'Think about which shape has corners.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Circle','Oval','Square','Ellipse']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which feature do a square, rectangle, and rhombus ALL share?', 'All three shapes have exactly four sides — they are all quadrilaterals.', 'Count the sides of each shape.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['All sides equal','Four right angles','Four sides','Two pairs of parallel sides']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shape A: large black triangle. Shape B: small black triangle. Shape C: large white square. What is the same about Shape A and Shape B?', 'Both A and B are black triangles — they share the same shape (triangle) and colour (black), only size differs.', 'Compare the colour and shape type.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Size','Colour and shape','Number of sides only','None of the above']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which property is shared by ALL regular polygons?', 'A regular polygon has all sides equal AND all angles equal — both properties together define a regular polygon.', 'Think about what makes a polygon "regular".', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['All angles are 90°','All sides and angles are equal','They have more than 4 sides','They are always symmetrical in one way only']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shapes P, Q and R each have a dot inside. Shape S has no dot. What is different about shape S?', 'Shapes P, Q, and R all contain a dot inside them. Shape S does not have a dot — this is what makes it different.', 'Look at what is inside each shape.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Its colour','Its size','It has no dot inside','Its number of sides']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A pentagon and a hexagon are similar in which way?', 'Both a pentagon and hexagon are polygons — closed shapes made of straight lines. They differ in the number of sides (5 vs 6).', 'Think about what both shapes have in common.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Both have 6 sides','Both are polygons','Both have equal angles','Both have 5 sides']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Four figures each contain two shapes. In three of them, the inner shape is smaller than the outer shape. In one, both shapes are the same size. Which rule breaks the pattern?', 'The rule is: inner shape is smaller than outer shape. The figure where both shapes are the same size breaks this rule.', 'Look at the size relationship between inner and outer shapes.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Different colours','Same size inner and outer','Different shapes','Rotated outer shape']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which two shapes are most similar? Triangle with 3cm sides, triangle with 5cm sides, square with 3cm sides, circle.', 'Both triangles are the same type of shape (triangles) — they have the same number of sides and angles, just different sizes.', 'Focus on shape type, not size.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Triangle 3cm and Square 3cm','Triangle 3cm and Triangle 5cm','Square 3cm and Circle','Triangle 5cm and Circle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a set of shapes, all except one have shading on the left half only. What is the odd one out likely to be?', 'If all shapes follow the rule "shading on left half only", then the one that breaks the rule has shading on the right half, or is fully shaded, or unshaded.', 'Look for the shape that does not follow the shading rule.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Shading on left half','Shading on right half','No shading at all','Different size']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Similarities and Differences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'How many lines of symmetry does a regular hexagon have?', 'A regular hexagon has 6 lines of symmetry — one through each pair of opposite vertices and one through each pair of opposite edge midpoints.', 'Think about how many ways you can fold a regular hexagon so both halves match.', 3, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '6', true, 1 FROM q;

-- QUESTIONS: Pattern Sequences
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a pattern: ○ ● ○ ● ○ ___, what comes next?', 'The pattern alternates between empty circle and filled circle: ○ ● ○ ● ○ ● — the next is a filled circle.', 'What is the repeating rule?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['○ (empty circle)','● (filled circle)','□ (square)','△ (triangle)']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A sequence of shapes goes: 1 dot, 2 dots, 4 dots, 8 dots, ___. How many dots come next?', 'The number of dots doubles each time: 1, 2, 4, 8, 16.', 'What is being done to the number of dots each time?', 2, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '16', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A sequence of shapes rotates 45° clockwise each step. If the arrow starts pointing UP (north), which direction does it point after 4 steps?', 'Starting at north, 4 × 45° = 180°. After 4 clockwise 45° turns, the arrow points SOUTH (down).', 'Multiply 45° by 4 to find total rotation.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['East','West','South','North-East']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A pattern has: 1 black square, 3 black squares, 5 black squares, 7 black squares. How many black squares come next?', 'The sequence increases by 2 each time (odd numbers): 1, 3, 5, 7, 9.', 'Add the same number each time.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '9', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape sequence goes: triangle, square, pentagon, hexagon, ___. What comes next?', 'The number of sides increases by 1 each time: 3, 4, 5, 6, 7. The next shape is a heptagon (7 sides).', 'Count the sides: how many sides does each shape add?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Octagon (8 sides)','Heptagon (7 sides)','Circle','Pentagon (5 sides)']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a grid pattern the shading moves one square to the right each step. If it starts in column 1, in which column is it at step 4?', 'Starting at column 1, moving right 3 more steps: step 2 = column 2, step 3 = column 3, step 4 = column 4.', 'Count how many steps from the start.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '4', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A pattern rotates 90° clockwise each step. An arrow pointing right (→) appears at step 1. What direction does it point at step 3?', 'Step 1: → (right/east). Step 2: ↓ (down/south, +90°). Step 3: ← (left/west, +90°).', 'Each step turns 90° clockwise.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Up (north)','Down (south)','Left (west)','Right (east)']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A sequence shows shapes getting larger and darker: small white, small grey, medium grey, medium black, ___. What comes next?', 'The pattern increases size and darkness together. After medium black, the next step should be large black.', 'What happens to size and darkness each step?', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Small white','Large grey','Large black','Medium white']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A three-step repeating pattern is: △ □ ○ △ □ ○ △ □ ○ ... What is the 11th shape?', 'The pattern repeats every 3 shapes. 11 ÷ 3 = 3 remainder 2. The 2nd shape in the pattern is □ (square).', 'Divide the position by 3 and look at the remainder.', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['△ (triangle)','□ (square)','○ (circle)','△ then □']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Pattern Sequences'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a pattern each shape has one more side than the last, starting with a triangle. How many sides does the 5th shape have?', 'Triangle=3 sides. Each step adds 1: 3, 4, 5, 6, 7. The 5th shape has 7 sides (heptagon).', 'Start with 3 and add 1 for each step.', 2, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '7', true, 1 FROM q;

-- QUESTIONS: Matrices
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a 2×2 matrix: Row 1: [Circle, Square]. Row 2: [Triangle, ?]. The rule is: shapes in each row have different number of sides. What fills the gap?', 'Row 1: Circle (0 sides), Square (4 sides) — different. Row 2 needs Triangle (3 sides) and something different from 3. A pentagon (5 sides) fits.', 'The shapes in each row must have a different number of sides.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Triangle','Pentagon','Another triangle','Circle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a 3×3 matrix, each row contains one small, one medium, and one large shape. Each column contains one black, one grey, and one white shape. The bottom-right cell has a large shape. What colour must it be?', 'Each column must have all three colours. If two cells in the column already have two colours, the third must be the remaining colour. Without seeing which colours are used, the logic narrows it to the missing colour.', 'Use elimination — which colour is missing from that column?', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Black','Grey','White','It depends on the column']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A 2×2 matrix shows: [1 dot, 2 dots / 3 dots, ?]. What belongs in the missing cell?', 'The dots increase: 1, 2, 3, 4. The missing cell has 4 dots.', 'Count the dots — what is the pattern?', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '4', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a matrix, shapes in each row all have the same colour but different sizes. Shapes in each column are the same size but different colours. The top-left is a large black circle. What is the top-right cell likely to contain?', 'The top row has large shapes (same size as top-left). Each column has different colours, so if top-left is black and there is another colour in the top-middle, the top-right gets the remaining colour but stays large.', 'Same row = same colour. Same column = same size.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Small black circle','Large black circle','Large white circle','Small white circle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A matrix follows the rule: each row''s shapes rotate 90° clockwise from left to right. An arrow points UP in column 1. What direction does it point in column 3?', 'Column 1: UP. Column 2: +90° = RIGHT. Column 3: +90° = DOWN.', 'Apply 90° clockwise rotation twice.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Up','Left','Down','Right']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a 3×3 grid, each row adds one extra dot: Row 1 has 1 dot, Row 2 has 2 dots, Row 3 has 3 dots. Each column also has a different shade. How many dots does Row 3, Column 2 have?', 'Row 3 has 3 dots regardless of column — the row rule determines the number of dots.', 'What determines the number of dots — the row or the column?', 2, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '3', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A matrix rule states: combining row colour and column shape gives a unique cell. Row colours are Red, Blue. Column shapes are Triangle, Square. What is the cell for Blue row and Triangle column?', 'Each cell is uniquely defined by its row and column. Blue row + Triangle column = Blue Triangle.', 'Simply combine the row property with the column property.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Red Triangle','Red Square','Blue Square','Blue Triangle']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a matrix: Row 1 = [△, △△, △△△]. Row 2 = [□, □□, □□□]. Row 3 = [?, □□, ○○○]. What shape belongs in Row 3, Column 1?', 'Columns 2 and 3 of Row 3 show □□ and ○○○ — but the pattern in Row 3 should be circles following the column 3 pattern. Actually Row 1 uses triangles throughout, Row 2 uses squares. Row 3 should use circles: ○, ○○, ○○○. Row 3, Column 1 = single circle.', 'Each row uses one type of shape throughout.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['△ (triangle)','□ (square)','○ (circle)','○○ (two circles)']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A matrix rule: the number in each cell equals the row number multiplied by the column number. What is the value in Row 3, Column 4?', '3 × 4 = 12. The value in Row 3, Column 4 is 12.', 'Multiply the row number by the column number.', 2, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '12', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Matrices'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a 3×3 matrix every shape in Row 2 has a line of symmetry, but shapes in Row 1 do not. A square appears in Row 1. Would a rectangle fit in Row 2?', 'A rectangle has 2 lines of symmetry — so it does have lines of symmetry and would fit the Row 2 rule.', 'Does a rectangle have a line of symmetry?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Yes, because a rectangle has lines of symmetry','No, because rectangles have no symmetry','Yes, because all quadrilaterals fit Row 2','No, because only circles have symmetry']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- QUESTIONS: Reflections and Rotations
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape is reflected in a vertical mirror line. The original points LEFT. Which way does the reflected shape point?', 'When reflected in a vertical mirror line, left becomes right and right becomes left. The reflected shape points RIGHT.', 'Think about what happens when you look in a mirror — left and right swap.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Left','Right','Up','Down']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape is rotated 180°. An arrow originally points up-right (north-east). Where does it point after rotation?', 'A 180° rotation reverses direction completely. North-east becomes south-west.', 'A 180° rotation turns a shape to face the opposite direction.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['North-west','South-east','South-west','North-east (unchanged)']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shape A is reflected in a horizontal mirror line. The top of Shape A has a dot. Where is the dot in the reflected shape?', 'When reflected in a horizontal mirror line, top becomes bottom and bottom becomes top. The dot moves to the bottom of the reflected shape.', 'Think about what a horizontal mirror line does to top and bottom.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Still at the top','At the bottom','On the left','On the right']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A letter P is reflected in a vertical mirror. What does the reflection look like?', 'Reflecting P in a vertical mirror flips it left-to-right, producing a reversed P — sometimes shown as ꟼ or a backwards P.', 'What happens to letters when you look at them in a mirror?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['P (unchanged)','A backwards P (mirror image)','An upside-down P','The letter d']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape is rotated 90° anti-clockwise. An arrow pointing RIGHT (east) now points in which direction?', '90° anti-clockwise from east is north (up). Rotating anti-clockwise: E→N→W→S.', 'Anti-clockwise rotation: East turns to North.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['South','North','West','East']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A triangle with the point at the top is rotated 180°. Where is the point after rotation?', '180° rotation flips the triangle completely — the point that was at the top is now at the bottom.', 'A 180° rotation turns the shape upside down.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Still at the top','At the bottom','On the left','On the right']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'How many degrees is a full rotation?', 'A full rotation (one complete turn) is 360 degrees.', 'Think about how many degrees are in a full circle.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '360', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which letter looks the same when reflected in a vertical mirror line?', 'The letter A has a vertical line of symmetry — the left and right halves are mirror images of each other.', 'Which letter is symmetrical left-to-right?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','G']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape is rotated 270° clockwise. This is the same as a rotation of how many degrees anti-clockwise?', '270° clockwise = 360° − 270° = 90° anti-clockwise. They reach the same final position.', 'Think about how clockwise and anti-clockwise rotations relate.', 3, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '90', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Reflections and Rotations'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape reflected in a diagonal mirror line (top-left to bottom-right) has its top-left corner become which corner in the reflection?', 'Reflecting in a diagonal mirror (top-left to bottom-right / y=x line) swaps x and y coordinates. The top-left corner maps to the top-left... actually top-left (small x, large y) → (large y, small x) = bottom-right area. The top-left corner becomes the bottom-right corner.', 'Think about how a diagonal mirror swaps position.', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Top-right','Bottom-left','Bottom-right','Top-left (unchanged)']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- QUESTIONS: Odd Shape Out
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Four shapes all have a right angle except one. Which is the odd one out: Right-angle triangle, Square, Pentagon, Rectangle?', 'Right-angle triangle, square, and rectangle all contain at least one right angle. A regular pentagon has no right angles (each interior angle is 108°).', 'Which shape does not have a 90° corner?', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Right-angle triangle','Square','Pentagon','Rectangle']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which is the odd one out? Large black circle, small black circle, large black square, large white circle.', 'Three shapes are black circles (varying in size). The large black square is the odd one out — it is the only non-circle.', 'Find the shape that does not belong to the same category.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Large black circle','Small black circle','Large black square','Large white circle']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'All shapes have 4 sides except one. Circle, Square, Rectangle, Rhombus, Trapezium — which is the odd one out?', 'A circle has no sides — it is a curved shape. All the others are quadrilaterals with 4 straight sides.', 'Which shape has no straight sides at all?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Square','Circle','Rhombus','Trapezium']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Four shapes each contain a small triangle inside them, except one. Which is the odd one out? A: big triangle with small triangle inside. B: circle with small triangle inside. C: square with small circle inside. D: pentagon with small triangle inside.', 'Shapes A, B, and D all contain a small triangle inside. Shape C contains a small circle inside — it is the odd one out.', 'Look at the shape inside each figure.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','D']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'All shapes are symmetrical except one. Equilateral triangle, Regular pentagon, Scalene triangle, Square — which is the odd one out?', 'An equilateral triangle, regular pentagon, and square all have lines of symmetry. A scalene triangle has no lines of symmetry — all three sides and angles are different.', 'Which triangle has no equal sides or angles?', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Equilateral triangle','Regular pentagon','Scalene triangle','Square']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'All shapes are shaded on the right side except one. Which is the odd one out? A: right-shaded square. B: right-shaded triangle. C: left-shaded circle. D: right-shaded pentagon.', 'A, B, and D are all shaded on the right. C is shaded on the left — it is the odd one out.', 'Look at which side is shaded.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','D']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Three shapes have an even number of sides. Which is the odd one out? Hexagon, Quadrilateral, Triangle, Octagon.', 'Hexagon=6 sides (even), Quadrilateral=4 sides (even), Octagon=8 sides (even). Triangle=3 sides (odd) — it is the odd one out.', 'Count the sides and check if the number is odd or even.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Hexagon','Quadrilateral','Triangle','Octagon']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Four groups of shapes each have 3 shapes. Groups A, B, D have shapes of the same type. Group C has mixed shapes. Which group is the odd one out?', 'Groups A, B, and D follow the rule: all shapes in the group are the same type. Group C breaks this rule with mixed shapes.', 'Which group does not follow the "all shapes the same type" rule?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Group A','Group B','Group C','Group D']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which 3D shape is the odd one out? Cube, Cuboid, Cylinder, Pyramid.', 'Cube, cuboid, and pyramid all have flat faces only. A cylinder has two flat circular faces AND a curved surface — making it the odd one out.', 'Which shape has a curved surface?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cube','Cuboid','Cylinder','Pyramid']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Odd Shape Out'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'All figures have the inner shape touching the outer shape''s border, except one. Which is the odd one out? A: circle-in-circle touching border. B: triangle-in-square touching border. C: circle-in-square floating in the middle. D: square-in-pentagon touching border.', 'A, B, and D all have the inner shape touching the outer border. C has the inner shape floating in the middle without touching — it is the odd one out.', 'Does the inner shape touch the outer border in each figure?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','D']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- QUESTIONS: Nets of 3D Shapes
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'How many faces does a cube have?', 'A cube has 6 faces — top, bottom, front, back, left side, and right side. All faces are squares.', 'Think about all the flat surfaces of a cube.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '6', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A net of a cube has 6 squares. If one square is the top and the square directly below it is the front, what is the square directly opposite the top?', 'In a cube, opposite faces are always across from each other. The bottom face is directly opposite the top face.', 'Which face is on the opposite side from the top?', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Front','Back','Bottom','Side']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Which 3D shape is made from a net of 2 circles and 1 rectangle?', 'A cylinder''s net consists of 2 circular end caps and 1 rectangular curved surface (when unrolled).', 'Think about unrolling a tin can.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cone','Sphere','Cylinder','Cuboid']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A net consists of 1 square in the centre with 4 triangles attached to each side. What 3D shape does it make?', 'A square base with 4 triangular faces meeting at a point makes a square-based pyramid.', 'What shape has a square base and triangular sides meeting at a point?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cube','Tetrahedron','Square-based pyramid','Triangular prism']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'How many edges does a cuboid have?', 'A cuboid has 12 edges: 4 along the top, 4 along the bottom, and 4 vertical edges connecting them.', 'Count the edges along the top, bottom, and sides.', 2, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '12', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A net has 4 rectangles and 2 squares. What shape does it make?', 'A cuboid has 6 faces: 4 rectangular faces and 2 square faces (when the cross-section is square). This makes a square prism or cuboid.', 'Think about the faces of a cuboid.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cube','Cuboid','Pyramid','Prism']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A tetrahedron (triangular pyramid) has how many faces?', 'A tetrahedron has 4 triangular faces — 1 base triangle and 3 triangular sides.', 'Think about the shape of each face of a tetrahedron.', 2, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '4', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'If you fold this net: a cross shape of 6 equal squares, what shape do you get?', 'A cross shape made of 6 equal squares is a classic net of a cube.', 'All 6 faces are equal squares — what shape is that?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cuboid','Cube','Pyramid','Prism']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A face painted red on a cube is opposite the blue face. If you can only see 3 faces at a time, can you see both the red and blue faces simultaneously?', 'Opposite faces of a cube are never visible at the same time when looking at a corner — you can only see 3 faces from any viewpoint. Red and blue being opposite means they are never seen together.', 'Can you see opposite faces of a cube at the same time?', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Yes, always','Yes, sometimes','No, never','Only from above']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Nets of 3D Shapes'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Using Euler''s formula (Faces + Vertices - Edges = 2), a shape has 6 faces and 12 edges. How many vertices does it have?', 'F + V - E = 2 → 6 + V - 12 = 2 → V = 2 + 12 - 6 = 8. The shape has 8 vertices (it is a cuboid/cube).', 'Rearrange Euler''s formula to find V.', 3, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '8', true, 1 FROM q;

-- QUESTIONS: Spatial Reasoning
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A 3D object is viewed from above. It looks like a square. Which shape could it be?', 'A cube, cuboid, or square-based pyramid all look like a square when viewed from above (bird''s eye view).', 'Think about what shape you would see looking down on each 3D object.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cylinder','Sphere','Cube','Cone']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A cylinder is viewed from the side. What shape do you see?', 'Viewed from the side, a cylinder appears as a rectangle.', 'Imagine a tin can — what does it look like from the side?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Circle','Triangle','Rectangle','Oval']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Four cubes are stacked: 1 on the bottom row, 2 in the middle, 1 on top. How many cubes are there in total?', 'Simply add them: 1 + 2 + 1 = 4 cubes in total.', 'Count all the cubes.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '4', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A puzzle piece has a tab on the right side and a blank on the top. Which piece fits to its right?', 'If a piece has a tab (bump) on the right, the piece to its right must have a blank (hole/indent) on its left side to connect.', 'Tabs and blanks must match like a lock and key.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A piece with a tab on the left','A piece with a blank on the left','A piece with a tab on both sides','A piece with no tabs or blanks']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A building is made of 3 cubes in a row on the ground, with 2 cubes stacked on top of the middle cube. How many cubes are there in total?', '3 on the ground + 2 on top of the middle = 3 + 2 = 5 cubes in total.', 'Count the ground level then the stacked level.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '5', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'If you look at a cube from directly above (plan view), how many faces are visible?', 'From directly above, you can only see the top face — 1 face is visible.', 'How many faces can you see from directly above?', 2, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '1', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape is folded in half along a vertical line and a hole is punched in the middle. When unfolded, how many holes are there?', 'When folded in half vertically and punched once, there are 2 holes when unfolded — one on each half (left and right) at the same height.', 'Think about what happens to both layers when you punch through.', 2, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '2', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A square piece of paper is folded in half twice (once horizontally, once vertically) then one corner is cut off. How many cut corners appear when unfolded?', 'Folding in half twice creates 4 layers. Cutting one corner cuts through all 4 layers, creating 4 cut corners when unfolded (one in each quadrant).', 'Count the layers created by two folds.', 3, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '4', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape seen from the front is a triangle. From the side, it is also a triangle. From above, it is a square. What 3D shape is it most likely?', 'A square-based pyramid appears triangular from the front and sides, and square from above.', 'What has a square base and triangular sides?', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cube','Cylinder','Square-based pyramid','Tetrahedron']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Spatial Reasoning'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Two identical L-shaped pieces are placed together. What shape can they form?', 'Two L-shaped (or L-tetromino) pieces can be arranged to form a 2×4 rectangle or a 2×2 square depending on their exact dimensions.', 'Try mentally rotating and flipping the pieces to fit together.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Circle','Triangle','Rectangle','Hexagon']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- QUESTIONS: Figure Classification
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Group A contains: large black shapes. Group B contains: small white shapes. Which group does a large white square belong to?', 'A large white square is large (like Group A) but white (like Group B). It does not perfectly fit either group. However, if forced to choose, size may be the primary rule — but it does not fit neatly.', 'Check which rule the shape satisfies.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Group A','Group B','Neither group','Both groups']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Group X: all shapes have an even number of sides. Group Y: all shapes have an odd number of sides. Where does a heptagon (7 sides) belong?', '7 is an odd number. A heptagon belongs in Group Y.', 'Is 7 odd or even?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Group X','Group Y','Neither','Both']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shapes in Set 1 all have at least one pair of parallel sides. Which shape does NOT belong in Set 1?', 'A parallelogram, rectangle, and trapezium all have at least one pair of parallel sides. A scalene triangle has no parallel sides and does not belong in Set 1.', 'Which shape has no parallel sides?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Parallelogram','Rectangle','Scalene triangle','Trapezium']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A set of figures all have exactly one line of symmetry. Which shape does NOT belong? Isosceles triangle, Rectangle, Kite, Scalene triangle.', 'Isosceles triangle has 1 line of symmetry ✓. A rectangle has 2 lines of symmetry ✗ (too many). A kite has 1 ✓. A scalene triangle has 0 ✗. Actually a rectangle has 2 lines so it could be excluded. Scalene triangle has 0 lines — it definitely does not belong.', 'Count the lines of symmetry for each shape.', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Isosceles triangle','Rectangle','Kite','Scalene triangle']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Class P: shapes with all sides equal. Class Q: shapes with all angles equal. Which class does a rectangle belong to?', 'A rectangle has all angles equal (4 right angles = 90° each) but sides are NOT all equal. It belongs to Class Q only.', 'Check both conditions for a rectangle.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Class P only','Class Q only','Both classes','Neither class']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'All shapes in Group Z contain a curved edge. Which belongs in Group Z? Square, Pentagon, Circle, Hexagon.', 'Only a circle has a curved edge. Squares, pentagons, and hexagons are all polygons made entirely of straight sides.', 'Which shape has no straight sides at all?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Square','Pentagon','Circle','Hexagon']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shapes are sorted into two groups: 3D and 2D. Where does a sphere belong?', 'A sphere is a 3D shape — it has volume and exists in three dimensions.', 'Is a sphere flat or does it have volume?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['2D group','3D group','Both groups','Neither group']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Two shapes are in Set A because they are both quadrilaterals with at least one pair of parallel sides. A third shape is added: a rhombus. Does it belong in Set A?', 'A rhombus is a quadrilateral with two pairs of parallel sides — it satisfies both conditions and belongs in Set A.', 'Is a rhombus a quadrilateral with parallel sides?', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Yes, it belongs in Set A','No, it does not belong','Only if all sides are equal','Only if it has right angles']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A set of figures: each has exactly 3 black dots inside. A new figure has 6 dots. Does it belong to the set?', 'The rule is exactly 3 black dots. A figure with 6 dots does not follow this rule and does not belong.', 'Does 6 equal 3?', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Yes','No','Only if the shape is correct','Yes, 6 is a multiple of 3']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Figure Classification'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Figures in Group M all have rotational symmetry of order 2 or more. Which does NOT belong? Square, Rectangle, Equilateral triangle, Scalene triangle.', 'Square: order 4 ✓. Rectangle: order 2 ✓. Equilateral triangle: order 3 ✓. Scalene triangle: order 1 (no rotational symmetry) ✗. Scalene triangle does not belong.', 'Which shape looks different after being rotated less than 360°?', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Square','Rectangle','Equilateral triangle','Scalene triangle']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

-- QUESTIONS: Complete the Series
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a series: small circle, medium circle, large circle, small square, medium square, ___. What comes next?', 'The pattern cycles: small, medium, large for each shape type. After small square and medium square comes large square.', 'The size pattern repeats: small, medium, large.', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Small square','Large square','Large circle','Medium triangle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A series shows shapes with increasing numbers of sides: 3, 4, 5, 6, ___. What number of sides comes next?', 'The series adds 1 side each time: 3, 4, 5, 6, 7. The next shape has 7 sides.', 'Add 1 to the last number.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '7', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Series: white shape, grey shape, black shape, white shape, grey shape, ___. What comes next?', 'The colour pattern repeats every 3: white, grey, black. After white, grey comes black.', 'The colour cycles in groups of 3.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['White shape','Grey shape','Black shape','Striped shape']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a series each shape rotates 45° clockwise. An arrow starts pointing north (up). What direction does it point at step 5?', 'Step 1: North. Each step: +45°. Step 2: NE. Step 3: E. Step 4: SE. Step 5: South.', 'Multiply 45° × (5-1) = 180°. North + 180° = South.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['North','East','South','West']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Series: 1 line, 2 lines, 4 lines, 8 lines, ___. How many lines come next?', 'The number of lines doubles each time: 1, 2, 4, 8, 16.', 'What operation creates this pattern?', 2, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '16', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A series has two alternating rules: one shape gets bigger, the next gets a dot added. Step 1: small shape, no dot. Step 2: small shape + 1 dot. Step 3: medium shape + 1 dot. Step 4: medium shape + 2 dots. What is step 5?', 'Odd steps: shape gets bigger. Even steps: dot is added. Step 5 is odd → the shape gets bigger (from medium to large). The dots stay at 2.', 'Which steps change size and which add dots?', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Medium shape + 3 dots','Large shape + 2 dots','Large shape + 3 dots','Small shape + 2 dots']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A pattern: filled square, outline square, filled circle, outline circle, filled triangle, ___. What comes next?', 'The pattern alternates filled/outline for each shape type. After filled triangle comes outline triangle.', 'The pattern is: filled, outline, filled, outline...', 2, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Filled triangle','Outline triangle','Filled square','Outline circle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'In a series the shape moves one position clockwise around a 3×3 grid (starting top-left). After 9 moves it is back at the start. Where is it after 5 moves?', 'Starting top-left (position 1). Moving clockwise: top-left→top-middle→top-right→middle-right→bottom-right→bottom-middle→... After 5 moves it is at bottom-middle.', 'Count 5 clockwise steps around the grid edges.', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Top-right','Middle-right','Bottom-right','Bottom-middle']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Series: △ with 1 line inside, △ with 2 lines, △ with 3 lines, ___. What comes next?', 'Each step adds one line inside the triangle. The next triangle has 4 lines inside.', 'Count the lines inside each triangle.', 1, 'Numerical', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '4', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Complete the Series'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A series shows: big black triangle, big white triangle, small black triangle, small white triangle, big black circle, ___. What comes next?', 'The pattern groups in fours: big-black, big-white, small-black, small-white — then repeats with the next shape. After big black circle comes big white circle.', 'The colour and size pattern repeats in groups of 4.', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Small black circle','Big white circle','Big black circle','Small white circle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- CODES AND RULES Questions
-- ============================================================
WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Each shape is given a code. Circles = C, Squares = S. Black = B, White = W. Small = 1, Large = 2. What is the code for a large black circle?', 'Large = 2, Black = B, Circle = C. Code: 2BC.', 'Combine the size, colour, and shape codes.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['1BC','2WC','2BC','1WC']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shapes follow this rule: if a shape has more than 4 sides, it gets a dot. Which shape gets a dot? Triangle, Square, Pentagon, Rhombus.', 'Pentagon has 5 sides — more than 4 — so it gets a dot. Triangle (3), Square (4), and Rhombus (4) do not qualify.', 'Count the sides and check the rule.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Triangle','Square','Pentagon','Rhombus']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Rule: shapes that are shaded AND have more than 3 sides are placed in Box Y. A shaded hexagon is shown. Does it go in Box Y?', 'A shaded hexagon: shaded ✓ AND has 6 sides (more than 3) ✓. Both conditions are met — it goes in Box Y.', 'Check both conditions: shaded AND more than 3 sides.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Yes','No','Only if it is large','Only if it is black']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A code assigns: number of sides = first digit, number of dots = second digit. A shape coded 42 has how many sides and dots?', 'First digit = 4 sides (quadrilateral), second digit = 2 dots. The shape has 4 sides and 2 dots.', 'First digit = sides, second digit = dots.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['2 sides, 4 dots','4 sides, 2 dots','4 sides, 4 dots','2 sides, 2 dots']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Shapes are coded: T = triangle, Sq = square, C = circle. Shading codes: F = filled, O = outline. What shape is coded SqO?', 'Sq = square, O = outline. SqO = outline square (a square that is not filled in).', 'Decode each letter.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Filled square','Outline circle','Outline square','Filled circle']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Rule: a shape is labelled ODD if it has an odd number of sides, and EVEN if it has an even number. A regular hexagon is labelled?', 'A hexagon has 6 sides. 6 is even — so it is labelled EVEN.', 'Count the sides and check if odd or even.', 1, 'Multiple Choice', 'GL', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['ODD','EVEN','BOTH','NEITHER']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A shape code uses: size (S=small, L=large), shade (B=black, G=grey, W=white), shape (△=triangle, □=square). What does LG□ represent?', 'L = large, G = grey, □ = square. LG□ = large grey square.', 'Decode each letter in order.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Small grey square','Large grey triangle','Large grey square','Large black square']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Rule: shapes with a dot inside AND at least 4 sides go in Zone Z. A dotted triangle goes in which zone?', 'A triangle has 3 sides — less than 4. Even though it has a dot, it does not meet the 4+ sides rule. It does NOT go in Zone Z.', 'Check both conditions: dot AND at least 4 sides.', 2, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Zone Z','Outside Zone Z','Both zones','Cannot be determined']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'A two-digit code: first digit = number of sides, second digit = number of angles greater than 90°. What is the code for a right-angle triangle?', 'A right-angle triangle: 3 sides (first digit = 3). Angles greater than 90°: a right-angle triangle has one 90° angle (not greater than 90°) and two acute angles. It has 0 obtuse angles. Code: 30.', 'Count sides first, then count obtuse angles (greater than 90°).', 3, 'Numerical', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '30', true, 1 FROM q;

WITH st AS (SELECT id FROM subtopics WHERE topic_id = 32 AND name = 'Codes and Rules'),
q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active)
SELECT st.id, 'Three shapes follow this pattern code: Shape 1 = 3F (3 sides, filled). Shape 2 = 4O (4 sides, outline). Shape 3 = 5F (5 sides, filled). What is the code for Shape 4 following the pattern?', 'Pattern: sides increase by 1 (3, 4, 5, 6), and filling alternates (F, O, F, O). Shape 4 = 6 sides, outline = 6O.', 'Look at how sides and filling change each step.', 3, 'Multiple Choice', 'CEM', true FROM st RETURNING id, subtopic_id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['6F','6O','7F','5O']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- UPDATE SEQUENCES AT END
-- ============================================================
SELECT setval('subtopics_id_seq', (SELECT MAX(id) FROM subtopics));
SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

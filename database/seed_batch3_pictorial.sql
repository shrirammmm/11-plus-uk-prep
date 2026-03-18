-- ============================================================
-- 11+ Exam Prep — Batch 3 Pictorial (39 questions)
-- STEP 1: Run these first to fix sequences:
-- SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
-- SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));
-- STEP 2: Then run this file
-- ============================================================

-- Pictorial Q1 of 39 | subtopic_id=96 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (96, 'What time is shown on the clock?', 'The hour hand points to 3 and the minute hand points to 12 — this is 3:00.', 1, 'Multiple Choice', 'GL', 'The short hand is the hour hand.', '{"type": "clock", "hour": 3, "minute": 0}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('3:00', TRUE, 1),
  ('12:15', FALSE, 2),
  ('3:30', FALSE, 3),
  ('6:00', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q2 of 39 | subtopic_id=96 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (96, 'What time is shown on the clock?', 'The hour hand is between 7 and 8, and the minute hand points to 6 — this is 7:30.', 1, 'Multiple Choice', 'GL', 'Minute hand at 6 = 30 minutes past.', '{"type": "clock", "hour": 7, "minute": 30}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('6:30', FALSE, 1),
  ('7:30', TRUE, 2),
  ('8:30', FALSE, 3),
  ('7:06', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q3 of 39 | subtopic_id=96 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (96, 'What time is shown on the clock?', 'Hour hand nearly at 11, minute hand at 9 — 10:45.', 2, 'Multiple Choice', 'CEM', 'Minute hand at 9 = 45 minutes past.', '{"type": "clock", "hour": 10, "minute": 45}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('11:45', FALSE, 1),
  ('10:09', FALSE, 2),
  ('10:45', TRUE, 3),
  ('9:45', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q4 of 39 | subtopic_id=96 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (96, 'What time does the clock show?', 'Hour hand just past 2, minute hand at 4 = 2:20.', 2, 'Multiple Choice', 'GL', 'Minute hand at 4 = 20 minutes past.', '{"type": "clock", "hour": 2, "minute": 20}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('4:02', FALSE, 1),
  ('2:04', FALSE, 2),
  ('2:20', TRUE, 3),
  ('20:02', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q5 of 39 | subtopic_id=102 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (102, 'The bar chart shows books read by five pupils. How many books did Sara read?', 'The bar for Sara reaches 7 on the y-axis.', 1, 'Numerical', 'GL', 'Read Sara''s bar carefully.', '{"type": "bar_chart", "title": "Books Read", "labels": ["Ali", "Ben", "Sara", "Mia", "Tom"], "values": [4, 6, 7, 3, 5], "unit": ""}', 'Batch 3 Pictorial');

-- Pictorial Q6 of 39 | subtopic_id=102 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (102, 'How many more books did Ben read than Mia?', 'Ben = 6, Mia = 3. Difference = 3.', 1, 'Numerical', 'GL', 'Subtract the smaller bar from the larger.', '{"type": "bar_chart", "title": "Books Read", "labels": ["Ali", "Ben", "Sara", "Mia", "Tom"], "values": [4, 6, 7, 3, 5], "unit": ""}', 'Batch 3 Pictorial');

-- Pictorial Q7 of 39 | subtopic_id=102 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (102, 'What is the total rainfall for January and February combined?', 'January = 45mm, February = 30mm. Total = 75mm.', 2, 'Numerical', 'CEM', 'Add the two bar values together.', '{"type": "bar_chart", "title": "Monthly Rainfall (mm)", "labels": ["Jan", "Feb", "Mar", "Apr"], "values": [45, 30, 60, 25], "unit": "mm"}', 'Batch 3 Pictorial');

-- Pictorial Q8 of 39 | subtopic_id=102 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (102, 'Which month had the highest rainfall?', 'March has the tallest bar with 60mm.', 1, 'Multiple Choice', 'GL', 'Which bar is the tallest?', '{"type": "bar_chart", "title": "Monthly Rainfall (mm)", "labels": ["Jan", "Feb", "Mar", "Apr"], "values": [45, 30, 60, 25], "unit": "mm"}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('January', FALSE, 1),
  ('February', FALSE, 2),
  ('March', TRUE, 3),
  ('April', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q9 of 39 | subtopic_id=101 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (101, 'Each star = 2 pets. How many dogs are there?', 'Dogs row shows 4 stars. 4 x 2 = 8 dogs.', 1, 'Numerical', 'GL', 'Multiply the number of symbols by 2.', '{"type": "pictogram", "title": "Pets Owned", "rows": [{"label": "Dogs", "count": 8}, {"label": "Cats", "count": 6}, {"label": "Fish", "count": 4}, {"label": "Birds", "count": 2}], "symbol": "star", "scale": 2}', 'Batch 3 Pictorial');

-- Pictorial Q10 of 39 | subtopic_id=101 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (101, 'Each star = 2. How many more cats than birds are there?', 'Cats = 6 stars x 2 = 12. Birds = 1 x 2 = 2. Difference = 10.', 2, 'Numerical', 'CEM', 'Find the count for each then subtract.', '{"type": "pictogram", "title": "Pets Owned", "rows": [{"label": "Dogs", "count": 8}, {"label": "Cats", "count": 12}, {"label": "Fish", "count": 4}, {"label": "Birds", "count": 2}], "symbol": "star", "scale": 2}', 'Batch 3 Pictorial');

-- Pictorial Q11 of 39 | subtopic_id=110 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (110, 'What number is marked with the arrow on the number line?', 'The marked point is halfway between 4 and 6, which is 5.', 1, 'Numerical', 'GL', 'Look at where the marked point falls.', '{"type": "number_line", "min": 0, "max": 10, "marked": [5], "arrow_to": 5}', 'Batch 3 Pictorial');

-- Pictorial Q12 of 39 | subtopic_id=110 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (110, 'The number line goes from 0 to 1. What value does the arrow show?', 'The arrow is at the 3rd mark out of 4 divisions — this is 0.75.', 2, 'Numerical', 'CEM', 'Each division = 0.25.', '{"type": "number_line", "min": 0, "max": 1, "marked": [0.75]}', 'Batch 3 Pictorial');

-- Pictorial Q13 of 39 | subtopic_id=110 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (110, 'What value is shown by the question mark?', 'The unknown point is between 20 and 30 — it is 24.', 3, 'Numerical', 'GL', 'Estimate the position carefully.', '{"type": "number_line", "min": 0, "max": 50, "marked": [10, 30], "arrow_to": 24}', 'Batch 3 Pictorial');

-- Pictorial Q14 of 39 | subtopic_id=87 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (87, 'What fraction of the bar is shaded?', '3 out of 4 equal sections are shaded = 3/4.', 1, 'Multiple Choice', 'GL', 'Count the shaded sections out of the total.', '{"type": "fraction_bar", "numerator": 3, "denominator": 4}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('1/4', FALSE, 1),
  ('3/4', TRUE, 2),
  ('2/3', FALSE, 3),
  ('4/3', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q15 of 39 | subtopic_id=87 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (87, 'Is 3/4 greater than 2/3?', '3/4 = 0.75 and 2/3 = 0.667. So 3/4 is greater.', 2, 'Multiple Choice', 'CEM', 'Compare the shaded portions visually.', '{"type": "fraction_bar", "numerator": 3, "denominator": 4, "compare": {"numerator": 2, "denominator": 3}}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Yes, 3/4 is greater', TRUE, 1),
  ('No, 2/3 is greater', FALSE, 2),
  ('They are equal', FALSE, 3),
  ('Cannot tell', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q16 of 39 | subtopic_id=87 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (87, 'What fraction of the bar is NOT shaded?', '2 shaded, 4 unshaded out of 6 total = 4/6.', 2, 'Multiple Choice', 'GL', 'Count the unshaded sections.', '{"type": "fraction_bar", "numerator": 2, "denominator": 6}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('2/6', FALSE, 1),
  ('1/3', FALSE, 2),
  ('4/6', TRUE, 3),
  ('2/3', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q17 of 39 | subtopic_id=76 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (76, 'What are the coordinates of point A?', 'The point is at x=3, y=2 — written as (3,2).', 1, 'Multiple Choice', 'GL', 'Read x first then y.', '{"type": "coordinate", "points": [{"x": 3, "y": 2, "label": "A"}], "grid_size": 5}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('(2,3)', FALSE, 1),
  ('(3,2)', TRUE, 2),
  ('(3,-2)', FALSE, 3),
  ('(-3,2)', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q18 of 39 | subtopic_id=76 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (76, 'Point B is at (-2, 3). In which quadrant does it lie?', 'Negative x, positive y = second quadrant.', 2, 'Multiple Choice', 'CEM', 'Q1:(+,+) Q2:(-,+) Q3:(-,-) Q4:(+,-)', '{"type": "coordinate", "points": [{"x": -2, "y": 3, "label": "B"}], "grid_size": 5}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('First quadrant', FALSE, 1),
  ('Second quadrant', TRUE, 2),
  ('Third quadrant', FALSE, 3),
  ('Fourth quadrant', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q19 of 39 | subtopic_id=76 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (76, 'Three corners of a rectangle are at (1,1), (4,1) and (4,3). What is the fourth corner?', 'The fourth corner must be at (1,3).', 3, 'Multiple Choice', 'GL', 'Opposite sides of a rectangle are equal.', '{"type": "coordinate", "points": [{"x": 1, "y": 1, "label": "A"}, {"x": 4, "y": 1, "label": "B"}, {"x": 4, "y": 3, "label": "C"}], "grid_size": 5}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('(1,4)', FALSE, 1),
  ('(3,1)', FALSE, 2),
  ('(1,3)', TRUE, 3),
  ('(3,3)', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q20 of 39 | subtopic_id=73 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (73, 'Which shape has exactly 5 sides?', 'A pentagon has 5 sides.', 1, 'Multiple Choice', 'GL', 'Count the sides of each shape.', '{"type": "shapes", "items": [{"shape": "triangle", "label": "A"}, {"shape": "square", "label": "B"}, {"shape": "pentagon", "label": "C"}, {"shape": "circle", "label": "D"}]}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A - Triangle', FALSE, 1),
  ('B - Square', FALSE, 2),
  ('C - Pentagon', TRUE, 3),
  ('D - Circle', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q21 of 39 | subtopic_id=104 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (104, 'What is the mean score of the four pupils?', 'Mean = (72+85+60+91) / 4 = 77.', 2, 'Numerical', 'GL', 'Add all scores and divide by 4.', '{"type": "table", "title": "Test Scores", "headers": ["Pupil", "Score"], "rows": [["Ali", "72"], ["Beth", "85"], ["Chris", "60"], ["Dana", "91"]]}', 'Batch 3 Pictorial');

-- Pictorial Q22 of 39 | subtopic_id=104 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (104, 'Who scored the highest?', 'Dana scored 91 — the highest value.', 1, 'Multiple Choice', 'CEM', 'Find the largest number in the Score column.', '{"type": "table", "title": "Test Scores", "headers": ["Pupil", "Score"], "rows": [["Ali", "72"], ["Beth", "85"], ["Chris", "60"], ["Dana", "91"]]}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Ali', FALSE, 1),
  ('Beth', FALSE, 2),
  ('Chris', FALSE, 3),
  ('Dana', TRUE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q23 of 39 | subtopic_id=104 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (104, 'How many pupils chose apple or banana?', 'Apple = 7, Banana = 5. Total = 12.', 1, 'Numerical', 'GL', 'Add the two totals together.', '{"type": "table", "title": "Favourite Fruits", "headers": ["Fruit", "Total"], "rows": [["Apple", "7"], ["Banana", "5"], ["Orange", "3"], ["Grape", "4"]]}', 'Batch 3 Pictorial');

-- Pictorial Q24 of 39 | subtopic_id=74 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (74, 'What type of angle is shown?', '135 degrees is between 90 and 180 — obtuse.', 1, 'Multiple Choice', 'GL', 'Acute < 90, Right = 90, Obtuse = 90-180.', '{"type": "angle", "degrees": 135, "label": "135"}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Acute', FALSE, 1),
  ('Right', FALSE, 2),
  ('Obtuse', TRUE, 3),
  ('Reflex', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q25 of 39 | subtopic_id=74 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (74, 'One angle on a straight line is 65 degrees. What is angle x?', 'Angles on a straight line = 180. x = 180 - 65 = 115.', 2, 'Numerical', 'GL', 'Angles on a straight line add up to 180.', '{"type": "angle", "degrees": 65, "label": "65"}', 'Batch 3 Pictorial');

-- Pictorial Q26 of 39 | subtopic_id=74 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (74, 'A right angle is split into two. One part is 30 degrees. What is the other part?', '90 - 30 = 60 degrees.', 2, 'Numerical', 'CEM', 'A right angle is 90 degrees.', '{"type": "angle", "degrees": 30, "label": "30"}', 'Batch 3 Pictorial');

-- Pictorial Q27 of 39 | subtopic_id=82 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (82, 'Which numbers belong in BOTH circles of the Venn diagram?', 'Multiples of both 2 and 3 are multiples of 6: 6, 12, 18.', 2, 'Multiple Choice', 'GL', 'Numbers in both circles satisfy both conditions.', '{"type": "venn", "left_label": "x2", "right_label": "x3", "left": ["2", "4", "8", "10"], "right": ["3", "9", "15"], "both": ["6", "12", "18"]}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('2 and 3', FALSE, 1),
  ('6, 12, 18', TRUE, 2),
  ('4 and 9', FALSE, 3),
  ('12 only', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q28 of 39 | subtopic_id=82 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (82, 'How many numbers are ONLY in the multiples of 2 circle?', 'Left only: 2, 4, 8, 10 — that is 4 numbers.', 1, 'Numerical', 'GL', 'Count only the numbers not in the middle.', '{"type": "venn", "left_label": "x2", "right_label": "x3", "left": ["2", "4", "8", "10"], "right": ["3", "9", "15"], "both": ["6", "12", "18"]}', 'Batch 3 Pictorial');

-- Pictorial Q29 of 39 | subtopic_id=101 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (101, 'Each symbol = 4 books. How many books did Priya read?', 'Priya has 3 symbols. 3 x 4 = 12 books.', 1, 'Numerical', 'CEM', 'Multiply the number of symbols by 4.', '{"type": "pictogram", "title": "Summer Reading", "rows": [{"label": "Priya", "count": 12}, {"label": "James", "count": 8}, {"label": "Aisha", "count": 16}, {"label": "Tom", "count": 4}], "symbol": "book", "scale": 4}', 'Batch 3 Pictorial');

-- Pictorial Q30 of 39 | subtopic_id=101 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (101, 'Who read the most books?', 'Aisha has 4 symbols x 4 = 16 — the most.', 1, 'Multiple Choice', 'GL', 'Find the row with the most symbols.', '{"type": "pictogram", "title": "Summer Reading", "rows": [{"label": "Priya", "count": 12}, {"label": "James", "count": 8}, {"label": "Aisha", "count": 16}, {"label": "Tom", "count": 4}], "symbol": "book", "scale": 4}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Priya', FALSE, 1),
  ('James', FALSE, 2),
  ('Aisha', TRUE, 3),
  ('Tom', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q31 of 39 | subtopic_id=53 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (53, 'Square is to 4 sides as pentagon is to how many sides?', 'A pentagon has 5 sides.', 1, 'Numerical', 'GL', 'How many sides does a pentagon have?', '{"type": "shapes", "items": [{"shape": "square", "label": "Square = 4 sides"}, {"shape": "pentagon", "label": "Pentagon = ?"}]}', 'Batch 3 Pictorial');

-- Pictorial Q32 of 39 | subtopic_id=103 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (103, 'What was the temperature on Wednesday?', 'The bar for Wednesday reaches 18.', 1, 'Numerical', 'GL', 'Read the bar height for Wednesday.', '{"type": "bar_chart", "title": "Daily Temperature", "labels": ["Mon", "Tue", "Wed", "Thu"], "values": [12, 15, 18, 14], "unit": "C", "color": "#ef4444"}', 'Batch 3 Pictorial');

-- Pictorial Q33 of 39 | subtopic_id=103 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (103, 'What is the difference in temperature between Tuesday and Thursday?', 'Tuesday = 15, Thursday = 14. Difference = 1.', 1, 'Numerical', 'GL', 'Subtract the smaller from the larger.', '{"type": "bar_chart", "title": "Daily Temperature", "labels": ["Mon", "Tue", "Wed", "Thu"], "values": [12, 15, 18, 14], "unit": "C", "color": "#ef4444"}', 'Batch 3 Pictorial');

-- Pictorial Q34 of 39 | subtopic_id=68 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (68, 'How many faces does a triangular prism have?', 'A triangular prism has 5 faces: 2 triangular and 3 rectangular.', 2, 'Multiple Choice', 'GL', '2 triangular ends + 3 rectangular sides.', '{"type": "shapes", "items": [{"shape": "triangle", "label": "End 1"}, {"shape": "rectangle", "label": "Side"}, {"shape": "triangle", "label": "End 2"}]}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('3', FALSE, 1),
  ('4', FALSE, 2),
  ('5', TRUE, 3),
  ('6', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q35 of 39 | subtopic_id=93 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (93, 'A rectangle is 9cm x 5cm. What is its area?', 'Area = 9 x 5 = 45 cm squared.', 1, 'Numerical', 'GL', 'Area = length x width.', '{"type": "shapes", "items": [{"shape": "rectangle", "label": "9cm x 5cm", "dims": "9 x 5", "color": "#7c3aed"}]}', 'Batch 3 Pictorial');

-- Pictorial Q36 of 39 | subtopic_id=93 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (93, 'A 10x8 rectangle has a 3x3 square cut out. What is the remaining area?', '80 - 9 = 71 cm squared.', 3, 'Numerical', 'CEM', 'Total area minus cut-out area.', '{"type": "table", "title": "Dimensions", "headers": ["Shape", "Size"], "rows": [["Rectangle", "10 x 8 cm"], ["Cut-out", "3 x 3 cm"]]}', 'Batch 3 Pictorial');

-- Pictorial Q37 of 39 | subtopic_id=51 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (51, 'Tall buildings, red buses, traffic lights. Where is this scene set?', 'These are all features of a busy city centre.', 1, 'Multiple Choice', 'GL', 'What type of place has all these features?', '{"type": "shapes", "items": [{"shape": "rectangle", "label": "Building", "color": "#6b7280"}, {"shape": "rectangle", "label": "Bus", "color": "#ef4444"}]}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Countryside', FALSE, 1),
  ('City centre', TRUE, 2),
  ('Beach', FALSE, 3),
  ('Forest', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q38 of 39 | subtopic_id=112 | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
  VALUES (112, 'Which of these is a square number?', '144 = 12 x 12. It is a perfect square.', 2, 'Multiple Choice', 'CEM', 'A square number = integer x itself.', '{"type": "table", "title": "Square Numbers", "headers": ["Number", "Square?"], "rows": [["120", "No"], ["144", "Yes"], ["150", "No"], ["130", "No"]]}', 'Batch 3 Pictorial')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('120', FALSE, 1),
  ('144', TRUE, 2),
  ('150', FALSE, 3),
  ('130', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Pictorial Q39 of 39 | subtopic_id=69 | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, image_description, source_reference)
VALUES (69, 'How many lines of symmetry does a regular hexagon have?', 'A regular hexagon has 6 lines of symmetry.', 2, 'Numerical', 'GL', 'Lines of symmetry = number of sides for regular polygons.', '{"type": "shapes", "items": [{"shape": "pentagon", "label": "Regular Hexagon", "color": "#7c3aed"}]}', 'Batch 3 Pictorial');

-- Done! SELECT COUNT(*) FROM questions; -- should be 480
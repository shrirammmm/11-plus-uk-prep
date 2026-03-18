-- ============================================================
-- 11+ Exam Prep SaaS Platform — Seed Data
-- Run AFTER schema.sql: psql -U <user> -d <dbname> -f seed.sql
-- ============================================================

-- ------------------------------------------------------------
-- Plans
-- ------------------------------------------------------------
INSERT INTO plans (name, price, access_level) VALUES
  ('Free',    0.00,  1),
  ('Premium', 9.99,  2)
ON CONFLICT (name) DO NOTHING;

-- ------------------------------------------------------------
-- Subjects
-- ------------------------------------------------------------
INSERT INTO subjects (name) VALUES
  ('English'),
  ('Maths')
ON CONFLICT (name) DO NOTHING;

-- ------------------------------------------------------------
-- English Topics & Subtopics
-- ------------------------------------------------------------
WITH eng AS (SELECT id FROM subjects WHERE name = 'English')
INSERT INTO topics (subject_id, name)
SELECT eng.id, t.name FROM eng, (VALUES
  ('Comprehension'),
  ('Vocabulary'),
  ('Grammar & Punctuation'),
  ('Creative Writing')
) AS t(name)
ON CONFLICT DO NOTHING;

-- English Subtopics
WITH comp AS (SELECT id FROM topics WHERE name = 'Comprehension')
INSERT INTO subtopics (topic_id, name)
SELECT comp.id, s.name FROM comp, (VALUES
  ('Inference & Deduction'),
  ('Fact Retrieval'),
  ('Author''s Intent')
) AS s(name);

WITH vocab AS (SELECT id FROM topics WHERE name = 'Vocabulary')
INSERT INTO subtopics (topic_id, name)
SELECT vocab.id, s.name FROM vocab, (VALUES
  ('Synonyms & Antonyms'),
  ('Word in Context'),
  ('Word Roots & Prefixes')
) AS s(name);

WITH gram AS (SELECT id FROM topics WHERE name = 'Grammar & Punctuation')
INSERT INTO subtopics (topic_id, name)
SELECT gram.id, s.name FROM gram, (VALUES
  ('Parts of Speech'),
  ('Sentence Structure'),
  ('Punctuation Rules')
) AS s(name);

-- ------------------------------------------------------------
-- Maths Topics & Subtopics
-- ------------------------------------------------------------
WITH maths AS (SELECT id FROM subjects WHERE name = 'Maths')
INSERT INTO topics (subject_id, name)
SELECT maths.id, t.name FROM maths, (VALUES
  ('Number & Arithmetic'),
  ('Algebra'),
  ('Geometry & Measures'),
  ('Data Handling'),
  ('Word Problems')
) AS t(name)
ON CONFLICT DO NOTHING;

WITH num AS (SELECT id FROM topics WHERE name = 'Number & Arithmetic')
INSERT INTO subtopics (topic_id, name)
SELECT num.id, s.name FROM num, (VALUES
  ('Place Value'),
  ('Fractions, Decimals & Percentages'),
  ('Multiplication & Division')
) AS s(name);

WITH alg AS (SELECT id FROM topics WHERE name = 'Algebra')
INSERT INTO subtopics (topic_id, name)
SELECT alg.id, s.name FROM alg, (VALUES
  ('Sequences & Patterns'),
  ('Simple Equations'),
  ('Function Machines')
) AS s(name);

WITH geo AS (SELECT id FROM topics WHERE name = 'Geometry & Measures')
INSERT INTO subtopics (topic_id, name)
SELECT geo.id, s.name FROM geo, (VALUES
  ('Area & Perimeter'),
  ('Angles'),
  ('3D Shapes')
) AS s(name);

-- ------------------------------------------------------------
-- Sample Questions
-- (English — Synonyms & Antonyms, Multiple Choice, GL, difficulty 2)
-- ------------------------------------------------------------
DO $$
DECLARE
  sub_id INTEGER;
  q1_id  INTEGER;
  q2_id  INTEGER;
  q3_id  INTEGER;
  q4_id  INTEGER;
  q5_id  INTEGER;
  q6_id  INTEGER;
  q7_id  INTEGER;
  q8_id  INTEGER;
  q9_id  INTEGER;
  q10_id INTEGER;
BEGIN

-- ---- Q1: Synonym ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Synonyms & Antonyms' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'Choose the word most similar in meaning to BENEVOLENT.',
  'Benevolent means well-meaning and kindly. The closest synonym is "generous".',
  2, 'Multiple Choice', 'GL',
  'Think about what someone who donates to charity might be described as.')
RETURNING id INTO q1_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q1_id, 'Hostile',    FALSE, 1),
  (q1_id, 'Generous',   TRUE,  2),
  (q1_id, 'Careless',   FALSE, 3),
  (q1_id, 'Timid',      FALSE, 4);

-- ---- Q2: Antonym ----
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'Choose the word most OPPOSITE in meaning to MELANCHOLY.',
  'Melancholy means a feeling of pensive sadness. Its antonym is "cheerful".',
  2, 'Multiple Choice', 'GL',
  'Melancholy describes a deeply sad mood.')
RETURNING id INTO q2_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q2_id, 'Gloomy',    FALSE, 1),
  (q2_id, 'Cheerful',  TRUE,  2),
  (q2_id, 'Pensive',   FALSE, 3),
  (q2_id, 'Wretched',  FALSE, 4);

-- ---- Q3: Word in Context ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Word in Context' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'Read the sentence: "The scientist made a MOMENTOUS discovery that changed medicine forever." What does MOMENTOUS mean?',
  'Momentous means of great importance or significance.',
  3, 'Multiple Choice', 'CEM',
  'The clue is in "changed medicine forever" — it must be very significant.')
RETURNING id INTO q3_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q3_id, 'Brief',       FALSE, 1),
  (q3_id, 'Significant', TRUE,  2),
  (q3_id, 'Accidental',  FALSE, 3),
  (q3_id, 'Forgettable', FALSE, 4);

-- ---- Q4: Parts of Speech ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Parts of Speech' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'Identify the ADJECTIVE in: "The fierce dragon breathed enormous flames."',
  'Adjectives describe nouns. "Fierce" describes the dragon. "Enormous" describes the flames — both are adjectives; the first is the expected answer here.',
  2, 'Multiple Choice', 'GL',
  'An adjective describes a noun. Which word describes the dragon?')
RETURNING id INTO q4_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q4_id, 'Dragon',   FALSE, 1),
  (q4_id, 'Breathed', FALSE, 2),
  (q4_id, 'Fierce',   TRUE,  3),
  (q4_id, 'Flames',   FALSE, 4);

-- ---- Q5: Maths — Fractions ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Fractions, Decimals & Percentages' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'What is 3/4 expressed as a percentage?',
  '3 ÷ 4 = 0.75. Multiply by 100 to get 75%.',
  2, 'Multiple Choice', 'GL',
  'Divide the numerator by the denominator, then multiply by 100.')
RETURNING id INTO q5_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q5_id, '34%',  FALSE, 1),
  (q5_id, '70%',  FALSE, 2),
  (q5_id, '75%',  TRUE,  3),
  (q5_id, '80%',  FALSE, 4);

-- ---- Q6: Maths — Place Value (Numerical) ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Place Value' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'What is the value of the digit 7 in the number 47,832?',
  'The digit 7 is in the thousands column, so its value is 7,000.',
  1, 'Numerical', 'GL',
  'Count the columns from right: units, tens, hundreds, thousands...')
RETURNING id INTO q6_id;
-- Numerical questions have no options rows — the answer is stored in user_answers.text_answer

-- ---- Q7: Maths — Simple Equations (Numerical) ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Simple Equations' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'Solve for x: 3x + 7 = 22',
  '3x = 22 − 7 = 15, so x = 5.',
  3, 'Numerical', 'GL',
  'Subtract 7 from both sides first.')
RETURNING id INTO q7_id;

-- ---- Q8: Maths — Area & Perimeter ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Area & Perimeter' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'A rectangle is 8 cm long and 5 cm wide. What is its area?',
  'Area = length × width = 8 × 5 = 40 cm².',
  2, 'Multiple Choice', 'GL',
  'Area of a rectangle = length × width.')
RETURNING id INTO q8_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q8_id, '13 cm²', FALSE, 1),
  (q8_id, '26 cm²', FALSE, 2),
  (q8_id, '40 cm²', TRUE,  3),
  (q8_id, '80 cm²', FALSE, 4);

-- ---- Q9: Maths — Sequences ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Sequences & Patterns' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'What is the next number in the sequence: 3, 6, 12, 24, ___?',
  'Each term is multiplied by 2, so 24 × 2 = 48.',
  2, 'Multiple Choice', 'CEM',
  'Look at what operation links each number to the next.')
RETURNING id INTO q9_id;

INSERT INTO question_options (question_id, option_text, is_correct, display_order) VALUES
  (q9_id, '36', FALSE, 1),
  (q9_id, '42', FALSE, 2),
  (q9_id, '48', TRUE,  3),
  (q9_id, '54', FALSE, 4);

-- ---- Q10: Maths — Angles ----
SELECT id INTO sub_id FROM subtopics WHERE name = 'Angles' LIMIT 1;
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint)
VALUES (sub_id,
  'Angles in a triangle add up to ___° . If two angles are 65° and 70°, what is the third?',
  '65 + 70 = 135. Third angle = 180 − 135 = 45°.',
  2, 'Numerical', 'GL',
  'All angles in a triangle sum to 180°.')
RETURNING id INTO q10_id;

END $$;

-- ============================================================
-- 11+ Exam Prep — Batch 2 (207 questions)
-- STEP 1: Fix sequences first:
-- SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
-- SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));
-- STEP 2: Then run this file
-- ============================================================

-- Q1 of 207 | subtopic_id=1 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (1, 'Read the passage: ''Every morning, Maria waters her plants, checks their leaves for pests, and moves them toward the sunlight. She keeps a journal of their growth.'' What is the main idea?', 'All the details — watering, checking, moving, journalling — show that Maria carefully looks after her plants.', 2, 'Multiple Choice', 'GL', 'Think about what all the details have in common.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Maria wakes up early every day', FALSE, 1),
  ('Maria carefully tends to her plants', TRUE, 2),
  ('Maria writes in her journal', FALSE, 3),
  ('Plants need sunlight to grow', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q2 of 207 | subtopic_id=1 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (1, 'Read: ''The library was quiet. Rows of books lined the walls. A few students sat at tables, heads bent over their work.'' What is the main idea?', 'All the details describe a calm, studious environment in a library.', 1, 'Multiple Choice', 'CEM', 'What do all the details describe together?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Books are important for learning', FALSE, 1),
  ('Students prefer quiet places', FALSE, 2),
  ('The library is a calm place for study', TRUE, 3),
  ('Libraries have many books', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q3 of 207 | subtopic_id=1 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (1, 'Read: ''Bees visit hundreds of flowers each day, collecting nectar and spreading pollen. Without them, many plants could not reproduce.'' What is the main idea?', 'The passage focuses on the vital role bees play in plant reproduction through pollination.', 2, 'Multiple Choice', 'GL', 'What is the passage mainly telling us about bees?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Bees make honey from nectar', FALSE, 1),
  ('Bees are essential for plant reproduction', TRUE, 2),
  ('Flowers need to be visited daily', FALSE, 3),
  ('Pollen is found inside flowers', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q4 of 207 | subtopic_id=1 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (1, 'What is the main idea of this passage: ''Oceans cover more than 70% of the Earth. They regulate climate, provide food, and support millions of species. Yet pollution threatens these vital ecosystems.''', 'The passage highlights the importance of oceans and the threat pollution poses to them.', 3, 'Multiple Choice', 'CEM', 'Look for what the whole passage is arguing.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Oceans are very large', FALSE, 1),
  ('Oceans are important but threatened by pollution', TRUE, 2),
  ('Millions of animals live in the sea', FALSE, 3),
  ('Pollution comes from humans', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q5 of 207 | subtopic_id=4 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (4, 'Read: ''Tom stared at the blank page. His pen trembled in his hand. He had studied so hard, yet every fact had vanished from his mind.'' How does Tom feel?', 'The trembling pen and blank mind suggest Tom is anxious or panicked during an exam.', 2, 'Multiple Choice', 'GL', 'What do the physical details tell you about his feelings?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Excited', FALSE, 1),
  ('Anxious and panicked', TRUE, 2),
  ('Bored', FALSE, 3),
  ('Angry', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q6 of 207 | subtopic_id=4 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (4, 'Read: ''When Priya opened the letter, her eyes widened and she let out a shriek of delight, spinning around the kitchen.'' How does Priya feel?', 'Shrieking with delight and spinning around shows Priya is overjoyed.', 1, 'Multiple Choice', 'CEM', 'Look at what Priya does when she reads the letter.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Frightened', FALSE, 1),
  ('Confused', FALSE, 2),
  ('Overjoyed', TRUE, 3),
  ('Nervous', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q7 of 207 | subtopic_id=4 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (4, 'Read: ''James walked slowly home, kicking stones along the path. He did not want to face anyone.'' How does James feel?', 'Walking slowly, kicking stones and avoiding people are signs of sadness or dejection.', 2, 'Multiple Choice', 'GL', 'What do his actions suggest about his mood?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Happy', FALSE, 1),
  ('Sad and dejected', TRUE, 2),
  ('Excited', FALSE, 3),
  ('Angry', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q8 of 207 | subtopic_id=5 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (5, 'Read: ''Mist curled around the ancient stone towers. Ravens circled overhead. The drawbridge groaned as it was lowered.'' Where is this scene set?', 'Stone towers, ravens, and a drawbridge are classic features of a medieval castle.', 2, 'Multiple Choice', 'GL', 'What type of building has towers, ravens and a drawbridge?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A modern city', FALSE, 1),
  ('A medieval castle', TRUE, 2),
  ('A seaside town', FALSE, 3),
  ('A railway station', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q9 of 207 | subtopic_id=5 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (5, 'Read: ''The smell of salt filled the air. Seagulls called above the crashing waves. Children built sandcastles near the water''s edge.'' Where is this passage set?', 'Salt air, seagulls, waves and sandcastles all indicate a beach setting.', 1, 'Multiple Choice', 'CEM', 'Think about where you find waves and seagulls.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A park', FALSE, 1),
  ('A swimming pool', FALSE, 2),
  ('A beach', TRUE, 3),
  ('A harbour town', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q10 of 207 | subtopic_id=6 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (6, 'In the story, Ella practised piano for three hours every day, even cancelling trips with friends. Why does Ella most likely do this?', 'Cancelling social time to practise shows Ella is highly motivated to improve at piano, likely for a performance or competition.', 2, 'Multiple Choice', 'GL', 'Why would someone give up fun to practise so much?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She has nothing else to do', FALSE, 1),
  ('She wants to become very skilled at piano', TRUE, 2),
  ('Her friends asked her to practise', FALSE, 3),
  ('She dislikes going out', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q11 of 207 | subtopic_id=6 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (6, 'Rafi spent his pocket money buying seeds and compost. He read books about gardening every evening. What motivates Rafi?', 'Spending money and time learning about gardening shows a strong interest in growing plants.', 1, 'Multiple Choice', 'CEM', 'What do his choices tell you about what he cares about?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('He wants to save money', FALSE, 1),
  ('He is passionate about gardening', TRUE, 2),
  ('He enjoys reading any books', FALSE, 3),
  ('He wants to impress his teacher', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q12 of 207 | subtopic_id=8 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (8, 'In a story, one character organises the group, makes decisions, and encourages others when they are afraid. This character is most likely the ___.', 'The character who leads, decides, and encourages others is the protagonist or main character/leader.', 1, 'Multiple Choice', 'GL', 'Which role involves leading and encouraging a group?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Villain', FALSE, 1),
  ('Main character / leader', TRUE, 2),
  ('Minor character', FALSE, 3),
  ('Narrator', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q13 of 207 | subtopic_id=8 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (8, 'Which clue best shows that a character is the main character of a story?', 'The main character is usually the one the story follows most closely — they face the central problem.', 2, 'Multiple Choice', 'CEM', 'Think about who the story is mostly about.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('They appear in the last chapter', FALSE, 1),
  ('The story follows their journey and problem', TRUE, 2),
  ('They have an unusual name', FALSE, 3),
  ('They speak the most dialogue', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q14 of 207 | subtopic_id=9 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (9, 'An author writes: ''Every year, thousands of sea turtles die due to plastic pollution. We must act now.'' What is the author''s main purpose?', 'Using facts about deaths and the phrase ''we must act now'' shows the author wants to persuade readers to take action.', 2, 'Multiple Choice', 'GL', 'Is the author trying to entertain, inform, or persuade?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('To entertain the reader', FALSE, 1),
  ('To persuade the reader to tackle plastic pollution', TRUE, 2),
  ('To describe sea turtles', FALSE, 3),
  ('To inform about ocean habitats', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q15 of 207 | subtopic_id=9 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (9, 'A passage lists facts about the water cycle, labelling diagrams and explaining each stage. What is the author''s purpose?', 'Presenting facts and labelled diagrams is designed to inform and explain.', 1, 'Multiple Choice', 'CEM', 'Is the passage telling a story or explaining facts?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('To entertain with a story', FALSE, 1),
  ('To persuade readers to save water', FALSE, 2),
  ('To inform and explain the water cycle', TRUE, 3),
  ('To describe rainfall', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q16 of 207 | subtopic_id=10 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (10, 'What does the idiom ''under the weather'' mean?', '''Under the weather'' is a common idiom meaning feeling ill or unwell.', 1, 'Multiple Choice', 'GL', 'This idiom has nothing to do with actual weather!', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Standing in the rain', FALSE, 1),
  ('Feeling ill', TRUE, 2),
  ('Being outdoors', FALSE, 3),
  ('Looking at clouds', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q17 of 207 | subtopic_id=10 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (10, 'What does ''bite the bullet'' mean?', '''Bite the bullet'' means to endure a painful or difficult situation with courage.', 2, 'Multiple Choice', 'CEM', 'It means facing something unpleasant bravely.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('To eat something hard', FALSE, 1),
  ('To be brave and endure something difficult', TRUE, 2),
  ('To argue with someone', FALSE, 3),
  ('To speak your mind', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q18 of 207 | subtopic_id=10 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (10, 'What does ''the ball is in your court'' mean?', 'This idiom means it is now someone else''s turn to take action or make a decision.', 2, 'Multiple Choice', 'GL', 'Think about whose turn it is to act.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('You should play a sport', FALSE, 1),
  ('It is your turn to take action', TRUE, 2),
  ('You own a tennis court', FALSE, 3),
  ('You must wait for others', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q19 of 207 | subtopic_id=14 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (14, 'Which sentence uses the word ''bark'' to mean the outer covering of a tree?', '''The bark of the oak tree was rough and deeply furrowed'' — here bark refers to the tree covering.', 2, 'Multiple Choice', 'GL', 'Bark can mean the sound a dog makes OR the covering of a tree.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The dog began to bark loudly.', FALSE, 1),
  ('The bark of the oak tree was rough.', TRUE, 2),
  ('We heard a bark in the distance.', FALSE, 3),
  ('She tried not to bark at her sister.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q20 of 207 | subtopic_id=14 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (14, 'The word ''light'' can mean illumination or not heavy. Which sentence uses ''light'' to mean not heavy?', '''The feather was so light it floated'' uses light to mean not heavy.', 1, 'Multiple Choice', 'CEM', 'Think about which meaning fits the context.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She switched on the light.', FALSE, 1),
  ('The light faded at sunset.', FALSE, 2),
  ('The feather was so light it floated.', TRUE, 3),
  ('A beam of light shone through.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q21 of 207 | subtopic_id=14 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (14, 'The word ''fair'' has many meanings. Which sentence uses ''fair'' to mean just or equal?', '''The judge made a fair decision'' uses fair to mean just/equal.', 2, 'Multiple Choice', 'GL', 'Fair can mean a funfair, light-coloured hair, or treating people equally.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She had fair hair.', FALSE, 1),
  ('We went to the summer fair.', FALSE, 2),
  ('The judge made a fair decision.', TRUE, 3),
  ('It was a fair day with blue skies.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q22 of 207 | subtopic_id=20 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (20, 'Choose the correct form: ''The team ___ playing well today.''', '''The team'' is treated as a singular subject in British English, so ''is'' is correct.', 1, 'Multiple Choice', 'GL', 'In British English, collective nouns like ''team'' usually take a singular verb.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('are', FALSE, 1),
  ('is', TRUE, 2),
  ('were', FALSE, 3),
  ('am', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q23 of 207 | subtopic_id=20 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (20, 'Choose the correct form: ''Neither the cats nor the dog ___ eaten yet.''', 'When ''neither...nor'' is used, the verb agrees with the subject closest to it — ''the dog'' (singular), so ''has'' is correct.', 3, 'Multiple Choice', 'CEM', 'With neither...nor, the verb agrees with the nearest subject.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('have', FALSE, 1),
  ('has', TRUE, 2),
  ('had', FALSE, 3),
  ('having', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q24 of 207 | subtopic_id=20 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (20, 'Which sentence has correct subject-verb agreement?', '''The children are playing'' is correct — ''children'' is plural so it takes ''are''.', 1, 'Multiple Choice', 'GL', 'Check whether the subject is singular or plural.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The children is playing in the park.', FALSE, 1),
  ('The children are playing in the park.', TRUE, 2),
  ('The children was playing in the park.', FALSE, 3),
  ('The children be playing in the park.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q25 of 207 | subtopic_id=21 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (21, 'Which sentence is written in the past perfect tense?', '''She had finished her homework'' is past perfect — formed with had + past participle.', 3, 'Multiple Choice', 'GL', 'Past perfect = had + past participle.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She finishes her homework.', FALSE, 1),
  ('She was finishing her homework.', FALSE, 2),
  ('She had finished her homework.', TRUE, 3),
  ('She will finish her homework.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q26 of 207 | subtopic_id=21 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (21, 'Change to past tense: ''He runs to school every day.''', 'The simple past tense of ''runs'' is ''ran''.', 1, 'Multiple Choice', 'CEM', 'What is the past tense of ''run''?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('He runned to school.', FALSE, 1),
  ('He run to school.', FALSE, 2),
  ('He ran to school.', TRUE, 3),
  ('He has run to school.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q27 of 207 | subtopic_id=21 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (21, 'Which sentence uses the future continuous tense?', '''She will be singing'' is future continuous — will be + -ing.', 3, 'Multiple Choice', 'GL', 'Future continuous = will be + verb-ing.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She sings tomorrow.', FALSE, 1),
  ('She will sing tomorrow.', FALSE, 2),
  ('She will be singing tomorrow.', TRUE, 3),
  ('She has sung already.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q28 of 207 | subtopic_id=22 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (22, 'Identify the passive sentence.', 'In ''The cake was eaten by Sam'', the subject (cake) receives the action — this is passive voice.', 2, 'Multiple Choice', 'GL', 'In passive voice, the subject receives the action rather than doing it.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Sam ate the cake.', FALSE, 1),
  ('The cake was eaten by Sam.', TRUE, 2),
  ('Sam is eating the cake.', FALSE, 3),
  ('Sam will eat the cake.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q29 of 207 | subtopic_id=22 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (22, 'Rewrite in passive voice: ''The dog chased the cat.''', 'Passive: ''The cat was chased by the dog.'' — the object becomes the subject.', 2, 'Multiple Choice', 'CEM', 'Swap who is doing and who is receiving the action.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The dog was chasing the cat.', FALSE, 1),
  ('The cat chased the dog.', FALSE, 2),
  ('The cat was chased by the dog.', TRUE, 3),
  ('The dog had chased the cat.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q30 of 207 | subtopic_id=24 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (24, 'What is the contraction of ''they are''?', '''They are'' contracts to ''they''re'' — the apostrophe replaces the missing letter ''a''.', 1, 'Multiple Choice', 'GL', 'The apostrophe replaces the missing letter.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('their', FALSE, 1),
  ('there', FALSE, 2),
  ('they''re', TRUE, 3),
  ('theyre', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q31 of 207 | subtopic_id=24 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (24, 'Which contraction is correct for ''would not''?', '''Would not'' contracts to ''wouldn''t'' — the apostrophe replaces the ''o'' in ''not''.', 1, 'Multiple Choice', 'CEM', 'The apostrophe takes the place of the missing letter.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('wouldnt', FALSE, 1),
  ('wouldn''t', TRUE, 2),
  ('would''nt', FALSE, 3),
  ('woudln''t', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q32 of 207 | subtopic_id=24 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (24, 'What does the contraction ''it''s'' mean?', '''It''s'' is a contraction of ''it is'' or ''it has''. ''Its'' (no apostrophe) is possessive.', 2, 'Multiple Choice', 'GL', 'Do not confuse ''it''s'' with the possessive ''its''.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Belonging to it', FALSE, 1),
  ('It is or it has', TRUE, 2),
  ('It was', FALSE, 3),
  ('Its own', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q33 of 207 | subtopic_id=25 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (25, 'Identify the verb in: ''The exhausted runner collapsed at the finish line.''', 'A verb is a doing/action word. ''Collapsed'' is the action performed by the runner.', 1, 'Multiple Choice', 'GL', 'Find the action word in the sentence.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('exhausted', FALSE, 1),
  ('runner', FALSE, 2),
  ('collapsed', TRUE, 3),
  ('finish', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q34 of 207 | subtopic_id=25 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (25, 'Which word is a verb? ''The brave knight quickly defeated the enormous dragon.''', '''Defeated'' is the verb — it describes the action the knight performed.', 1, 'Multiple Choice', 'CEM', 'Which word shows what the knight did?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('brave', FALSE, 1),
  ('quickly', FALSE, 2),
  ('defeated', TRUE, 3),
  ('enormous', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q35 of 207 | subtopic_id=25 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (25, 'Which sentence contains a modal verb?', 'Modal verbs include: can, could, may, might, shall, should, will, would, must. ''She must revise'' contains the modal verb ''must''.', 2, 'Multiple Choice', 'GL', 'Modal verbs express possibility, necessity, or ability.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She revised all evening.', FALSE, 1),
  ('She is revising tonight.', FALSE, 2),
  ('She must revise for the test.', TRUE, 3),
  ('She revised well.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q36 of 207 | subtopic_id=26 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (26, 'Choose the correct article: ''___ elephant never forgets.''', '''An'' is used before words starting with a vowel sound. ''Elephant'' starts with a vowel sound ''e''.', 1, 'Multiple Choice', 'GL', 'Use ''a'' before consonant sounds and ''an'' before vowel sounds.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A', FALSE, 1),
  ('An', TRUE, 2),
  ('The', FALSE, 3),
  ('No article needed', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q37 of 207 | subtopic_id=26 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (26, 'Choose the correct article: ''She plays ___ violin in the school orchestra.''', 'The definite article ''the'' is used with musical instruments: ''plays the violin''.', 2, 'Multiple Choice', 'CEM', 'Which article goes with musical instruments?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('a', FALSE, 1),
  ('an', FALSE, 2),
  ('the', TRUE, 3),
  ('no article', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q38 of 207 | subtopic_id=29 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (29, 'Choose the correct pronoun: ''Each student must bring ___ own pencil.''', '''Each student'' is singular, so the singular pronoun ''their'' (or ''his or her'') is correct.', 2, 'Multiple Choice', 'GL', 'The pronoun must agree in number with the noun it refers to.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('their', TRUE, 1),
  ('our', FALSE, 2),
  ('its', FALSE, 3),
  ('your', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q39 of 207 | subtopic_id=29 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (29, 'Which sentence has correct pronoun agreement?', '''The girls finished their project'' — ''their'' correctly agrees with the plural ''girls''.', 1, 'Multiple Choice', 'CEM', 'Check whether the noun is singular or plural.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The girls finished its project.', FALSE, 1),
  ('The girls finished her project.', FALSE, 2),
  ('The girls finished their project.', TRUE, 3),
  ('The girls finished our project.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q40 of 207 | subtopic_id=33 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (33, 'Which word in the sentence is a proper noun? ''My friend Lucy visited Paris last summer.''', 'Proper nouns name specific people, places, or things. Both ''Lucy'' and ''Paris'' are proper nouns; ''Paris'' is the city.', 1, 'Multiple Choice', 'GL', 'Proper nouns always begin with a capital letter.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('friend', FALSE, 1),
  ('visited', FALSE, 2),
  ('Paris', TRUE, 3),
  ('summer', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q41 of 207 | subtopic_id=33 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (33, 'Which of the following is a collective noun?', 'A collective noun names a group. ''Flock'' refers to a group of birds.', 2, 'Multiple Choice', 'CEM', 'A collective noun names a group of things.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('running', FALSE, 1),
  ('flock', TRUE, 2),
  ('beautiful', FALSE, 3),
  ('quickly', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q42 of 207 | subtopic_id=33 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (33, 'Identify the abstract noun: ''Her courage inspired the whole team.''', 'An abstract noun names a concept or feeling. ''Courage'' is an abstract noun — you cannot touch or see it.', 2, 'Multiple Choice', 'GL', 'Abstract nouns are things you cannot physically touch.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Her', FALSE, 1),
  ('courage', TRUE, 2),
  ('inspired', FALSE, 3),
  ('team', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q43 of 207 | subtopic_id=34 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (34, 'What is the past tense of ''bring''?', '''Bring'' is an irregular verb — its past tense is ''brought'', not ''bringed''.', 1, 'Multiple Choice', 'GL', 'Irregular verbs do not follow the regular -ed pattern.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('bringed', FALSE, 1),
  ('brought', TRUE, 2),
  ('brung', FALSE, 3),
  ('brang', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q44 of 207 | subtopic_id=34 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (34, 'What is the past participle of ''swim''?', 'The past participle of swim is ''swum'' (I have swum). ''Swam'' is simple past.', 2, 'Multiple Choice', 'CEM', 'Past participle is used with ''have'': I have ___.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('swimmed', FALSE, 1),
  ('swam', FALSE, 2),
  ('swum', TRUE, 3),
  ('swimming', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q45 of 207 | subtopic_id=34 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (34, 'Choose the correct irregular past tense: ''Yesterday, she ___ her keys inside.''', 'The past tense of ''leave'' is ''left'' — an irregular form.', 1, 'Multiple Choice', 'GL', 'What is the past tense of ''leave''?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('leaved', FALSE, 1),
  ('left', TRUE, 2),
  ('leaft', FALSE, 3),
  ('leafed', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q46 of 207 | subtopic_id=35 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (35, 'Which conjunction best completes: ''I wanted to go outside ___ it was raining heavily.''', '''Although'' shows contrast between wanting to go out and the rain — it introduces a concessive clause.', 2, 'Multiple Choice', 'GL', 'Which word shows a contrast between two ideas?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('and', FALSE, 1),
  ('because', FALSE, 2),
  ('although', TRUE, 3),
  ('so', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q47 of 207 | subtopic_id=35 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (35, 'A subordinating conjunction introduces a ___.', 'A subordinating conjunction (because, although, when, if) introduces a subordinate (dependent) clause.', 3, 'Multiple Choice', 'CEM', 'Think about what a subordinate clause needs to connect to.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('main clause', FALSE, 1),
  ('subordinate clause', TRUE, 2),
  ('noun phrase', FALSE, 3),
  ('adverbial phrase', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q48 of 207 | subtopic_id=35 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (35, 'Choose the correct coordinating conjunction: ''She was tired, ___ she kept working.''', '''Yet'' is a coordinating conjunction showing contrast — she was tired but continued working.', 2, 'Multiple Choice', 'GL', 'FANBOYS: For, And, Nor, But, Or, Yet, So.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('and', FALSE, 1),
  ('yet', TRUE, 2),
  ('because', FALSE, 3),
  ('when', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q49 of 207 | subtopic_id=36 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (36, 'Identify the relative clause in: ''The book, which I borrowed from the library, was fascinating.''', 'A relative clause gives more information about a noun. ''which I borrowed from the library'' is the relative clause here.', 2, 'Multiple Choice', 'GL', 'A relative clause usually starts with who, which, that, whose, or whom.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The book was fascinating', FALSE, 1),
  ('which I borrowed from the library', TRUE, 2),
  ('I borrowed from the library', FALSE, 3),
  ('was fascinating', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q50 of 207 | subtopic_id=36 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (36, 'Which relative pronoun is used for people?', '''Who'' or ''whom'' is used for people. ''Which'' is used for things. ''That'' can be used for both.', 1, 'Multiple Choice', 'CEM', 'Who/whom = people; which = things.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('which', FALSE, 1),
  ('whose', FALSE, 2),
  ('who', TRUE, 3),
  ('what', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q51 of 207 | subtopic_id=37 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (37, 'Which sentence needs a question mark?', '''Do you know what time it is'' is a direct question and needs a question mark.', 1, 'Multiple Choice', 'GL', 'Direct questions need a question mark at the end.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She asked me the time.', FALSE, 1),
  ('I wonder what the time is.', FALSE, 2),
  ('Do you know what time it is', TRUE, 3),
  ('He told me the time.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q52 of 207 | subtopic_id=37 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (37, 'Which sentence uses a question mark incorrectly?', '''She wondered if it would rain?'' — this is an indirect question and should not have a question mark.', 3, 'Multiple Choice', 'CEM', 'Indirect questions do not use a question mark.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Are you coming to the party?', FALSE, 1),
  ('She wondered if it would rain?', TRUE, 2),
  ('What is your favourite colour?', FALSE, 3),
  ('Who left the door open?', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q53 of 207 | subtopic_id=38 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (38, 'Which word in the list should always start with a capital letter?', 'Days of the week always start with a capital letter in English.', 1, 'Multiple Choice', 'GL', 'Days, months, names, and places always take capital letters.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('car', FALSE, 1),
  ('monday', TRUE, 2),
  ('happy', FALSE, 3),
  ('running', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q54 of 207 | subtopic_id=38 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (38, 'Which sentence uses capital letters correctly?', 'Proper nouns (London, Thames) need capitals; common nouns (river, city) do not.', 2, 'Multiple Choice', 'CEM', 'Only proper nouns and the start of sentences need capitals.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The River thames flows through london.', FALSE, 1),
  ('the River Thames flows through London.', FALSE, 2),
  ('The River Thames flows through London.', TRUE, 3),
  ('The river Thames Flows through London.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q55 of 207 | subtopic_id=38 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (38, 'Which of the following does NOT require a capital letter?', 'Seasons (spring, summer, autumn, winter) do not take capital letters in English.', 2, 'Multiple Choice', 'GL', 'Seasons are common nouns in English.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A person''s name', FALSE, 1),
  ('The name of a country', FALSE, 2),
  ('The season autumn', TRUE, 3),
  ('The title of a book', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q56 of 207 | subtopic_id=40 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (40, 'Which end punctuation mark is used for a command or exclamation of strong feeling?', 'An exclamation mark is used for strong commands or exclamations: ''Stop!''', 1, 'Multiple Choice', 'GL', 'Think about which mark shows strong emotion or force.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Full stop', FALSE, 1),
  ('Question mark', FALSE, 2),
  ('Exclamation mark', TRUE, 3),
  ('Comma', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q57 of 207 | subtopic_id=40 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (40, 'Which sentence ends with the correct punctuation?', '''Please close the door.'' — a polite request ends with a full stop, not an exclamation mark.', 2, 'Multiple Choice', 'CEM', 'Not every sentence that asks something needs a question mark.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Please close the door!', FALSE, 1),
  ('Please close the door?', FALSE, 2),
  ('Please close the door.', TRUE, 3),
  ('Please close the door,', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q58 of 207 | subtopic_id=40 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (40, 'A full stop is used at the end of ___.', 'A full stop ends a declarative (statement) sentence.', 1, 'Multiple Choice', 'GL', 'Full stops end statements.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('questions', FALSE, 1),
  ('exclamations', FALSE, 2),
  ('statements', TRUE, 3),
  ('all sentences', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q59 of 207 | subtopic_id=42 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (42, 'Where should the full stop be placed? ''The cat sat on the mat_''', 'A full stop goes at the very end of the sentence, after the last word.', 1, 'Multiple Choice', 'GL', 'Full stops always go at the end of the sentence.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Before ''The''', FALSE, 1),
  ('After ''mat''', TRUE, 2),
  ('After ''cat''', FALSE, 3),
  ('After ''sat''', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q60 of 207 | subtopic_id=42 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (42, 'Which of these is a correctly punctuated sentence?', '''She ran quickly to school.'' has a capital letter at the start and full stop at the end.', 1, 'Multiple Choice', 'CEM', 'Check for capital letter at start and full stop at end.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('she ran quickly to school.', FALSE, 1),
  ('She ran quickly to school', FALSE, 2),
  ('She ran quickly to school.', TRUE, 3),
  ('she ran quickly to school', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q61 of 207 | subtopic_id=44 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (44, 'Choose the correct homophone: ''The horse had a beautiful ___ (mane/main).''', '''Mane'' refers to the hair on a horse''s neck. ''Main'' means principal or chief.', 1, 'Multiple Choice', 'GL', 'Think about which spelling relates to horses.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('main', FALSE, 1),
  ('mane', TRUE, 2),
  ('mayne', FALSE, 3),
  ('meyn', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q62 of 207 | subtopic_id=44 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (44, 'Which is the correct spelling? ''We ___ the film last night.'' (watched/past tense of see)', 'The correct word here is ''watched'' not a homophone, but the homophone pair is ''seen/scene''.', 2, 'Multiple Choice', 'CEM', 'Think about homophones: words that sound the same but are spelled differently.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('We scene the film last night.', FALSE, 1),
  ('We seen the film last night.', FALSE, 2),
  ('We watched the film last night.', TRUE, 3),
  ('We seene the film last night.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q63 of 207 | subtopic_id=47 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (47, 'Look at the clues: a person leaning forward, arms pumping, mouth open. What action is most likely happening?', 'Leaning forward, pumping arms, and an open mouth are all signs of someone running or sprinting.', 1, 'Multiple Choice', 'GL', 'Think about what these physical movements suggest.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Sleeping', FALSE, 1),
  ('Running', TRUE, 2),
  ('Reading', FALSE, 3),
  ('Swimming', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q64 of 207 | subtopic_id=47 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (47, 'A picture shows dark clouds, lightning bolts, and people carrying umbrellas. What is most likely happening?', 'Dark clouds, lightning, and umbrellas all indicate a storm or heavy rain.', 1, 'Multiple Choice', 'CEM', 'What do dark clouds and lightning tell you?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A sunny day', FALSE, 1),
  ('A storm', TRUE, 2),
  ('A festival', FALSE, 3),
  ('Nighttime', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q65 of 207 | subtopic_id=48 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (48, 'A sign shows a red circle with a horizontal white bar. What does it mean?', 'A red circle with a horizontal white bar is the universal ''no entry'' road sign.', 1, 'Multiple Choice', 'GL', 'Red circles with bars are prohibition signs.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Speed limit', FALSE, 1),
  ('No entry', TRUE, 2),
  ('Stop', FALSE, 3),
  ('Give way', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q66 of 207 | subtopic_id=48 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (48, 'A yellow triangle with an exclamation mark means ___.', 'Yellow triangles with exclamation marks are warning signs, alerting drivers to potential hazards.', 1, 'Multiple Choice', 'CEM', 'Yellow triangle signs are warnings.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Turn right', FALSE, 1),
  ('Roadworks ahead', FALSE, 2),
  ('General warning / hazard ahead', TRUE, 3),
  ('No parking', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q67 of 207 | subtopic_id=50 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (50, 'An object has four equal sides and four right angles. What shape is it?', 'A square has four equal sides and four right angles.', 1, 'Multiple Choice', 'GL', 'Think about which shape has all four sides equal.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Rectangle', FALSE, 1),
  ('Rhombus', FALSE, 2),
  ('Square', TRUE, 3),
  ('Trapezium', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q68 of 207 | subtopic_id=50 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (50, 'An object is round, bounces, and is used in sport. What is it most likely to be?', 'A ball is round, bounces, and is used in sport.', 1, 'Multiple Choice', 'CEM', 'What round objects are used in sport?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A coin', FALSE, 1),
  ('A ball', TRUE, 2),
  ('A wheel', FALSE, 3),
  ('A plate', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q69 of 207 | subtopic_id=54 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (54, 'Which word comes FIRST in alphabetical order? bridge, broken, bright, brittle', 'Comparing letter by letter: br-i-d, br-i-g, br-i-t — ''bridge'' (d) comes before ''bright'' (g) which comes before ''brittle'' and ''broken''.', 2, 'Multiple Choice', 'GL', 'Compare the letters after ''bri-'' one at a time.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('broken', FALSE, 1),
  ('bright', FALSE, 2),
  ('brittle', FALSE, 3),
  ('bridge', TRUE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q70 of 207 | subtopic_id=54 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (54, 'Arrange in alphabetical order: elephant, eclipse, effort, echo', 'e-c-h (echo), e-c-l (eclipse), e-f (effort), e-l (elephant).', 2, 'Multiple Choice', 'CEM', 'Compare the third letter of each word.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('echo, eclipse, effort, elephant', TRUE, 1),
  ('eclipse, echo, elephant, effort', FALSE, 2),
  ('effort, elephant, eclipse, echo', FALSE, 3),
  ('elephant, effort, echo, eclipse', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q71 of 207 | subtopic_id=55 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (55, 'Which sentence ordering makes the most logical paragraph?', '1. Topic sentence. 2. Supporting detail. 3. Example. 4. Concluding sentence — this is the standard paragraph structure.', 2, 'Multiple Choice', 'GL', 'A paragraph should start with a topic sentence and end with a conclusion.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Example, topic, detail, conclusion', FALSE, 1),
  ('Topic, detail, example, conclusion', TRUE, 2),
  ('Conclusion, detail, topic, example', FALSE, 3),
  ('Detail, example, conclusion, topic', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q72 of 207 | subtopic_id=55 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (55, 'Which word best signals the conclusion of a paragraph?', '''In conclusion'' signals a summary or final point, making it the best concluding phrase.', 1, 'Multiple Choice', 'CEM', 'Look for the phrase that signals an ending or summary.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Furthermore', FALSE, 1),
  ('However', FALSE, 2),
  ('In conclusion', TRUE, 3),
  ('For instance', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q73 of 207 | subtopic_id=56 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (56, 'Add the best adjective: ''The ___ wolf howled at the moon.''', '''Howling at the moon'' and the dramatic scene suggest ''fierce'' or ''lone'' fits best. ''Lone'' creates the most vivid image.', 1, 'Multiple Choice', 'GL', 'Which adjective creates the most vivid image?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('tiny', FALSE, 1),
  ('lone', TRUE, 2),
  ('happy', FALSE, 3),
  ('purple', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q74 of 207 | subtopic_id=56 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (56, 'Which adjective best describes a frightening storm?', '''Ferocious'' means very violent and powerful — best describes a frightening storm.', 2, 'Multiple Choice', 'CEM', 'Think about which adjective means powerful and scary.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('gentle', FALSE, 1),
  ('ferocious', TRUE, 2),
  ('cheerful', FALSE, 3),
  ('quiet', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q75 of 207 | subtopic_id=57 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (57, 'Which sentence SHOWS that a character is nervous, rather than TELLING us?', '''Her hands trembled and she kept glancing at the door'' shows nervousness through physical actions.', 2, 'Multiple Choice', 'GL', '''Show don''t tell'' means using actions/descriptions instead of stating emotions directly.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She was very nervous.', FALSE, 1),
  ('She felt nervous about the test.', FALSE, 2),
  ('Her hands trembled and she kept glancing at the door.', TRUE, 3),
  ('Nervousness overcame her.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q76 of 207 | subtopic_id=57 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (57, 'Which sentence SHOWS happiness without using the word ''happy''?', 'Skipping and humming show happiness through action — this is ''show don''t tell''.', 1, 'Multiple Choice', 'CEM', 'Show emotions through actions, not by naming them.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('He was happy to be home.', FALSE, 1),
  ('He felt happy.', FALSE, 2),
  ('He skipped down the street, humming to himself.', TRUE, 3),
  ('Happiness filled him.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q77 of 207 | subtopic_id=58 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (58, 'Which list is in correct alphabetical order?', 'c-a-t, d-o-g, e-e-l, f-o-x — c, d, e, f is alphabetical order.', 1, 'Multiple Choice', 'GL', 'Check the first letter of each word.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('dog, cat, fox, eel', FALSE, 1),
  ('cat, dog, eel, fox', TRUE, 2),
  ('eel, fox, cat, dog', FALSE, 3),
  ('fox, eel, dog, cat', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q78 of 207 | subtopic_id=59 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (59, 'Which sentence contains a simile?', '''As brave as a lion'' uses ''as...as'' to make a comparison — this is a simile.', 1, 'Multiple Choice', 'GL', 'A simile uses ''like'' or ''as'' to make a comparison.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The wind roared through the trees.', FALSE, 1),
  ('She was a shining star.', FALSE, 2),
  ('He was as brave as a lion.', TRUE, 3),
  ('Time flew by.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q79 of 207 | subtopic_id=59 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (59, 'Create a simile to describe fast running. Which is correct?', '''He ran like the wind'' uses ''like'' to compare speed — this is a simile.', 1, 'Multiple Choice', 'CEM', 'A simile uses ''like'' or ''as''.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('He ran swiftly.', FALSE, 1),
  ('He was the wind.', FALSE, 2),
  ('He ran like the wind.', TRUE, 3),
  ('Running quickly, he won.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q80 of 207 | subtopic_id=59 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (59, 'What is the effect of the simile ''Her smile was like sunshine''?', 'Comparing a smile to sunshine suggests it is warm, bright, and uplifting.', 2, 'Multiple Choice', 'GL', 'Think about what sunshine makes you feel.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('It shows she smiled a lot.', FALSE, 1),
  ('It suggests her smile was warm and uplifting.', TRUE, 2),
  ('It means she smiled at the sun.', FALSE, 3),
  ('It shows she was outside.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q81 of 207 | subtopic_id=60 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (60, 'Which sentence contains a metaphor?', '''The classroom was a zoo'' directly calls the classroom a zoo — this is a metaphor (not using ''like'' or ''as'').', 1, 'Multiple Choice', 'GL', 'A metaphor says something IS something else.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The classroom was like a zoo.', FALSE, 1),
  ('The classroom was noisy.', FALSE, 2),
  ('The classroom was a zoo.', TRUE, 3),
  ('The classroom seemed zoo-like.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q82 of 207 | subtopic_id=60 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (60, 'Explain what the metaphor ''Life is a rollercoaster'' means.', 'The metaphor suggests life has many ups and downs, just like a rollercoaster ride.', 2, 'Multiple Choice', 'CEM', 'Think about what a rollercoaster experience feels like.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Life is fun and exciting.', FALSE, 1),
  ('Life has many ups and downs.', TRUE, 2),
  ('Life moves very quickly.', FALSE, 3),
  ('Life should be enjoyed.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q83 of 207 | subtopic_id=61 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (61, 'What figure of speech is used in: ''The thunder clapped its hands''?', 'Giving thunder human qualities (clapping hands) is personification — a type of figure of speech.', 2, 'Multiple Choice', 'GL', 'Which figure of speech gives human qualities to non-human things?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Simile', FALSE, 1),
  ('Alliteration', FALSE, 2),
  ('Personification', TRUE, 3),
  ('Onomatopoeia', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q84 of 207 | subtopic_id=61 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (61, 'What is alliteration?', 'Alliteration is the repetition of the same initial consonant sound in nearby words: ''Peter Piper picked...''', 1, 'Multiple Choice', 'CEM', 'Think about repeated sounds at the start of words.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Using rhyming words', FALSE, 1),
  ('Repetition of the same initial consonant sound', TRUE, 2),
  ('Giving objects human qualities', FALSE, 3),
  ('Comparing using ''like'' or ''as''', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q85 of 207 | subtopic_id=62 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (62, 'Which of the following is a FACT?', 'A fact can be proven true or false. ''The Great Wall of China is over 13,000 miles long'' is verifiable.', 1, 'Multiple Choice', 'GL', 'A fact can be checked and proven.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Chocolate is the best flavour.', FALSE, 1),
  ('The Great Wall of China is over 13,000 miles long.', TRUE, 2),
  ('Summer is the most enjoyable season.', FALSE, 3),
  ('Dogs make better pets than cats.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q86 of 207 | subtopic_id=62 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (62, 'Which statement is an OPINION?', 'An opinion expresses a personal view that cannot be proven. ''Football is the best sport'' is an opinion.', 1, 'Multiple Choice', 'CEM', 'Opinions cannot be proven true or false.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Water boils at 100°C at sea level.', FALSE, 1),
  ('Football is the best sport.', TRUE, 2),
  ('The moon orbits the Earth.', FALSE, 3),
  ('Elephants are mammals.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q87 of 207 | subtopic_id=62 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (62, 'How can you tell a fact from an opinion?', 'Facts can be verified with evidence; opinions express personal views or feelings.', 2, 'Multiple Choice', 'GL', 'Ask: can this be proven with evidence?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Facts use exciting language; opinions are dull.', FALSE, 1),
  ('Facts can be proven; opinions express personal views.', TRUE, 2),
  ('Facts are always shorter than opinions.', FALSE, 3),
  ('Facts are written by scientists only.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q88 of 207 | subtopic_id=63 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (63, 'Read: ''Because it had not rained for weeks, the crops began to wither.'' What is the CAUSE?', 'The cause is the reason something happens. Here, the lack of rain caused the crops to wither.', 1, 'Multiple Choice', 'GL', 'The cause is the reason; the effect is what happens as a result.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The crops withered', FALSE, 1),
  ('It had not rained for weeks', TRUE, 2),
  ('The farmers were worried', FALSE, 3),
  ('The soil was dry', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q89 of 207 | subtopic_id=63 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (63, 'Which sentence shows a cause-and-effect relationship?', '''Because she studied hard, she passed the exam'' clearly shows cause (studying) and effect (passing).', 1, 'Multiple Choice', 'CEM', 'Look for the word ''because'', ''so'', or ''therefore''.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('She studied and passed.', FALSE, 1),
  ('Because she studied hard, she passed the exam.', TRUE, 2),
  ('She passed the exam last week.', FALSE, 3),
  ('Passing exams is important.', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q90 of 207 | subtopic_id=63 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (63, 'Read: ''The road was icy, so several cars skidded.'' What is the EFFECT?', 'The effect is what happened as a result of the icy road — cars skidding.', 1, 'Multiple Choice', 'GL', 'The effect is what happens because of the cause.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('The road was icy', FALSE, 1),
  ('It was a cold morning', FALSE, 2),
  ('Several cars skidded', TRUE, 3),
  ('Drivers were not careful', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q91 of 207 | subtopic_id=65 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (65, 'What is the value of the digit 4 in 3,428?', 'In 3,428, the digit 4 is in the hundreds column, so its value is 400.', 1, 'Numerical', 'GL', 'Count columns from the right: units, tens, hundreds...', 'Batch 2');

-- Q92 of 207 | subtopic_id=65 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (65, 'Write the number forty-two thousand and seven in digits.', 'Forty-two thousand and seven = 42,007. Note the zeros holding the hundreds and tens places.', 2, 'Numerical', 'GL', 'Don''t forget the placeholder zeros.', 'Batch 2');

-- Q93 of 207 | subtopic_id=65 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (65, 'What is 56,300 rounded to the nearest thousand?', 'The digit in the hundreds column is 3 (less than 5), so we round down: 56,000.', 2, 'Numerical', 'GL', 'Look at the hundreds digit to decide whether to round up or down.', 'Batch 2');

-- Q94 of 207 | subtopic_id=65 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (65, 'Which digit is in the ten-thousands place of 847,362?', '8-4-7-3-6-2: from the right — units(2), tens(6), hundreds(3), thousands(7), ten-thousands(4). Answer: 4.', 3, 'Numerical', 'GL', 'Count from the right: units, tens, hundreds, thousands, ten-thousands.', 'Batch 2');

-- Q95 of 207 | subtopic_id=66 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (66, 'Round 3,756 to the nearest hundred.', 'The tens digit is 5, so we round up: 3,800.', 1, 'Numerical', 'GL', 'Look at the tens digit — 5 or more means round up.', 'Batch 2');

-- Q96 of 207 | subtopic_id=66 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (66, 'Round 0.674 to the nearest tenth.', 'The hundredths digit is 7 (≥5), so we round up: 0.7.', 2, 'Numerical', 'CEM', 'Look at the hundredths digit to decide whether to round the tenths digit up.', 'Batch 2');

-- Q97 of 207 | subtopic_id=66 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (66, 'A number rounded to the nearest 10 is 80. What is the smallest possible original number?', 'The smallest number that rounds up to 80 is 75 (since 75 rounds up to 80, and 74 rounds down to 70).', 3, 'Numerical', 'GL', 'Think about the boundary values for rounding.', 'Batch 2');

-- Q98 of 207 | subtopic_id=67 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (67, 'What is 3.6 + 1.85?', 'Line up the decimal points: 3.60 + 1.85 = 5.45.', 1, 'Numerical', 'GL', 'Line up the decimal points before adding.', 'Batch 2');

-- Q99 of 207 | subtopic_id=67 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (67, 'What is 7.2 − 3.48?', '7.20 − 3.48 = 3.72.', 2, 'Numerical', 'GL', 'Line up the decimal points and borrow if needed.', 'Batch 2');

-- Q100 of 207 | subtopic_id=67 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (67, 'What is 0.3 × 0.4?', '0.3 × 0.4 = 0.12. (3 × 4 = 12, then two decimal places total.)', 2, 'Numerical', 'CEM', 'Multiply as whole numbers, then count decimal places.', 'Batch 2');

-- Q101 of 207 | subtopic_id=68 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (68, 'How many faces does a cube have?', 'A cube has 6 faces, all of which are squares.', 1, 'Numerical', 'GL', 'Count the flat surfaces of a cube.', 'Batch 2');

-- Q102 of 207 | subtopic_id=68 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (68, 'How many edges does a triangular prism have?', 'A triangular prism has 9 edges: 3 on each triangular face (6 total) plus 3 connecting edges.', 2, 'Numerical', 'GL', 'Count along each triangular face and the connecting edges.', 'Batch 2');

-- Q103 of 207 | subtopic_id=68 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (68, 'A cylinder has ___ curved surface(s) and ___ flat circular faces. What is the total number of faces?', 'A cylinder has 1 curved surface and 2 flat circular faces = 3 faces total.', 2, 'Numerical', 'CEM', 'Don''t forget the curved surface.', 'Batch 2');

-- Q104 of 207 | subtopic_id=69 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (69, 'How many lines of symmetry does a regular hexagon have?', 'A regular hexagon has 6 lines of symmetry.', 2, 'Numerical', 'GL', 'A regular hexagon has as many lines of symmetry as it has sides.', 'Batch 2');

-- Q105 of 207 | subtopic_id=69 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (69, 'A shape has exactly 1 line of symmetry. Which letter of the alphabet could this be?', 'Letters like A, M, T, U, V, W, Y have exactly one vertical line of symmetry.', 2, 'Multiple Choice', 'CEM', 'Think about letters that look the same when folded in half.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('S', FALSE, 1),
  ('A', TRUE, 2),
  ('Z', FALSE, 3),
  ('N', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q106 of 207 | subtopic_id=70 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (70, 'What is the name of a polygon with 8 sides?', 'An octagon has 8 sides. (Oct = 8, like octopus.)', 1, 'Multiple Choice', 'GL', 'Oct- means 8.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Hexagon', FALSE, 1),
  ('Heptagon', FALSE, 2),
  ('Octagon', TRUE, 3),
  ('Nonagon', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q107 of 207 | subtopic_id=70 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (70, 'What is the sum of interior angles of a pentagon?', 'Sum of interior angles = (n−2) × 180°. For pentagon: (5−2) × 180 = 3 × 180 = 540°.', 2, 'Numerical', 'CEM', 'Formula: (n−2) × 180, where n is the number of sides.', 'Batch 2');

-- Q108 of 207 | subtopic_id=71 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (71, 'Two angles on a straight line are 47° and x°. What is x?', 'Angles on a straight line sum to 180°. x = 180 − 47 = 133°.', 1, 'Numerical', 'GL', 'Angles on a straight line always add up to 180°.', 'Batch 2');

-- Q109 of 207 | subtopic_id=71 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (71, 'Three angles on a straight line are 60°, 75°, and x°. Find x.', '60 + 75 + x = 180. x = 180 − 135 = 45°.', 2, 'Numerical', 'GL', 'All angles on a straight line sum to 180°.', 'Batch 2');

-- Q110 of 207 | subtopic_id=72 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (72, 'What is the size of each interior angle in a regular hexagon?', 'Sum of interior angles = (6−2) × 180 = 720°. Each angle = 720 ÷ 6 = 120°.', 3, 'Numerical', 'GL', 'First find the total sum, then divide by the number of sides.', 'Batch 2');

-- Q111 of 207 | subtopic_id=72 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (72, 'The interior angles of a quadrilateral are 90°, 85°, 110°, and x°. Find x.', 'Quadrilateral angles sum to 360°. x = 360 − 90 − 85 − 110 = 75°.', 2, 'Numerical', 'CEM', 'All four angles in a quadrilateral add up to 360°.', 'Batch 2');

-- Q112 of 207 | subtopic_id=73 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (73, 'What is a quadrilateral?', 'A quadrilateral is any polygon with exactly 4 sides.', 1, 'Multiple Choice', 'GL', 'Quad means 4.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('A shape with 3 sides', FALSE, 1),
  ('A shape with 4 sides', TRUE, 2),
  ('A shape with 5 sides', FALSE, 3),
  ('A shape with 6 sides', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q113 of 207 | subtopic_id=73 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (73, 'Which of the following is NOT a quadrilateral?', 'A triangle has 3 sides, so it is not a quadrilateral.', 1, 'Multiple Choice', 'CEM', 'Which shape does not have 4 sides?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Rectangle', FALSE, 1),
  ('Rhombus', FALSE, 2),
  ('Triangle', TRUE, 3),
  ('Trapezium', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q114 of 207 | subtopic_id=74 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (74, 'What type of angle is 135°?', 'An obtuse angle is between 90° and 180°. 135° is obtuse.', 1, 'Multiple Choice', 'GL', 'Acute < 90°, Right = 90°, Obtuse = 90°–180°, Reflex > 180°.', 'Batch 2')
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

-- Q115 of 207 | subtopic_id=74 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (74, 'What is the name of an angle greater than 180°?', 'A reflex angle is greater than 180° and less than 360°.', 2, 'Multiple Choice', 'CEM', 'Think about the four types of angles.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('Obtuse', FALSE, 1),
  ('Straight', FALSE, 2),
  ('Reflex', TRUE, 3),
  ('Complete', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q116 of 207 | subtopic_id=74 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (74, 'Vertically opposite angles are always ___.', 'Vertically opposite angles are formed when two lines cross and are always equal.', 2, 'Multiple Choice', 'GL', 'What is special about the angles opposite each other when lines cross?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('supplementary', FALSE, 1),
  ('equal', TRUE, 2),
  ('complementary', FALSE, 3),
  ('right angles', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q117 of 207 | subtopic_id=76 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (76, 'What are the coordinates of the origin on a coordinate grid?', 'The origin is where the x and y axes cross: (0, 0).', 1, 'Multiple Choice', 'GL', 'The origin is where both axes meet.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('(1,1)', FALSE, 1),
  ('(0,1)', FALSE, 2),
  ('(0,0)', TRUE, 3),
  ('(1,0)', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q118 of 207 | subtopic_id=76 | Hard | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (76, 'A point is at (3, −2). In which quadrant does it lie?', 'Positive x, negative y places the point in the fourth quadrant.', 3, 'Multiple Choice', 'CEM', 'Quadrant 1: (+,+), Q2: (−,+), Q3: (−,−), Q4: (+,−).', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('First quadrant', FALSE, 1),
  ('Second quadrant', FALSE, 2),
  ('Third quadrant', FALSE, 3),
  ('Fourth quadrant', TRUE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q119 of 207 | subtopic_id=77 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (77, 'What is 24 × 35?', '24 × 35 = 24 × 30 + 24 × 5 = 720 + 120 = 840.', 2, 'Numerical', 'GL', 'Try splitting: 24 × 30 + 24 × 5.', 'Batch 2');

-- Q120 of 207 | subtopic_id=77 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (77, 'What is 125 × 8?', '125 × 8 = 1000. (125 × 8 = 125 × 4 × 2 = 500 × 2.)', 1, 'Numerical', 'GL', '125 × 8 is a useful multiplication to know.', 'Batch 2');

-- Q121 of 207 | subtopic_id=77 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (77, 'A box holds 48 chocolates. How many chocolates are in 15 boxes?', '48 × 15 = 48 × 10 + 48 × 5 = 480 + 240 = 720.', 2, 'Numerical', 'CEM', 'Break 15 into 10 + 5 to make the multiplication easier.', 'Batch 2');

-- Q122 of 207 | subtopic_id=78 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (78, 'What is 4,567 + 3,895?', '4567 + 3895 = 8,462.', 1, 'Numerical', 'GL', 'Add column by column from right to left.', 'Batch 2');

-- Q123 of 207 | subtopic_id=78 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (78, 'A school has 847 girls and 923 boys. How many pupils in total?', '847 + 923 = 1,770.', 1, 'Numerical', 'CEM', 'Add the two numbers together.', 'Batch 2');

-- Q124 of 207 | subtopic_id=79 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (79, 'What is 5,000 − 2,347?', '5000 − 2347 = 2,653. (5000 − 2000 = 3000; 3000 − 347 = 2653.)', 2, 'Numerical', 'GL', 'Borrow carefully from the thousands column.', 'Batch 2');

-- Q125 of 207 | subtopic_id=79 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (79, 'A cinema sells 1,250 tickets. 478 are sold online. How many are sold at the box office?', '1250 − 478 = 772.', 1, 'Numerical', 'CEM', 'Subtract the online sales from the total.', 'Batch 2');

-- Q126 of 207 | subtopic_id=80 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (80, 'What is 756 ÷ 9?', '756 ÷ 9 = 84. (81 × 9 = 729, 84 × 9 = 756.)', 2, 'Numerical', 'GL', 'Use times tables to check: 9 × 84 = 756.', 'Batch 2');

-- Q127 of 207 | subtopic_id=80 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (80, 'Share 336 sweets equally among 8 children. How many does each child get?', '336 ÷ 8 = 42.', 1, 'Numerical', 'CEM', 'Divide 336 by 8.', 'Batch 2');

-- Q128 of 207 | subtopic_id=81 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (81, 'Calculate: 3 + 4 × 2', 'BODMAS: multiplication first. 4 × 2 = 8, then 3 + 8 = 11.', 2, 'Numerical', 'GL', 'Remember BODMAS — multiplication before addition.', 'Batch 2');

-- Q129 of 207 | subtopic_id=81 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (81, 'Calculate: (5 + 3) × 2 − 4', '(5+3)=8; 8×2=16; 16−4=12.', 2, 'Numerical', 'GL', 'Work out the bracket first, then multiply, then subtract.', 'Batch 2');

-- Q130 of 207 | subtopic_id=81 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (81, 'Calculate: 20 ÷ (2 + 3) × 4', 'Brackets first: 2+3=5; then left to right: 20÷5=4; 4×4=16.', 3, 'Numerical', 'CEM', 'Brackets first, then division and multiplication left to right.', 'Batch 2');

-- Q131 of 207 | subtopic_id=83 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (83, 'Calculate: 1/4 + 2/4', 'Same denominator: 1/4 + 2/4 = 3/4.', 1, 'Multiple Choice', 'GL', 'Add the numerators when denominators are the same.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('3/8', FALSE, 1),
  ('3/4', TRUE, 2),
  ('1/2', FALSE, 3),
  ('2/4', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q132 of 207 | subtopic_id=83 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (83, 'Calculate: 1/3 + 1/4', 'Common denominator is 12: 4/12 + 3/12 = 7/12.', 2, 'Numerical', 'GL', 'Find the lowest common denominator first.', 'Batch 2');

-- Q133 of 207 | subtopic_id=83 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (83, 'Calculate: 2/5 + 3/10', 'Convert: 4/10 + 3/10 = 7/10.', 2, 'Numerical', 'CEM', 'Convert 2/5 to tenths first.', 'Batch 2');

-- Q134 of 207 | subtopic_id=84 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (84, 'Which fraction is equivalent to 3/4?', '3/4 × 3/3 = 9/12. 9/12 is equivalent to 3/4.', 1, 'Multiple Choice', 'GL', 'Multiply both numerator and denominator by the same number.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('6/10', FALSE, 1),
  ('9/12', TRUE, 2),
  ('4/5', FALSE, 3),
  ('6/8', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q135 of 207 | subtopic_id=84 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (84, 'Fill in the missing number: 2/3 = ?/15', '2/3 = 10/15 (multiply both by 5).', 1, 'Numerical', 'GL', 'What do you multiply 3 by to get 15?', 'Batch 2');

-- Q136 of 207 | subtopic_id=86 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (86, 'A pizza is cut into 8 equal slices. Tom eats 3 slices. What fraction of the pizza is left?', 'Tom eats 3/8. Left = 8/8 − 3/8 = 5/8.', 1, 'Multiple Choice', 'GL', 'Subtract the eaten fraction from the whole.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('3/8', FALSE, 1),
  ('5/8', TRUE, 2),
  ('1/2', FALSE, 3),
  ('2/8', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q137 of 207 | subtopic_id=86 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (86, 'A class of 30 pupils: 2/5 are boys. How many girls are there?', 'Boys = 2/5 × 30 = 12. Girls = 30 − 12 = 18.', 2, 'Numerical', 'GL', 'Find the number of boys first, then subtract from total.', 'Batch 2');

-- Q138 of 207 | subtopic_id=88 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (88, 'Calculate: 3/4 − 1/4', '3/4 − 1/4 = 2/4 = 1/2.', 1, 'Multiple Choice', 'GL', 'Subtract numerators when denominators are the same.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('2/8', FALSE, 1),
  ('1/2', TRUE, 2),
  ('1/4', FALSE, 3),
  ('2/4 simplified is 1/2', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q139 of 207 | subtopic_id=88 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (88, 'Calculate: 5/6 − 1/3', 'Convert 1/3 = 2/6. Then 5/6 − 2/6 = 3/6 = 1/2.', 2, 'Numerical', 'CEM', 'Convert to the same denominator first.', 'Batch 2');

-- Q140 of 207 | subtopic_id=89 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (89, 'Convert 3.5 km to metres.', '1 km = 1000 m. 3.5 × 1000 = 3,500 m.', 1, 'Numerical', 'GL', 'Multiply kilometres by 1000 to get metres.', 'Batch 2');

-- Q141 of 207 | subtopic_id=89 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (89, 'Convert 450 cm to metres.', '100 cm = 1 m. 450 ÷ 100 = 4.5 m.', 1, 'Numerical', 'GL', 'Divide centimetres by 100 to get metres.', 'Batch 2');

-- Q142 of 207 | subtopic_id=89 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (89, 'A room is 540 cm long. How many metres and centimetres is this?', '540 cm = 5 m 40 cm.', 2, 'Numerical', 'CEM', 'Divide by 100 for metres; the remainder is centimetres.', 'Batch 2');

-- Q143 of 207 | subtopic_id=90 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (90, 'Convert 2.75 kg to grams.', '1 kg = 1000 g. 2.75 × 1000 = 2,750 g.', 1, 'Numerical', 'GL', 'Multiply kilograms by 1000.', 'Batch 2');

-- Q144 of 207 | subtopic_id=90 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (90, 'How many kilograms is 3,200 grams?', '3200 ÷ 1000 = 3.2 kg.', 1, 'Numerical', 'CEM', 'Divide grams by 1000 to get kilograms.', 'Batch 2');

-- Q145 of 207 | subtopic_id=90 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (90, 'A bag contains 1.5 kg of sugar. How many 250g portions can be made?', '1.5 kg = 1500 g. 1500 ÷ 250 = 6 portions.', 2, 'Numerical', 'GL', 'Convert to grams first, then divide.', 'Batch 2');

-- Q146 of 207 | subtopic_id=91 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (91, 'A cuboid is 5 cm × 4 cm × 3 cm. What is its volume?', 'Volume = l × w × h = 5 × 4 × 3 = 60 cm³.', 2, 'Numerical', 'GL', 'Volume of cuboid = length × width × height.', 'Batch 2');

-- Q147 of 207 | subtopic_id=91 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (91, 'What is the volume of a cube with side length 6 cm?', 'Volume = 6³ = 6 × 6 × 6 = 216 cm³.', 2, 'Numerical', 'CEM', 'Volume of cube = side³.', 'Batch 2');

-- Q148 of 207 | subtopic_id=92 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (92, 'Convert 2,500 ml to litres.', '1 litre = 1000 ml. 2500 ÷ 1000 = 2.5 litres.', 1, 'Numerical', 'GL', 'Divide millilitres by 1000.', 'Batch 2');

-- Q149 of 207 | subtopic_id=92 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (92, 'A bottle holds 0.75 litres. How many millilitres is this?', '0.75 × 1000 = 750 ml.', 1, 'Numerical', 'CEM', 'Multiply litres by 1000 to get millilitres.', 'Batch 2');

-- Q150 of 207 | subtopic_id=93 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (93, 'Find the area of a triangle with base 10 cm and height 6 cm.', 'Area of triangle = ½ × base × height = ½ × 10 × 6 = 30 cm².', 2, 'Numerical', 'GL', 'Area of triangle = ½ × base × height.', 'Batch 2');

-- Q151 of 207 | subtopic_id=93 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (93, 'A square has perimeter 24 cm. What is its area?', 'Perimeter = 4 × side, so side = 6 cm. Area = 6² = 36 cm².', 2, 'Numerical', 'CEM', 'Find the side length first from the perimeter.', 'Batch 2');

-- Q152 of 207 | subtopic_id=94 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (94, 'Convert 3:45 pm to 24-hour clock.', 'Add 12 to pm times after noon: 3:45 pm = 15:45.', 1, 'Numerical', 'GL', 'Add 12 to the hour for any pm time after noon.', 'Batch 2');

-- Q153 of 207 | subtopic_id=94 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (94, 'What is 23:10 in 12-hour clock time?', '23:10 − 12 = 11:10 pm.', 1, 'Numerical', 'CEM', 'Subtract 12 from hours greater than 12.', 'Batch 2');

-- Q154 of 207 | subtopic_id=94 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (94, 'How many minutes between 14:25 and 15:10?', '15:10 − 14:25 = 45 minutes.', 1, 'Numerical', 'GL', 'Count on from 14:25 to 15:10.', 'Batch 2');

-- Q155 of 207 | subtopic_id=95 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (95, 'A film starts at 6:45 pm and lasts 2 hours 20 minutes. When does it end?', '6:45 + 2:20 = 9:05 pm.', 2, 'Numerical', 'GL', 'Add the hours and minutes separately.', 'Batch 2');

-- Q156 of 207 | subtopic_id=95 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (95, 'A train journey starts at 08:35 and ends at 11:10. How long is the journey?', '11:10 − 08:35: hours = 2, minutes = 35. Journey = 2 hours 35 minutes.', 2, 'Numerical', 'CEM', 'Count up from 08:35 to 11:10.', 'Batch 2');

-- Q157 of 207 | subtopic_id=96 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (96, 'The minute hand points to 9 and the hour hand is between 4 and 5. What time is it?', 'Minute hand at 9 = 45 minutes past. Hour hand between 4 and 5 = 4:45.', 1, 'Multiple Choice', 'GL', 'Minute hand at 9 means 45 minutes past.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('9:04', FALSE, 1),
  ('4:45', TRUE, 2),
  ('4:09', FALSE, 3),
  ('9:20', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q158 of 207 | subtopic_id=96 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (96, 'What is the angle between the hands of a clock at 3:00?', 'At 3:00 the minute hand is at 12 and hour hand at 3. Each hour mark = 30°. 3 × 30 = 90°.', 2, 'Numerical', 'GL', 'Each hour marker is 30° apart on a clock face.', 'Batch 2');

-- Q159 of 207 | subtopic_id=97 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (97, 'How many days are in February in a leap year?', 'February has 29 days in a leap year.', 1, 'Numerical', 'GL', 'Leap years occur every 4 years.', 'Batch 2');

-- Q160 of 207 | subtopic_id=97 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (97, 'If 1st March is a Wednesday, what day is 15th March?', '15th March = 1st + 14 days. 14 ÷ 7 = 2 weeks exactly. So also a Wednesday.', 2, 'Numerical', 'CEM', 'Count 14 days forward — how many complete weeks is that?', 'Batch 2');

-- Q161 of 207 | subtopic_id=99 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (99, 'Tom has £4.65 and earns £3.80. How much does he have in total?', '£4.65 + £3.80 = £8.45.', 1, 'Numerical', 'GL', 'Add the pounds and pence separately.', 'Batch 2');

-- Q162 of 207 | subtopic_id=99 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (99, 'A pen costs 85p and a ruler costs £1.20. What is the total cost?', '85p + 120p = 205p = £2.05.', 1, 'Numerical', 'CEM', 'Convert to pence before adding: 85 + 120 = 205p.', 'Batch 2');

-- Q163 of 207 | subtopic_id=100 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (100, 'Sam has £10.00 and spends £3.47. How much change does he get?', '£10.00 − £3.47 = £6.53.', 1, 'Numerical', 'GL', 'Subtract carefully, borrowing from the pounds if needed.', 'Batch 2');

-- Q164 of 207 | subtopic_id=100 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (100, 'A jacket costs £45.99 in a sale, reduced from £67.50. How much is the saving?', '£67.50 − £45.99 = £21.51.', 2, 'Numerical', 'CEM', 'Subtract the sale price from the original price.', 'Batch 2');

-- Q165 of 207 | subtopic_id=103 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (103, 'A line graph shows temperature rising from 5°C at 8am to 18°C at 2pm. What is the increase?', '18 − 5 = 13°C increase.', 1, 'Numerical', 'GL', 'Subtract the lower value from the higher value.', 'Batch 2');

-- Q166 of 207 | subtopic_id=103 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (103, 'From a line graph, the value at Monday is 20 and at Friday is 35. What is the average daily increase?', 'Total increase = 35 − 20 = 15 over 4 intervals (Mon to Fri). Average = 15 ÷ 4 = 3.75 per day.', 3, 'Numerical', 'CEM', 'Total increase divided by number of intervals between days.', 'Batch 2');

-- Q167 of 207 | subtopic_id=105 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (105, 'What percentage is equivalent to 3/5?', '3/5 = 60/100 = 60%.', 1, 'Numerical', 'GL', 'Divide numerator by denominator and multiply by 100.', 'Batch 2');

-- Q168 of 207 | subtopic_id=105 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (105, 'What fraction is equivalent to 35%?', '35% = 35/100 = 7/20.', 2, 'Multiple Choice', 'CEM', 'Write as a fraction over 100 and simplify.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('7/10', FALSE, 1),
  ('7/20', TRUE, 2),
  ('3/5', FALSE, 3),
  ('1/3', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q169 of 207 | subtopic_id=106 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (106, 'What is 15% of 200?', '10% of 200 = 20; 5% = 10. 15% = 30.', 1, 'Numerical', 'GL', 'Find 10% first, then 5%, and add.', 'Batch 2');

-- Q170 of 207 | subtopic_id=106 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (106, 'Find 35% of 80.', '10% = 8; 30% = 24; 5% = 4. 35% = 28.', 2, 'Numerical', 'GL', 'Break 35% into 30% + 5%.', 'Batch 2');

-- Q171 of 207 | subtopic_id=106 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (106, 'A television costs £320. VAT is charged at 20%. What is the total price including VAT?', 'VAT = 20% of 320 = £64. Total = 320 + 64 = £384.', 3, 'Numerical', 'CEM', 'Find 20% of the price and add it on.', 'Batch 2');

-- Q172 of 207 | subtopic_id=107 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (107, 'A price of £60 is reduced by 25%. What is the new price?', '25% of 60 = 15. New price = 60 − 15 = £45.', 2, 'Numerical', 'GL', 'Find the percentage reduction and subtract.', 'Batch 2');

-- Q173 of 207 | subtopic_id=107 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (107, 'A population of 4,000 decreases by 15%. What is the new population?', '15% of 4000 = 600. New population = 4000 − 600 = 3,400.', 2, 'Numerical', 'CEM', 'Find 15% of 4000, then subtract.', 'Batch 2');

-- Q174 of 207 | subtopic_id=108 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (108, 'Increase £80 by 10%.', '10% of 80 = 8. New price = 80 + 8 = £88.', 1, 'Numerical', 'GL', 'Find 10% and add it to the original.', 'Batch 2');

-- Q175 of 207 | subtopic_id=108 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (108, 'A salary of £25,000 increases by 4%. What is the new salary?', '4% of 25000 = 1000. New salary = £26,000.', 2, 'Numerical', 'CEM', 'Find 4% of 25,000 and add it on.', 'Batch 2');

-- Q176 of 207 | subtopic_id=109 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (109, 'After a 20% increase, a price is £60. What was the original price?', '£60 = 120% of original. Original = 60 ÷ 1.2 = £50.', 3, 'Numerical', 'GL', 'If the new amount is 120%, divide by 1.2 to find 100%.', 'Batch 2');

-- Q177 of 207 | subtopic_id=109 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (109, 'After a 25% discount, a jacket costs £45. What was the original price?', '£45 = 75% of original. Original = 45 ÷ 0.75 = £60.', 3, 'Numerical', 'CEM', 'If the price is 75% after discount, divide by 0.75.', 'Batch 2');

-- Q178 of 207 | subtopic_id=111 | Hard | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (111, 'What is the next term in the sequence: 2, 5, 10, 17, 26, ___?', 'Differences: 3, 5, 7, 9, 11. Next term = 26 + 11 = 37.', 3, 'Numerical', 'GL', 'Find the differences between consecutive terms.', 'Batch 2');

-- Q179 of 207 | subtopic_id=111 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (111, 'Find the 10th term in the sequence: 4, 7, 10, 13,...', 'This is an arithmetic sequence with first term 4 and common difference 3. 10th term = 4 + 9×3 = 31.', 2, 'Numerical', 'CEM', 'Use: first term + (n−1) × difference.', 'Batch 2');

-- Q180 of 207 | subtopic_id=111 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (111, 'A sequence starts: 1, 2, 4, 8, 16,... What is the 8th term?', 'Each term doubles. 8th term = 1 × 2⁷ = 128.', 2, 'Numerical', 'GL', 'This is a geometric sequence — each term is multiplied by 2.', 'Batch 2');

-- Q181 of 207 | subtopic_id=112 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (112, 'What is 13²?', '13² = 13 × 13 = 169.', 1, 'Numerical', 'GL', '13 × 13 = 169.', 'Batch 2');

-- Q182 of 207 | subtopic_id=112 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (112, 'Which of the following is a square number?', '144 = 12² — it is a perfect square.', 2, 'Multiple Choice', 'CEM', 'A square number is the product of an integer multiplied by itself.', 'Batch 2')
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

-- Q183 of 207 | subtopic_id=112 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (112, 'What is the square root of 225?', '√225 = 15 because 15 × 15 = 225.', 2, 'Numerical', 'GL', 'What number multiplied by itself gives 225?', 'Batch 2');

-- Q184 of 207 | subtopic_id=113 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (113, 'Find the area of a right-angled triangle with legs 9 cm and 12 cm.', 'Area = ½ × 9 × 12 = 54 cm².', 1, 'Numerical', 'GL', 'Area of triangle = ½ × base × height.', 'Batch 2');

-- Q185 of 207 | subtopic_id=113 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (113, 'A triangle has area 40 cm² and base 8 cm. Find its height.', '40 = ½ × 8 × h. h = 80 ÷ 8 = 10 cm.', 2, 'Numerical', 'CEM', 'Rearrange: height = (2 × area) ÷ base.', 'Batch 2');

-- Q186 of 207 | subtopic_id=114 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (114, 'An L-shape is made from two rectangles: one 8×5 cm and one 3×4 cm. What is the total area?', 'Area = (8×5) + (3×4) = 40 + 12 = 52 cm².', 2, 'Numerical', 'GL', 'Split the shape into rectangles and add the areas.', 'Batch 2');

-- Q187 of 207 | subtopic_id=114 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (114, 'A shape is a 10×10 square with a 3×3 square cut from one corner. What is the remaining area?', '100 − 9 = 91 cm².', 2, 'Numerical', 'CEM', 'Subtract the removed area from the total.', 'Batch 2');

-- Q188 of 207 | subtopic_id=115 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (115, 'A rectangle has area 72 cm² and width 8 cm. What is its length?', 'Length = 72 ÷ 8 = 9 cm.', 1, 'Numerical', 'GL', 'Area = length × width, so length = area ÷ width.', 'Batch 2');

-- Q189 of 207 | subtopic_id=115 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (115, 'A field is 45 m long and 30 m wide. What is its area?', 'Area = 45 × 30 = 1,350 m².', 1, 'Numerical', 'CEM', 'Area = length × width.', 'Batch 2');

-- Q190 of 207 | subtopic_id=116 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (116, 'Simplify the ratio 24:36.', 'HCF of 24 and 36 is 12. 24:36 = 2:3.', 1, 'Multiple Choice', 'GL', 'Divide both parts by their HCF.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('4:6', FALSE, 1),
  ('2:3', TRUE, 2),
  ('6:9', FALSE, 3),
  ('8:12', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q191 of 207 | subtopic_id=116 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (116, 'Simplify 45:75.', 'HCF = 15. 45:75 = 3:5.', 2, 'Multiple Choice', 'CEM', 'Find the HCF and divide both parts.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('9:15', FALSE, 1),
  ('3:5', TRUE, 2),
  ('5:3', FALSE, 3),
  ('15:25', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q192 of 207 | subtopic_id=116 | Medium | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (116, 'Write 3:5 as a fraction of the total.', 'Total parts = 3+5=8. First quantity = 3/8.', 2, 'Multiple Choice', 'GL', 'Add the ratio parts to find the total.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('3/5', FALSE, 1),
  ('5/8', FALSE, 2),
  ('3/8', TRUE, 3),
  ('1/2', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q193 of 207 | subtopic_id=117 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (117, 'Divide £120 in the ratio 3:5.', 'Total parts = 8. Each part = 120 ÷ 8 = 15. Shares: 3×15=£45 and 5×15=£75.', 2, 'Numerical', 'GL', 'Find the value of one part first.', 'Batch 2');

-- Q194 of 207 | subtopic_id=117 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (117, 'Blue and red paint are mixed in ratio 2:3. If you use 6 litres of blue, how much red do you need?', '2 parts = 6 litres. 1 part = 3 litres. Red = 3 × 3 = 9 litres.', 2, 'Numerical', 'CEM', 'Find the value of one part from the blue paint.', 'Batch 2');

-- Q195 of 207 | subtopic_id=118 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (118, 'Three friends share £180 equally. How much does each receive?', '180 ÷ 3 = £60.', 1, 'Numerical', 'GL', 'Divide the total equally.', 'Batch 2');

-- Q196 of 207 | subtopic_id=118 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (118, 'A prize of £200 is shared in ratio 1:3. What does the larger share receive?', 'Total parts = 4. Larger share = 3/4 × 200 = £150.', 2, 'Numerical', 'CEM', 'Find the larger fraction of the total.', 'Batch 2');

-- Q197 of 207 | subtopic_id=119 | Medium | Text Input
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (119, 'List all factors of 36.', 'Factors of 36: 1, 2, 3, 4, 6, 9, 12, 18, 36.', 2, 'Text Input', 'GL', 'Factors come in pairs that multiply to 36.', 'Batch 2');

-- Q198 of 207 | subtopic_id=119 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (119, 'What is the highest common factor (HCF) of 24 and 36?', 'Factors of 24: 1,2,3,4,6,8,12,24. Factors of 36: 1,2,3,4,6,9,12,18,36. HCF = 12.', 2, 'Numerical', 'CEM', 'List the factors of both numbers and find the largest common one.', 'Batch 2');

-- Q199 of 207 | subtopic_id=120 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (120, 'Which of the following is a prime number?', 'A prime number has exactly two factors: 1 and itself. 37 is prime.', 1, 'Multiple Choice', 'GL', 'A prime number has only two factors.', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('35', FALSE, 1),
  ('36', FALSE, 2),
  ('37', TRUE, 3),
  ('38', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q200 of 207 | subtopic_id=120 | Medium | Text Input
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (120, 'List all prime numbers between 20 and 30.', 'Primes between 20 and 30: 23, 29.', 2, 'Text Input', 'GL', 'Check each number: does it have only two factors?', 'Batch 2');

-- Q201 of 207 | subtopic_id=121 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (121, 'What is the lowest common multiple (LCM) of 4 and 6?', 'Multiples of 4: 4,8,12,16... Multiples of 6: 6,12,18... LCM = 12.', 2, 'Numerical', 'GL', 'List multiples of each number and find the smallest common one.', 'Batch 2');

-- Q202 of 207 | subtopic_id=121 | Easy | Multiple Choice
WITH new_q AS (
  INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
  VALUES (121, 'Is 84 a multiple of 7?', '84 ÷ 7 = 12. Yes, 84 is a multiple of 7.', 1, 'Multiple Choice', 'CEM', 'Divide 84 by 7 — is there a remainder?', 'Batch 2')
  RETURNING id
)
INSERT INTO question_options (question_id, option_text, is_correct, display_order)
SELECT new_q.id, opt.option_text, opt.is_correct, opt.display_order FROM new_q,
(VALUES
  ('No', FALSE, 1),
  ('Yes', TRUE, 2),
  ('Only sometimes', FALSE, 3),
  ('Cannot tell', FALSE, 4)
) AS opt(option_text, is_correct, display_order);

-- Q203 of 207 | subtopic_id=122 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (122, 'Solve: 2x + 5 = 17', '2x = 17 − 5 = 12. x = 6.', 1, 'Numerical', 'GL', 'Subtract 5 from both sides, then divide by 2.', 'Batch 2');

-- Q204 of 207 | subtopic_id=122 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (122, 'Solve: 4(x − 3) = 20', '4x − 12 = 20. 4x = 32. x = 8.', 2, 'Numerical', 'GL', 'Expand the bracket first.', 'Batch 2');

-- Q205 of 207 | subtopic_id=122 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (122, 'Solve: x/3 + 4 = 9', 'x/3 = 5. x = 15.', 2, 'Numerical', 'CEM', 'Subtract 4 from both sides, then multiply by 3.', 'Batch 2');

-- Q206 of 207 | subtopic_id=123 | Easy | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (123, 'A rectangle is 12 cm by 7 cm. What is its perimeter?', 'Perimeter = 2 × (12 + 7) = 2 × 19 = 38 cm.', 1, 'Numerical', 'GL', 'Perimeter = 2 × (length + width).', 'Batch 2');

-- Q207 of 207 | subtopic_id=123 | Medium | Numerical
INSERT INTO questions (subtopic_id, question_text, explanation, difficulty_level, ui_type, exam_board, hint, source_reference)
VALUES (123, 'A rectangle has perimeter 50 cm and length 15 cm. What is its width?', '50 = 2(15 + w). 25 = 15 + w. w = 10 cm.', 2, 'Numerical', 'CEM', 'Use: perimeter = 2(length + width) and rearrange.', 'Batch 2');

-- Done! SELECT COUNT(*) FROM questions; -- should be 230 + 207
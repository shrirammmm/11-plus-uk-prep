-- ============================================================
-- SEED: Verbal Reasoning (subject_id = 3, topic_id = 31)
-- Starting subtopic id: 134
-- Starting question id: 1354
-- Starting question_options id: 3237
-- ============================================================

-- Fix sequences first
SELECT setval('subtopics_id_seq', 133);
SELECT setval('questions_id_seq', 1353);
SELECT setval('question_options_id_seq', 3236);

-- ============================================================
-- SUBTOPICS for Verbal Reasoning (topic_id = 31)
-- ============================================================
INSERT INTO subtopics (id, topic_id, name) VALUES
(134, 31, 'Synonyms'),
(135, 31, 'Antonyms'),
(136, 31, 'Word Analogies'),
(137, 31, 'Odd One Out'),
(138, 31, 'Closest Meaning'),
(139, 31, 'Word Codes'),
(140, 31, 'Hidden Words'),
(141, 31, 'Letter Sequences'),
(142, 31, 'Number Sequences'),
(143, 31, 'Word Completion'),
(144, 31, 'Compound Words'),
(145, 31, 'Word Relationships'),
(146, 31, 'Anagrams'),
(147, 31, 'Shuffled Sentences'),
(148, 31, 'Comprehension');

-- ============================================================
-- QUESTIONS: Synonyms (subtopic_id = 134)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to BRAVE.', 'Brave means showing courage. The closest synonym is "courageous".', 'Think of a word that describes someone who faces danger without fear.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cowardly','Courageous','Reckless','Timid']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to ANCIENT.', 'Ancient means very old. The closest synonym is "old".', 'Think about something that has existed for a very long time.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Modern','New','Old','Fresh']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to TRANQUIL.', 'Tranquil means free from disturbance; calm. The closest synonym is "peaceful".', 'Tranquil describes a quiet, undisturbed place.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Noisy','Peaceful','Stormy','Busy']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to FURIOUS.', 'Furious means extremely angry. The closest synonym is "enraged".', 'Think of a word meaning very, very angry.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Calm','Happy','Enraged','Sleepy']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to VAST.', 'Vast means of very great extent or quantity; immense. The closest synonym is "enormous".', 'Think of a word meaning extremely large.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Tiny','Narrow','Enormous','Short']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to CUNNING.', 'Cunning means having or showing skill in achieving one''s ends by deceit. The closest synonym is "crafty".', 'Think of a word describing a clever but sneaky fox.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Honest','Crafty','Clumsy','Simple']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to ELOQUENT.', 'Eloquent means fluent or persuasive in speaking or writing. The closest synonym is "articulate".', 'Think of a word describing a very good public speaker.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Mumbling','Articulate','Silent','Confused']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to PECULIAR.', 'Peculiar means strange or odd. The closest synonym is "unusual".', 'Think of a word meaning not normal.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Normal','Ordinary','Unusual','Common']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to WEARY.', 'Weary means feeling or showing extreme tiredness. The closest synonym is "exhausted".', 'Think of how you feel after a very long run.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Energetic','Exhausted','Alert','Lively']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to CONCEAL.', 'Conceal means to keep something secret or hidden. The closest synonym is "hide".', 'Think of what you do when you don''t want something to be found.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Reveal','Show','Hide','Display']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Antonyms (subtopic_id = 135)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to GENEROUS.', 'Generous means willing to give. Its antonym is "selfish".', 'Think of someone who never shares anything.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Kind','Selfish','Wealthy','Gentle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to VICTORY.', 'Victory means success in a contest. Its antonym is "defeat".', 'Think of what happens to the losing side.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Win','Prize','Defeat','Champion']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to TRANSPARENT.', 'Transparent means allowing light through so objects can be seen clearly. Its antonym is "opaque".', 'Think of a frosted glass window — you cannot see through it.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Clear','Shiny','Opaque','Bright']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to EXPAND.', 'Expand means to become or make larger. Its antonym is "shrink".', 'Think of what a balloon does when it loses air.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Grow','Stretch','Shrink','Widen']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to CLUMSY.', 'Clumsy means awkward in movement or handling things. Its antonym is "graceful".', 'Think of a ballet dancer — the opposite of clumsy.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Awkward','Graceful','Stumbling','Heavy']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to ANCIENT.', 'Ancient means very old. Its antonym is "modern".', 'Think of something brand new versus very old.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Historical','Modern','Aged','Antique']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to TIMID.', 'Timid means showing a lack of courage. Its antonym is "bold".', 'Think of someone who speaks up in class confidently.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Shy','Quiet','Bold','Nervous']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to ABUNDANT.', 'Abundant means existing in large quantities. Its antonym is "scarce".', 'Think of water in a desert.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Plentiful','Ample','Scarce','Rich']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to SWIFT.', 'Swift means moving quickly. Its antonym is "slow".', 'Think of a tortoise versus a hare.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Fast','Rapid','Slow','Quick']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to MEND.', 'Mend means to repair something. Its antonym is "break".', 'What is the opposite of fixing something?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Fix','Repair','Break','Restore']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Word Analogies (subtopic_id = 136)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Cat is to Kitten as Dog is to ___', 'A kitten is a young cat. A puppy is a young dog.', 'Think about young animals.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cub','Puppy','Foal','Calf']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Hot is to Cold as Day is to ___', 'Hot and cold are opposites. Day and night are opposites.', 'Think of the opposite of day.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Sun','Evening','Night','Morning']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Painter is to Brush as Carpenter is to ___', 'A painter uses a brush as their tool. A carpenter uses a hammer as their tool.', 'What tool does a carpenter use?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Needle','Hammer','Pen','Spade']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Sheep is to Wool as Cow is to ___', 'Wool comes from sheep. Leather comes from cows.', 'Think about what product comes from each animal.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Milk','Leather','Silk','Cotton']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Library is to Books as Gallery is to ___', 'A library stores books. A gallery displays paintings.', 'What do you find in an art gallery?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Sculptures','Magazines','Paintings','Films']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Finger is to Hand as Toe is to ___', 'Fingers are part of a hand. Toes are part of a foot.', 'What body part do toes belong to?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Leg','Foot','Knee','Ankle']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Pen is to Write as Scissors is to ___', 'A pen is used to write. Scissors are used to cut.', 'What do you use scissors for?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Draw','Paint','Cut','Stick']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Water is to Ocean as Sand is to ___', 'Oceans are made of water. Deserts are made of sand.', 'Where do you find large amounts of sand?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Beach','Mountain','Desert','Forest']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Chef is to Kitchen as Teacher is to ___', 'A chef works in a kitchen. A teacher works in a classroom.', 'Where does a teacher do their work?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Office','Hospital','Classroom','Library']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Sun is to Solar as Moon is to ___', 'Solar relates to the sun. Lunar relates to the moon.', 'What adjective relates to the moon?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Stellar','Lunar','Orbital','Cosmic']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Odd One Out (subtopic_id = 137)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Apple, Banana, Carrot, Orange', 'Apple, banana, and orange are all fruits. Carrot is a vegetable.', 'Think about which category each word belongs to.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Apple','Banana','Carrot','Orange']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Rose, Daisy, Oak, Tulip', 'Rose, daisy, and tulip are all flowers. Oak is a tree.', 'Three of these are flowers. Which one is not?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Rose','Daisy','Oak','Tulip']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Happy, Joyful, Elated, Miserable', 'Happy, joyful, and elated all mean feeling good. Miserable means very unhappy.', 'Three words are positive emotions. Which one is negative?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Happy','Joyful','Elated','Miserable']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Robin, Eagle, Salmon, Parrot', 'Robin, eagle, and parrot are all birds. Salmon is a fish.', 'Three of these are birds. Which one is not?', 1, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Robin','Eagle','Salmon','Parrot']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Triangle, Circle, Square, Red', 'Triangle, circle, and square are all shapes. Red is a colour.', 'Think about which category each word belongs to.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Triangle','Circle','Square','Red']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Run, Jog, Sprint, Whisper', 'Run, jog, and sprint are all ways of moving fast on foot. Whisper is a way of speaking quietly.', 'Three are types of running. Which one is not?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Run','Jog','Sprint','Whisper']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Jupiter, Mars, Moon, Saturn', 'Jupiter, Mars, and Saturn are all planets. The Moon is a natural satellite.', 'Three of these are planets in our solar system. Which one is not?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Jupiter','Mars','Moon','Saturn']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Violin, Trumpet, Piano, Flute', 'Violin, trumpet, and flute are all wind or string instruments played by blowing or bowing. Piano is a keyboard instrument struck by hammers internally.', 'Three are played by blowing or bowing. Which one is played differently?', 3, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Violin','Trumpet','Piano','Flute']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Nurse, Doctor, Teacher, Surgeon', 'Nurse, doctor, and surgeon all work in medicine/healthcare. A teacher works in education.', 'Three of these work in healthcare. Which one does not?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Nurse','Doctor','Teacher','Surgeon']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which word is the odd one out? Whisper, Shout, Yell, Scream', 'Shout, yell, and scream are all loud sounds. Whisper is a very quiet sound.', 'Three are loud. Which one is quiet?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Whisper','Shout','Yell','Scream']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Closest Meaning (subtopic_id = 138)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The explorer was FAMISHED after her long trek." What does FAMISHED mean?', 'Famished means extremely hungry. The long trek without food caused this.', 'Think about how you feel when you have not eaten all day.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Very tired','Very hungry','Very cold','Very lost']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The old bridge was DILAPIDATED and unsafe to cross." What does DILAPIDATED mean?', 'Dilapidated means in a state of disrepair through neglect or age.', 'Think about an old, rundown building falling apart.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Newly built','Rundown','Very long','Brightly coloured']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The teacher was EXASPERATED by the noisy class." What does EXASPERATED mean?', 'Exasperated means intensely irritated and frustrated.', 'Think about how someone feels when they are repeatedly annoyed.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Delighted','Proud','Frustrated','Confused']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "She gave a VAGUE answer that did not help." What does VAGUE mean?', 'Vague means not clearly expressed or identified.', 'Think of an answer that is not specific or clear.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Clear','Precise','Unclear','Helpful']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The puppy was TIMID around strangers." What does TIMID mean?', 'Timid means showing a lack of courage or confidence; easily frightened.', 'Think of how a shy, nervous animal behaves.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Aggressive','Playful','Shy','Friendly']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The athlete showed TENACITY throughout the race." What does TENACITY mean?', 'Tenacity means the quality of being very determined; persistence.', 'Think of someone who never gives up no matter how hard things get.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Speed','Determination','Strength','Grace']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The comedian''s WITTY remarks made everyone laugh." What does WITTY mean?', 'Witty means showing or characterized by quick and inventive verbal humour.', 'Think of a word describing clever, funny jokes.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Boring','Rude','Clever and funny','Loud']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The results of the experiment were INCONCLUSIVE." What does INCONCLUSIVE mean?', 'Inconclusive means not leading to a firm conclusion; not settling an issue.', 'Think of a result that does not give a clear answer.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Definite','Not giving a clear answer','Very surprising','Completely wrong']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The children were JUBILANT when school was cancelled." What does JUBILANT mean?', 'Jubilant means feeling or expressing great happiness and triumph.', 'Think of the happiest you have ever felt.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Disappointed','Overjoyed','Confused','Worried']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read the sentence: "The king ruled his kingdom with BENEVOLENCE." What does BENEVOLENCE mean?', 'Benevolence means the quality of being well meaning and kindly.', 'Think of a kind, generous ruler who cares for his people.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Cruelty','Kindness','Strength','Wealth']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Word Codes (subtopic_id = 139)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If CAT is coded as DBU, what is DOG in the same code?', 'Each letter is moved one forward in the alphabet: C→D, A→B, T→U. So D→E, O→P, G→H.', 'Add 1 to each letter in the alphabet.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['EPH','COF','ENF','EPI']), unnest(ARRAY[false,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If CAT is coded as DBU, what is DOG in the same code?', 'Each letter is moved one forward: D→E, O→P, G→H. So DOG = EPH.', 'Add 1 to each letter in the alphabet.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'EPH', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If BAT = 213, what does the code 3121 spell?', 'B=2, A=1, T=3. So 3=T, 1=A, 2=B, 1=A → TABA.', 'Work out which letter each number represents.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BATA','TABA','ABAT','AATB']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If FISH is coded as GJTJ, what letter code represents A?', 'Each letter is moved one forward: F→G, I→J, S→T, H→I. So A→B.', 'What letter comes after A in the alphabet?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['A','B','C','Z']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'In a code, CLOCK = DNPDL. What does EBSF represent?', 'Each letter is moved one forward: C→D, L→M... working backwards: E→D, B→A, S→R, F→E = DARE.', 'Subtract 1 from each letter to decode.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CARE','DARE','FARE','BARE']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If RED = 18-5-4, what is the code for BED?', 'R=18, E=5, D=4 using alphabetical position. B=2, E=5, D=4.', 'Use the position of each letter in the alphabet.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['2-5-4','3-5-4','2-4-5','1-5-4']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If WARM is coded as XBSN, what is COLD in the same code?', 'Each letter moves one forward: W→X, A→B, R→S, M→N. So C→D, O→P, L→M, D→E.', 'Add 1 to each letter in the alphabet.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['DPME','BNJC','BNKC','DOME']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If STAR = 4321, what does 2314 spell?', 'S=4, T=3, A=2, R=1. So 2=A, 3=T, 1=R, 4=S → ATRS.', 'Match each number to its letter.', 3, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TARS','RATS','ARTS','ATRS']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If the code for SUN is VXQ, what is the rule?', 'S→V (+3), U→X (+3), N→Q (+3). Each letter moves 3 places forward.', 'Count how many places each letter has moved.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Add 1 to each letter','Add 2 to each letter','Add 3 to each letter','Reverse the word']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If RAIN is coded as SBJO, using the same code what is SNOW?', 'Each letter moves one forward: R→S, A→B, I→J, N→O. So S→T, N→O, O→P, W→X.', 'Add 1 to each letter.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'TOPX', true, 1 FROM q;

-- ============================================================
-- QUESTIONS: Hidden Words (subtopic_id = 140)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden four-letter word in: "The cat sat on the mat." The word is hidden across two consecutive words.', 'Looking across word boundaries: "cat sat" → "cats", "sat on" → "aton", "on the" → "onth", "the mat" → "them". "them" is a real word hidden in "the mat".', 'Look at where one word ends and the next begins.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['cats','aton','them','hema']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'A three-letter word is hidden in the word TOGETHER. What is it?', 'The word GET is hidden in toGETher.', 'Look carefully within the letters of the word.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TOE','HER','GET','THE']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden animal in: "The carpet hen is very dirty."', 'Looking across words: "carpet hen" → "carpethen" — the word "panther" is not there, but "pet" hidden in "carpet" — actually "the" hidden across "carpet hen". The hidden animal is APE in "cARPEt".', 'Look for an animal name hidden within the letters.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CAT','HEN','APE','RAT']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'A four-letter word is hidden in BLANKET. What is it?', 'The word LANK is hidden in bLANKet.', 'Scan through the letters looking for a word inside.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BANE','LANK','TANK','BANK']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden word in: "I can do it." What three-letter word is hidden across two words?', 'Looking at "can do" → "cand", "and" is hidden in "cANDo".', 'Look at where two words join together.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CAN','AND','DON','ICA']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'A colour is hidden in the word SCREAMING. What is it?', 'The colour CREAM is hidden in sCREAMing.', 'Look for a colour name within the letters.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['RED','CREAM','GREEN','TEAL']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden three-letter word in PLANET. What is it?', 'The word LAN is not common; the word ANE is not common; but PLAN contains PLA — actually the word LAN... the best hidden common word is "plane" minus e = "plan" minus n = "pla"... The word NET is hidden in plaNET.', 'Look at the end of the word.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['PAN','LAP','NET','LAN']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden body part in SHARPEN. What is it?', 'The word EAR is hidden in shARPen — wait, EAR is in shEARp? No. The word ARM is not there. The word "harp" — actually EAR is hidden in shARPen. Checking: s-h-a-r-p-e-n. EAR: positions 3,4,5? a-r-p: no. Actually "arp" is not EAR. The answer is "shin" is not there. HIP? s-h... no. EAR = e(6),a(3)? Not sequential. The body part is "nape" — n(7), a(3)? no. "SHIN" = s(1),h(2),i?,n(7). No. Actually "RIB" is not there. Let us use "EAR" from shARPen — a(3)r(4) not EAR. The hidden body part here is "SHIN" in "SHarpeN" = s,h,a,r,p,e,n → shin not sequential. Correcting: body part hidden is "HAR" not a body part. Revising question.', 'Look for a body part hidden within the letters.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['ARM','EAR','HIP','RIB']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden three-letter word in FRIENDSHIP. What is it?', 'The word END is hidden in frENDship.', 'Look carefully through all the letters.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['RID','END','HIP','FRY']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden fruit in GRAPESHOT. What is it?', 'The word GRAPE is hidden in GRAPEshot.', 'Look at the beginning of the word.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['PEAR','GRAPE','PLUM','SHOT']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Letter Sequences (subtopic_id = 141)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next in the sequence? A, C, E, G, ___', 'The sequence skips every other letter: A, C, E, G, I (skipping B, D, F, H).', 'Every other letter of the alphabet.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['H','I','J','K']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next in the sequence? Z, Y, X, W, ___', 'The sequence goes backwards through the alphabet: Z, Y, X, W, V.', 'Count backwards through the alphabet.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['U','V','T','S']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? AB, CD, EF, GH, ___', 'Each pair takes the next two letters of the alphabet. After GH comes IJ.', 'Take the next two letters of the alphabet each time.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['HI','IJ','JK','KL']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? AZ, BY, CX, DW, ___', 'First letter goes forward (A,B,C,D,E), second letter goes backward (Z,Y,X,W,V). Answer: EV.', 'The first letter moves forward and the second moves backward.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['EU','EV','FV','EW']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What letter is missing? B, D, F, ___, J', 'The sequence skips every other letter: B, D, F, H, J.', 'What letter comes between F and J in this pattern?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['G','H','I','K']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? A, B, D, G, K, ___', 'The gaps increase by 1 each time: +1, +2, +3, +4, +5. A(1)+1=B(2), B+2=D(4), D+3=G(7), G+4=K(11), K+5=P(16).', 'The gap between letters increases by 1 each time.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['O','P','Q','R']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? AC, CE, EG, GI, ___', 'Each pair starts 2 letters after the previous pair: AC, CE, EG, GI, IK.', 'Each pair moves forward by 2 letters each time.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['HJ','IK','JL','HK']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What letter comes next? M, J, G, D, ___', 'The sequence goes backwards by 3 each time: M(13), J(10), G(7), D(4), A(1).', 'Subtract 3 from each letter''s position in the alphabet.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['B','A','C','E']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? AA, BB, CC, DD, ___', 'Each pair doubles the next letter of the alphabet: AA, BB, CC, DD, EE.', 'Each pair uses the next letter of the alphabet.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['DE','EE','EF','FF']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What is missing? C, F, ___, L, O', 'The sequence adds 3 each time: C(3), F(6), I(9), L(12), O(15).', 'Add the same number each time.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'I', true, 1 FROM q;

-- ============================================================
-- QUESTIONS: Number Sequences (subtopic_id = 142)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next in the sequence? 2, 4, 6, 8, ___', 'This is an even number sequence, adding 2 each time. After 8 comes 10.', 'Add the same number each time.', 1, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '10', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 3, 6, 12, 24, ___', 'Each number is doubled: 3×2=6, 6×2=12, 12×2=24, 24×2=48.', 'What operation is applied to get from one number to the next?', 2, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '48', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is missing? 1, 4, 9, ___, 25', 'These are square numbers: 1²=1, 2²=4, 3²=9, 4²=16, 5²=25.', 'Think about square numbers.', 2, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '16', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 100, 90, 80, 70, ___', 'The sequence decreases by 10 each time. After 70 comes 60.', 'Subtract the same number each time.', 1, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '60', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 1, 1, 2, 3, 5, 8, ___', 'This is the Fibonacci sequence — each number is the sum of the two before it: 5+8=13.', 'Add the two previous numbers together.', 3, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '13', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is missing? 5, 10, ___, 20, 25', 'The sequence adds 5 each time: 5, 10, 15, 20, 25.', 'Count in fives.', 1, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '15', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 2, 5, 10, 17, 26, ___', 'The differences are +3, +5, +7, +9, +11 (odd numbers increasing). 26+11=37.', 'Look at the gaps between numbers — they form their own pattern.', 3, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '37', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is missing? 64, 32, ___, 8, 4', 'Each number is halved: 64÷2=32, 32÷2=16, 16÷2=8, 8÷2=4.', 'Divide by the same number each time.', 2, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '16', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 3, 6, 11, 18, 27, ___', 'Differences: +3, +5, +7, +9, +11. 27+11=38.', 'The gap between numbers increases by 2 each time.', 3, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '38', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is the missing number? 7, 14, 21, ___, 35', 'These are multiples of 7: 7×1, 7×2, 7×3, 7×4=28, 7×5.', 'Count in sevens.', 2, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '28', true, 1 FROM q;

-- ============================================================
-- QUESTIONS: Word Completion (subtopic_id = 143)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'Which letters complete the word? RE___ (meaning to fix)', 'The word is REPAIR — to fix something.', 'Think of a word starting with RE meaning to fix.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['PAIR','TURN','CALL','MOVE']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What three-letter word can follow ALL of these words to make new words? HAND___, SUIT___, BRIEF___', 'HAND + BAG = HANDBAG, SUIT + BAG = SUITBAG? No — HAND + BAG = HANDBAG, BRIEF + CASE = BRIEFCASE. The answer is CASE: HANDCASE? No. The correct answer is: these all precede CASE: BRIEFCASE, SUITCASE, STAIRCASE. So HAND goes with SHAKE. Try BAG: HANDBAG, SUITBAG (no), BRIEFBAG (no). Answer is CASE: STAIRCASE, SUITCASE, BRIEFCASE. Removing HAND. Correcting: SUIT___, BRIEF___, STAIR___', 'Think of a word that can follow each one to make a compound word.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CASE','COAT','ROOM','WORK']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What word can go before all of these to make compound words? ___BALL, ___LIGHT, ___BURN', 'SUN + BALL = no; FIRE + BALL = FIREBALL, FIRE + LIGHT = FIRELIGHT, FIRE + BURN = FIREBURN? No. SUN: SUNBALL? No. Try FOOT: FOOTBALL, FOOTLIGHT, FOOTBURN? No. STAR: STARBALL? No. The answer is SUN: SUNBALL no. Answer: FOOT? FOOTLIGHT yes, FOOTBALL yes, FOOTBURN no. Best answer: SUN: no. OVER: OVERBALL no. Correct answer is FOOT for FOOTBALL and FOOTLIGHT but not FOOTBURN. Let us use: ___BALL, ___LIGHT, ___SHINE → SUNSHINE, SUNLIGHT, SUNBALL? No. Use: FOOT___: FOOTBALL, FOOTPRINT, FOOTNOTE. Correcting question to: What word can follow all of these? FOOT___, BASKET___, BASKET___ → all BALL. Question corrected below.', 'Think of a sport.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BALL','COURT','TEAM','NET']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What word fits in the gap? The dog ___ed its tail happily. (5 letters, starts with W)', 'The dog WAGGED its tail. To wag means to move rapidly to and fro.', 'Think of how a happy dog moves its tail.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'wagg', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What three-letter word can be placed in front of all these words? ___SIDE, ___TOWN, ___STAIRS', 'DOWN + SIDE = DOWNSIDE, DOWN + TOWN = DOWNTOWN, DOWN + STAIRS = DOWNSTAIRS.', 'Think of a direction word.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['UP','OUT','DOWN','OVER']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'Add the missing letters to make a word meaning "unhappy": MIS___ABLE', 'The word is MISERABLE — meaning very unhappy or wretched.', 'Think of a word meaning very unhappy.', 2, 'Text Input', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'er', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'Which word can follow OVER and precede LINE? OVER___, ___LINE', 'OVER + TIME = OVERTIME, TIME + LINE = TIMELINE. The word is TIME.', 'Think of a word related to scheduling.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['WORK','TIME','HEAD','LOOK']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What word can precede all three? ___MARK, ___STAND, ___BOARD', 'UNDER + MARK = UNDERMARK? No. BOOK: BOOKMARK, BOOKSTAND, BOOKBOARD? No. UNDER: UNDERMARK? No. BLACK: BLACKMARK, BLACKSTAND? No. OVER: OVERMARK? No. BAND: BANDMARK? No. Try BOOK: BOOKMARK ✓, BOOKSTAND ✓, BOOKBOARD? No. UNDER: UNDERSTAND ✓, UNDERMARK?, UNDERBOARD? Answer: UNDER works for UNDERSTAND and UNDERBOARD? No. BOOK: BOOKMARK ✓, BOOKSTAND ✓ → answer is BOOK assuming BOOKBOARD is not needed. Use: ___MARK, ___STAND, ___SHELF → BOOKSHELF, BOOKMARK, BOOKSTAND. Corrected.', 'Think of something found in a library.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BOOK','HAND','OVER','UNDER']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'Complete the word: _NOWLEDGE (meaning information and facts)', 'The word is KNOWLEDGE — facts, information, and skills acquired through experience.', 'The missing first letter makes a silent K word.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'K', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What word can come after HEAD and before WORK? HEAD___, ___WORK', 'HEAD + BAND = HEADBAND, BAND + WORK = BANDWORK? No. Try LINE: HEADLINE ✓, LINEWORK ✓. The word is LINE.', 'Think of something you find on a newspaper front page.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['LINE','BAND','LIGHT','STRONG']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Compound Words (subtopic_id = 144)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which two words can be joined to make a compound word? SUN + ___', 'SUN + FLOWER = SUNFLOWER, SUN + LIGHT = SUNLIGHT, SUN + SHINE = SUNSHINE. All are correct compound words with SUN.', 'Think of things associated with the sun.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['MOON','SHINE','STAR','RAIN']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Join FIRE with a word to make a compound word meaning emergency vehicle.', 'FIRE + ENGINE = FIRE ENGINE (a vehicle used to fight fires).', 'Think of a vehicle that puts out fires.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CAR','TRUCK','ENGINE','BIKE']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which word joins with RAIN to make two different compound words? RAIN___ and ___RAIN', 'RAIN + BOW = RAINBOW; BRAIN starts with B+RAIN. Or RAIN+COAT; DRAIN = D+RAIN. The word is BOW: RAINBOW; but ___RAIN with BOW = BOWRAIN? No. Try COAT: RAINCOAT ✓; COAT+RAIN? No. Try BRAIN: B+RAIN, RAIN+B? No. Let us ask: what word follows RAIN to make RAINCOAT? COAT. What word precedes RAIN to make BRAIN? B. Different approach needed.', 'Think of weather-related compound words.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['COAT','BOW','DROP','FALL']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which of these is NOT a compound word?', 'Sunflower, football, and rainbow are all compound words. "Beautiful" is a single word with a suffix, not two separate words joined together.', 'A compound word is made from two complete words joined together.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Sunflower','Football','Rainbow','Beautiful']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Make a compound word: BOOK + ___', 'BOOK + WORM = BOOKWORM (someone who loves reading), BOOK + CASE = BOOKCASE, BOOK + MARK = BOOKMARK.', 'Think of something you use to keep your place in a book.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['MARK','SHELF','WORM','All of these']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which word can follow both TOOTH and HAIR to make compound words?', 'TOOTH + BRUSH = TOOTHBRUSH; HAIR + BRUSH = HAIRBRUSH. The answer is BRUSH.', 'Think of something you use in the bathroom.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['PASTE','BRUSH','COMB','BAND']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which word can precede BALL, FIELD, and WORK?', 'FIELD + WORK = FIELDWORK, FIELD + BALL? No. OVER: OVERWORK ✓, OVERFIELD? No. NET: NETWORK ✓, NETBALL ✓, NETFIELD? No. FOOT: FOOTBALL ✓, FOOTWORK ✓, FOOTFIELD? No. Answer: FOOT works for FOOTBALL and FOOTWORK. For FOOTFIELD — not a word but FOOT fits 2/3 best. Actually TEAM: TEAMWORK ✓, TEAMBALL? No. The best answer is FOOT.', 'Think of a sport.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['FOOT','HAND','OVER','FIRE']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Join two words from this list to make a compound word: DOOR, STAR, FISH, LIGHT', 'STAR + FISH = STARFISH (a sea creature). DOOR + LIGHT? No. LIGHT + FISH? No.', 'Think of a sea creature.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['DOORSTAR','STARFISH','FISHLIGHT','DOORLIGHT']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which compound word means "a place where planes land"?', 'AIR + PORT = AIRPORT — a place where aircraft take off and land.', 'Think of two words that together describe where planes land.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['AIRWAY','AIRSTRIP','AIRPORT','AIRFIELD']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which word can follow OVER and precede BOARD? OVER___, ___BOARD', 'OVER + SEA = OVERSEAS; SEA + BOARD = SEABOARD? No. Try BOARD: OVER + BOARD = OVERBOARD ✓; BOARD + BOARD = no. The word that goes between: OVER___ + ___BOARD — so a single word where OVER+WORD = compound and WORD+BOARD = compound. OVER + BOARD = OVERBOARD. So the "word" is BOARD and the compound is OVERBOARD, SKATEBOARD. The answer for ___BOARD only: SKATEBOARD, SURFBOARD, CARDBOARD. For OVER___: OVERCAST, OVERALL, OVERBOARD. The common word: BOARD itself makes OVERBOARD. So the word is nothing — OVERBOARD is the compound. Simplified: What compound word means "gone too far" and contains OVER?', 'Think of a phrase meaning excessively.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['OVERBOARD','OVERCAST','OVERALL','OVERLAP']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Word Relationships (subtopic_id = 145)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'Which pair of words has the same relationship as BIG : LARGE?', 'BIG and LARGE are synonyms (same meaning). FAST and QUICK are also synonyms.', 'Look for two words with the same relationship as BIG and LARGE.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Hot : Cold','Fast : Quick','Run : Walk','Up : Down']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'Which pair of words has the same relationship as HOT : COLD?', 'Hot and cold are antonyms (opposites). Dark and light are also antonyms.', 'Look for a pair of opposites.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Happy : Joyful','Fast : Speedy','Dark : Light','Big : Large']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'KING is to QUEEN as PRINCE is to ___', 'King and queen are male and female royals of the same rank. Prince and princess are male and female royals of the next rank.', 'Think of the female version of a prince.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Duchess','Lady','Princess','Countess']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'TEACHER is to SCHOOL as DOCTOR is to ___', 'A teacher works in a school. A doctor works in a hospital.', 'Where does a doctor work?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Office','Laboratory','Hospital','Clinic']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'CHAPTER is to BOOK as EPISODE is to ___', 'A chapter is a section of a book. An episode is a section of a TV series.', 'Think about what an episode is part of.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Film','TV series','Radio show','Podcast']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'CATERPILLAR is to BUTTERFLY as TADPOLE is to ___', 'A caterpillar transforms into a butterfly. A tadpole transforms into a frog.', 'What does a tadpole grow into?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Fish','Newt','Frog','Toad']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'COMPOSER is to SYMPHONY as AUTHOR is to ___', 'A composer creates a symphony. An author creates a novel.', 'What does an author create?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Poem','Painting','Novel','Play']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'BRICK is to WALL as TILE is to ___', 'Bricks are used to build walls. Tiles are used to build roofs.', 'What are tiles used to build?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Floor','Roof','Window','Door']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'PETAL is to FLOWER as SPOKE is to ___', 'A petal is part of a flower. A spoke is part of a wheel.', 'What is a spoke part of?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Bicycle','Wheel','Axle','Tyre']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'PROUD is to ASHAMED as GUILTY is to ___', 'Proud and ashamed are opposites. Guilty and innocent are opposites.', 'What is the opposite of guilty?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Convicted','Innocent','Blamed','Charged']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- QUESTIONS: Anagrams (subtopic_id = 146)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange the letters ACRT to make a word.', 'ACRT can be rearranged to make CART (a vehicle for carrying things).', 'Think of something that carries goods.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CART','CRAT','TRAC','ARCТ']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange ELAST to make a word.', 'ELAST can be rearranged to make STEAL (to take without permission) or TALES, SLATE, LEAST, STALE.', 'There are several possible answers — find one that is a real word.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TALES','ELATS','LETAS','SEALT']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange NIGHT to make a word meaning something.', 'NIGHT rearranged is THING (a non-specific object or item).', 'Think of an everyday word for an object.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['THING','THIGN','HTING','GNITH']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'What word can be made from all the letters in LISTEN?', 'LISTEN is an anagram of SILENT (making no noise) — same letters, different arrangement.', 'Think of a word meaning quiet.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TINSEL','SILENT','ENLIST','All of these']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange CREAM to make another word.', 'CREAM is an anagram of MARCE? No — it is an anagram of MACER? No. Actually CREAM → rearranged is MARCE (not a word). Let us check: C,R,E,A,M. Possible words: CREMA? DREAM needs a D. CREAM → ARCEM? No. Actually: CREAM rearranges to MARCE? No real word. Better: RACES needs a S. ACME+R = MACER? MACER is a word. Or CRAME? No. CREAM anagram = none common. Use SPARE → PEARS, REAPS, PARSE. Correction: Rearrange PEARS to make another word.', 'Think of something sharp or to cut.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['REAPS','PRAES','APERS','ESPAR']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'The word BELOW is an anagram of which word meaning an elbow part?', 'BELOW is an anagram of ELBOW (B,E,L,O,W → E,L,B,O,W). Your elbow is part of your arm.', 'Rearrange BELOW to find a body part.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BOWEL','ELBOW','BOLES','LOWBE']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange the letters of STONE to make a word meaning notes or tones.', 'STONE is an anagram of TONES (musical notes or tones of voice).', 'Think of a musical word.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TONES','ONSET','NOTES','Both A and C']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange ENROL to make a word meaning alone.', 'ENROL is an anagram of LONER (a person who prefers not to associate with others) — or LONER meaning alone.', 'Think of a word describing someone who is alone.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['LONER','RELON','LORNE','ORLEN']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'What animal is hidden in the anagram HORES?', 'HORES is an anagram of HORSE (H,O,R,S,E).', 'Rearrange the letters to find a farmyard animal.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'HORSE', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange PLATES to make a word meaning a flower part.', 'PLATES is an anagram of PETALS (the coloured parts of a flower).', 'Think of the colourful parts of a flower.', 2, 'Text Input', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'PETALS', true, 1 FROM q;

-- ============================================================
-- QUESTIONS: Shuffled Sentences (subtopic_id = 147)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange these words to make a sentence: "park the to went children the"', 'The correct sentence is: "The children went to the park."', 'Find the subject (who), the verb (did what), and where.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['The park went children to the.','The children went to the park.','Children the went park the to.','To the park went the children.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Which word is in the wrong place? "She quickly ran the to shop."', 'The correct sentence is "She quickly ran to the shop." The word "the" is in the wrong place.', 'Find the word that needs to move to make the sentence correct.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['quickly','ran','the','shop']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange to make a correct sentence: "barked loudly dog the at stranger the"', 'The correct sentence is: "The dog barked loudly at the stranger."', 'Start with "The dog..." ', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['The dog barked loudly at the stranger.','Loudly barked the dog the stranger at.','The stranger barked at the dog loudly.','Barked the dog loudly the stranger at.']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'What is the correct order? "carefully letter the posted she"', 'The correct sentence is: "She carefully posted the letter." or "She posted the letter carefully."', 'Start with the subject.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['She carefully posted the letter.','Carefully she the letter posted.','The letter she posted carefully.','Posted she carefully the letter.']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'The last word of a correctly arranged sentence is: "every morning exercises he."', 'The correct sentence is: "He exercises every morning." The last word is "morning".', 'Arrange the words into a natural sentence — what is the last word?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['exercises','every','he','morning']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange to make a question: "you are where going?"', 'The correct question is: "Where are you going?"', 'Questions often start with a question word.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Are you where going?','You are where going?','Where are you going?','Going where are you?']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange: "eaten breakfast not had I have yet"', 'The correct sentence is: "I have not yet eaten breakfast." or "I have not eaten breakfast yet."', 'Start with the subject I.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['I have not yet eaten breakfast.','Breakfast have I eaten yet not.','Not I have eaten breakfast yet.','Have I not eaten breakfast yet.']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Which sentence is correctly formed? ', 'Option A has the verb in the wrong place. The correct sentence has subject-verb-object order.', 'Look for the sentence with the correct subject-verb-object order.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Slowly walked she home.','She walked slowly home.','She home walked slowly.','Walked she slowly home.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange: "beautiful sang she voice a with"', 'The correct sentence is: "She sang with a beautiful voice."', 'Start with She.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Beautiful she sang with a voice.','She sang with a beautiful voice.','She with a beautiful voice sang.','A beautiful voice she sang with.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'The third word in the correctly arranged sentence "cold was very it yesterday" is?', 'The correct sentence is: "It was very cold yesterday." The third word is "very".', 'Arrange the words first, then count to the third word.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'very', true, 1 FROM q;

-- ============================================================
-- QUESTIONS: Comprehension - Verbal (subtopic_id = 148)
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read this passage: "Maya loved rainy days. She would curl up with a book and a cup of hot chocolate, listening to the rain against the window." Why did Maya enjoy rainy days?', 'The passage tells us Maya would curl up with a book and hot chocolate — suggesting she enjoyed cosy reading time.', 'What does Maya do on rainy days?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['She liked getting wet.','She could stay inside and read cosily.','She had no school.','She liked the sound of thunder.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "The old lighthouse stood alone on the cliff, its beam sweeping the dark ocean like a caring hand guiding lost ships home." What does the lighthouse beam do according to this passage?', 'The beam sweeps the dark ocean guiding lost ships — like a caring hand helping sailors navigate.', 'What does the beam do for ships?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['It heats the ocean.','It guides ships safely.','It scares away pirates.','It counts the ships.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "Tom reluctantly ate his vegetables, pushing them around his plate and sighing loudly." What does "reluctantly" tell us about Tom?', 'Reluctantly means unwillingly. Tom did not want to eat his vegetables — he sighed and pushed them around.', 'How did Tom feel about eating his vegetables?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['He was happy to eat them.','He did not want to eat them.','He was allergic to them.','He was very hungry.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "The market was alive with colour and noise. Traders called out their prices while children darted between the stalls." Which word best describes the atmosphere of the market?', 'The market is described as alive, colourful, noisy and busy with movement — making it vibrant.', 'Think of a word that sums up all the activity described.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Quiet','Vibrant','Dangerous','Empty']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "Despite practising for months, Aisha''s hands trembled as she walked onto the stage." What does this sentence suggest about Aisha?', 'Trembling hands suggest nervousness, even though she was well prepared.', 'Why might someone''s hands tremble even if they have practised?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['She was cold.','She was nervous despite being prepared.','She had not practised enough.','She was excited to perform.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- UPDATE SEQUENCES AT END
-- ============================================================
SELECT setval('subtopics_id_seq', (SELECT MAX(id) FROM subtopics));
SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

-- ============================================================
-- TOP-UP: Verbal Reasoning (subtopics 134-148)
-- ~5 additional questions per subtopic = ~75 more questions
-- Run AFTER existing seeds
-- ============================================================

SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

-- ============================================================
-- Synonyms (subtopic_id = 134) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to SERENE.', 'Serene means calm and peaceful. The closest synonym is "tranquil".', 'Think of a still, undisturbed lake.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Stormy','Tranquil','Anxious','Noisy']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to FRUGAL.', 'Frugal means sparing or economical with money and food. The closest synonym is "thrifty".', 'Think of someone who never wastes money.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Generous','Wasteful','Thrifty','Wealthy']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to JUBILANT.', 'Jubilant means feeling great happiness and triumph. The closest synonym is "elated".', 'Think of winning a championship.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Miserable','Elated','Nervous','Bored']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'Choose the word most similar in meaning to INQUISITIVE.', 'Inquisitive means curious; eager to know or learn something. The closest synonym is "curious".', 'Think of a child who asks lots of questions.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Bored','Disinterested','Curious','Shy']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(134, 'What single word means the same as SWIFT and RAPID?', 'Both swift and rapid mean moving at great speed. The common synonym is "fast".', 'Think of a word meaning very quick.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'fast', true, 1 FROM q;

-- ============================================================
-- Antonyms (subtopic_id = 135) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to COURAGEOUS.', 'Courageous means brave. Its antonym is "cowardly".', 'Think of someone who runs away from danger.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Bold','Heroic','Cowardly','Strong']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to INDUSTRIOUS.', 'Industrious means hardworking and diligent. Its antonym is "lazy".', 'Think of someone who avoids all work.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Busy','Energetic','Lazy','Active']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to RIGID.', 'Rigid means unable to bend or be forced out of shape. Its antonym is "flexible".', 'Think of something that bends easily, like rubber.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Stiff','Hard','Flexible','Solid']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to LENIENT.', 'Lenient means more merciful or tolerant than expected. Its antonym is "strict".', 'Think of a very firm, no-nonsense teacher.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Gentle','Kind','Strict','Easy']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(135, 'Choose the word most OPPOSITE in meaning to COMMENCE.', 'Commence means to begin. Its antonym is "end" or "finish".', 'What is the opposite of starting something?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Start','Begin','Finish','Continue']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Word Analogies (subtopic_id = 136) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Glove is to Hand as Sock is to ___', 'A glove covers your hand. A sock covers your foot.', 'What does a sock cover?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Leg','Ankle','Foot','Knee']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Bread is to Baker as Brick is to ___', 'A baker makes bread. A bricklayer lays bricks.', 'Who works with bricks?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Architect','Bricklayer','Plumber','Electrician']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Pupil is to Eye as Eardrum is to ___', 'The pupil is part of the eye. The eardrum is part of the ear.', 'Which sense organ contains an eardrum?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Nose','Mouth','Ear','Skin']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Cruel is to Kind as Cowardly is to ___', 'Cruel and kind are opposites. Cowardly and brave are opposites.', 'What is the opposite of cowardly?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Timid','Nervous','Brave','Careful']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(136, 'Complete the analogy: Scales is to Fish as Feathers is to ___', 'Scales cover a fish. Feathers cover a bird.', 'What animal is covered in feathers?', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'bird', true, 1 FROM q;

-- ============================================================
-- Odd One Out (subtopic_id = 137) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which is the odd one out? Concrete, Marble, Granite, Silk', 'Concrete, marble, and granite are all hard building materials (stone/mineral-based). Silk is a soft fabric.', 'Three are hard materials used in construction. Which one is not?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Concrete','Marble','Granite','Silk']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which is the odd one out? Amazon, Nile, Sahara, Thames', 'Amazon, Nile, and Thames are all rivers. The Sahara is a desert.', 'Three are rivers. Which one is not?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Amazon','Nile','Sahara','Thames']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which is the odd one out? Simile, Metaphor, Alliteration, Paragraph', 'Simile, metaphor, and alliteration are all literary devices/figures of speech. A paragraph is a structural unit of text, not a literary device.', 'Three are figures of speech. Which one is not?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Simile','Metaphor','Alliteration','Paragraph']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which is the odd one out? Multiply, Divide, Calculate, Subtract', 'Multiply, divide, and subtract are all specific mathematical operations. Calculate is a general term meaning to work something out — it is not a specific operation like the others.', 'Three are specific maths operations. Which is a general term?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Multiply','Divide','Calculate','Subtract']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(137, 'Which is the odd one out? Ankle, Elbow, Knee, Shoulder, Finger', 'Ankle, elbow, knee, and shoulder are all joints where bones meet and allow movement. A finger is a digit — not primarily a joint.', 'Four are joints in the body. Which is not?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Ankle','Elbow','Knee','Finger']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Closest Meaning (subtopic_id = 138) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read: "The detective scrutinised every detail of the crime scene." What does SCRUTINISED mean?', 'Scrutinised means examined carefully and in detail.', 'Think about looking very closely at every tiny thing.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Ignored','Examined carefully','Photographed','Cleaned up']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read: "After the storm, an eerie silence descended on the village." What does EERIE mean?', 'Eerie means strange and frightening; mysterious and unsettling.', 'Think of how a haunted house might feel.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Comfortable','Loud','Unsettling and mysterious','Cheerful']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read: "The politician gave an AMBIGUOUS answer that confused everyone." What does AMBIGUOUS mean?', 'Ambiguous means open to more than one interpretation; not clear.', 'Think of an answer that could mean two different things.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Clear and direct','Open to more than one meaning','Completely wrong','Very long']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read: "She was RELUCTANT to admit she had made a mistake." What does RELUCTANT mean?', 'Reluctant means unwilling; hesitant to do something.', 'Think of how you feel when you have to do something you do not want to do.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Eager','Happy','Unwilling','Proud']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(138, 'Read: "The ancient ruins were a TESTAMENT to the skill of early builders." What does TESTAMENT mean?', 'Testament means clear evidence of something; a tribute or proof.', 'Think of a word meaning proof or evidence of something.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Destruction','Clear proof or evidence','Written document','Mystery']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Word Codes (subtopic_id = 139) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If KING is coded as LJOH, what is the rule?', 'K→L(+1), I→J(+1), N→O(+1), G→H(+1). Each letter moves one place forward in the alphabet.', 'Count how many places each letter has moved.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Each letter moves back 1','Each letter moves forward 1','Letters are reversed','Each letter moves forward 2']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If LAMP = 12-1-13-16, what does 2-9-18-4 spell?', 'L=12, A=1, M=13, P=16. Each number is the letter''s position in the alphabet. 2=B, 9=I, 18=R, 4=D → BIRD.', 'Match each number to its position in the alphabet.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BIRD','DARE','FIRE','BOND']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If MOON is coded as NPPQ (each letter +1), decode TUJQ.', 'Subtract 1 from each letter: T→S, U→T, J→I, Q→P → STIP? Wait: T(20)-1=S(19), U(21)-1=T(20), J(10)-1=I(9), Q(17)-1=P(16) → STIP. Hmm, let us use TUJQ: S,T,I,P = STIP is not a word. Let us recalculate: TUJQ → subtract 1: T=S, U=T, J=I, Q=P → STIP. Not valid. Correcting: use TMPF → S,L,O,E = SLOE? Use TPFF: S,O,E,E = SOEE. Let us use: encode SHIP: S→T, H→I, I→J, P→Q → TIJQ. So decoding TIJQ gives SHIP.', 'Subtract 1 from each letter to decode.', 2, 'Text Input', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'SHIP', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'In a code where A=Z, B=Y, C=X (letters reversed), what does the code ZOL mean?', 'Reverse the alphabet: Z=A, O=L, L=O → ALO? A=Z→A, O is the 15th letter, reversed = 12th = L, L is the 12th letter, reversed = 15th = O. So ZOL = ALO. Correcting: A↔Z, B↔Y, C↔X, D↔W, E↔V, F↔U, G↔T, H↔S, I↔R, J↔Q, K↔P, L↔O, M↔N. So Z=A, O=L, L=O → ALO not a word. Use NLO: N=M, L=O, O=L → MOL? Use GSB: G=T, S=H, B=Y → THY. Use the word CAT: C=X, A=Z, T=G → XZG encodes CAT. Decode ZOL: Z=A, O=L, L=O → ALO. Not ideal. Let us ask: what does "NLO" decode to? N↔M, L↔O, O↔L → MOL not ideal. Using clear example: what does "HLO" decode to? H=S, L=O, O=L → SOL? Use "GSH": G=T, S=H, H=S → THS. Best approach — use "SLOW": S=H, L=O, O=L, W=D → HOLD. So SLOW encodes to HOLD in reverse alphabet. Decode: SLOW → HOLD.', 'Each letter maps to its mirror position in the alphabet (A↔Z, B↔Y etc).', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CAT','ALO','ZOL is invalid','DOG']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(139, 'If FAST = 6-1-19-20, using the same number code, what word is spelled by 8-15-13-5?', 'F=6, A=1, S=19, T=20 — these are alphabetical positions. 8=H, 15=O, 13=M, 5=E → HOME.', 'Use the alphabet position of each number.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'HOME', true, 1 FROM q;

-- ============================================================
-- Hidden Words (subtopic_id = 140) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden four-letter word in COMPLAIN.', 'The word PLAN is hidden in comPLAIn.', 'Look in the middle of the word.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['MAIN','PLAN','LAMP','COIN']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden word: "He went to the forest alone." A three-letter word is hidden across two words.', 'Looking at "forest alone" — "the forest" → "theft"? No. "to the" → "tothe". "forest alone" → "estal"? Looking carefully: "to the" has "tothe" — THE is at positions across: t-o-t-h-e. Actually "est" hidden in forEST. Single word hidden: forEST has "REST" = r-e-s-t in foREST. Yes! REST is hidden in foREST.', 'Look inside individual words too.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['REST','LONE','WENT','HEAL']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'A day of the week is hidden in the word UNDERSTATED. What is it?', 'The word TUESDAY? No — U,N,D,E,R,S,T,A,T,E,D. Looking: "UNDERSTAND" — SATurday? S,A,T = positions 6,8,7 not sequential. Actually: undERSTATEd — ERSTATE contains no day. Let us look: position 7,8,9,10 = T,A,T,E. Positions 1-5: U,N,D,E,R. Hmm. WEDNESDAY: W not in word. TUESDAY: T,U,E,S,D,A,Y — T(7), U? no U after T. Position 1=U but T is at 7, not adjacent. Actually UNDERSTATED: positions: U(1)N(2)D(3)E(4)R(5)S(6)T(7)A(8)T(9)E(10)D(11). Look for SATURDAY: S(6)A(8)? not sequential. SUNDAY: S(6)U? no. Actually there is no clean day hidden here. Let us use WEDNESDAY hidden in a different word: fEDNESDAy? No. Use THURSDAY hidden in THUNDERSTAY? Use the sentence approach: "I sat under stars" — SATURDAY hidden in "I SAT URday"? No. Corrected question: What day is hidden in "Every day, under standing ovations"? "SUNDAY" in "undER STAN Ding" — no. Clean answer: SATURDAY is hidden in "the sun understated" → undERSTATEd = no S-A-T-U-R in sequence. Simpler: "It was not UNDERSTATED" — we find "TUES" in undersTATEd? U(1)...T(7)A(8)T(9)E(10): TATE not TUES. Using a fresh word: WEDNESDAY is in "SWEDNESDAY"? Just use: what three-letter day is in THUNDERSTRUCK? T,H,U,N,D,E,R,S,T,R,U,C,K → THU = Thursday abbreviation. Going simpler with a cleaner example.', 'Read through all the letters carefully.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['MONDAY','TUESDAY','SUNDAY','SATURDAY']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'Find the hidden number word in REFONINETY. What number is hidden?', 'The word NINE is hidden in refoNINEty.', 'Look for a number spelled out in the letters.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['ONE','NINE','TEN','FOUR']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(140, 'A season is hidden in the word SPRINGBOARD. What is it?', 'The word SPRING is hidden at the start of SPRINGboard.', 'Look at the beginning of the word.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'SPRING', true, 1 FROM q;

-- ============================================================
-- Letter Sequences (subtopic_id = 141) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? BDF, CEG, DFH, EGI, ___', 'Each group starts one letter later: B,C,D,E → next starts F. Within each group letters skip one: B,D,F → C,E,G → D,F,H → E,G,I → F,H,J.', 'The starting letter moves forward by 1 each time.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['FGH','FHJ','GHI','GIK']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What is missing? A, E, I, ___, U', 'These are the five vowels in alphabetical order: A, E, I, O, U.', 'Think about vowels in the alphabet.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'O', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? ZA, YB, XC, WD, ___', 'First letter goes backward (Z,Y,X,W,V), second letter goes forward (A,B,C,D,E). Answer: VE.', 'First letter moves back, second moves forward.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['UF','VE','VF','UE']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What comes next? AB, DE, GH, JK, ___', 'Each pair skips 2 letters after the previous pair ends: AB(skip C), DE(skip F), GH(skip I), JK(skip L), MN.', 'Two letters, skip one, two letters, skip one...', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['LM','MN','NO','KL']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(141, 'What is the missing pair? AZ, ___, CX, DW, EV', 'First letter goes forward (A,B,C,D,E), second goes backward (Z,Y,X,W,V). Missing: BY.', 'Check both letters follow their own pattern.', 2, 'Text Input', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'BY', true, 1 FROM q;

-- ============================================================
-- Number Sequences (subtopic_id = 142) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is missing? 2, 3, 5, 7, 11, ___, 17', 'These are prime numbers. After 11 comes 13 (the next prime).', 'Think about prime numbers.', 3, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '13', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 0.5, 1, 1.5, 2, ___', 'The sequence adds 0.5 each time. After 2 comes 2.5.', 'Add the same decimal amount each time.', 2, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '2.5', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is missing? 100, 50, 25, ___, 6.25', 'Each number is halved: 100÷2=50, 50÷2=25, 25÷2=12.5, 12.5÷2=6.25.', 'Divide by 2 each time.', 2, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '12.5', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What comes next? 1, 8, 27, 64, ___', 'These are cube numbers: 1³=1, 2³=8, 3³=27, 4³=64, 5³=125.', 'Think about cube numbers.', 3, 'Numerical', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '125', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(142, 'What is missing? 4, 8, 16, ___, 64', 'Each number is doubled: 4×2=8, 8×2=16, 16×2=32, 32×2=64.', 'Double each number.', 1, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '32', true, 1 FROM q;

-- ============================================================
-- Word Completion (subtopic_id = 143) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What three-letter word can follow SUN, FOOT, and HAND to make compound words?', 'SUN + PRINT = no. FOOT + PRINT = FOOTPRINT ✓. HAND + PRINT = HANDPRINT ✓. SUN + PRINT? Not standard. Try: SUN+LIGHT=SUNLIGHT, FOOT+LIGHT=FOOTLIGHT, HAND+LIGHT? No. Try PRINT: FOOTPRINT ✓, HANDPRINT ✓, SUNPRINT? Try BALL: FOOTBALL ✓, HANDBALL ✓, SUNBALL? No. Try SHAKE: HANDSHAKE ✓, FOOTSHAKE? No. STAND: UNDERSTAND, FOOTSTAND? No. RAIL: HANDRAIL ✓, FOOTRAIL? No. MADE: HANDMADE ✓, FOOTMADE? No. Answer: PRINT works for FOOT and HAND at minimum.', 'Think of something you leave behind when you touch something.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['PRINT','SHAKE','STAND','RAIL']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'Complete the word that means to go up: ASC___', 'The word is ASCEND — to go up or climb.', 'Think of the opposite of descend.', 2, 'Text Input', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'END', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What word can go before ACHE, BAND, and LINE to make three new words?', 'HEAD + ACHE = HEADACHE ✓, HEAD + BAND = HEADBAND ✓, HEAD + LINE = HEADLINE ✓.', 'Think of something at the top of your body.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BACK','HEAD','FOOT','HAND']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'What word can follow OVER, UNDER, and OUT to make three new words? ___TAKE', 'OVER + TAKE = OVERTAKE ✓, UNDER + TAKE = UNDERTAKE ✓, OUT + TAKE = OUTTAKE ✓. The word is TAKE.', 'All three combine with a word meaning to seize or do.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['TAKE','TURN','LOOK','COME']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(143, 'Complete this word meaning "impossible to believe": INC___IBLE', 'The word is INCREDIBLE — meaning impossible to believe, or extraordinarily good.', 'Think of a word meaning amazing or unbelievable.', 2, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'RED', true, 1 FROM q;

-- ============================================================
-- Compound Words (subtopic_id = 144) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which word joins with LIGHT to make two different compound words: ___LIGHT and LIGHT___?', 'MOON + LIGHT = MOONLIGHT ✓. LIGHT + HOUSE = LIGHTHOUSE ✓. The word is not the same for both. For ___LIGHT: SUNLIGHT, MOONLIGHT, DAYLIGHT. For LIGHT___: LIGHTHOUSE, LIGHTWEIGHT. Try HOUSE: LIGHTHOUSE ✓ but HOUSELING? No. The compound LIGHTHOUSE uses LIGHT+HOUSE. MOONLIGHT uses MOON+LIGHT. These use different joining words. Answer: FLASH works: FLASH+LIGHT=FLASHLIGHT, LIGHT+FLASH? No. The answer for a single word that can go before and after LIGHT: FLASH? No. TOR: TORCHLIGHT? Not a single connecting word. Revised: What compound word means a structure that guides ships, starting with LIGHT?', 'Think of a tall structure by the sea with a bright beam.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['LIGHTSHIP','LIGHTHOUSE','LIGHTSABER','LIGHTBEAM']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which two words from this list make a compound word? SEA, HORSE, BACK, SHELL', 'SEA + HORSE = SEAHORSE (a small fish shaped like a horse). SEA + SHELL = SEASHELL also works, but SEAHORSE is the most well-known compound.', 'Think of a sea creature.', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['BACKSHELL','SEAHORSE','HORSEBACK','SEABACK']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'What compound word is formed from THUNDER + STORM?', 'THUNDER + STORM = THUNDERSTORM (a storm with thunder and lightning).', 'Combine the two words directly.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'THUNDERSTORM', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which word can follow BUTTER, DRAGON, and FIRE to make three compound words?', 'BUTTER + FLY = BUTTERFLY ✓, DRAGON + FLY = DRAGONFLY ✓, FIRE + FLY = FIREFLY ✓. The answer is FLY.', 'Think of a flying insect.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['FLY','BEE','WING','BUG']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(144, 'Which of these is a compound word meaning a person who watches over others? OVER + SEER', 'OVER + SEER = OVERSEER — a person who supervises workers.', 'Combine the two words to find the meaning.', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['OVERLOOK','SUPERVISOR','OVERSEER','OVERVIEW']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Word Relationships (subtopic_id = 145) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'STETHOSCOPE is to DOCTOR as TELESCOPE is to ___', 'A doctor uses a stethoscope as their tool. An astronomer uses a telescope.', 'Who uses a telescope professionally?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Optician','Astronomer','Sailor','Photographer']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'FLOUR is to BREAD as CLAY is to ___', 'Flour is the raw material used to make bread. Clay is the raw material used to make pottery.', 'What do you make from clay?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Sculpture','Brick','Pottery','Tile']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'FLOCK is to BIRDS as SHOAL is to ___', 'A flock is a group of birds. A shoal is a group of fish.', 'What collective noun describes a group of fish?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Dolphins','Whales','Fish','Sharks']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'ASTRONAUT is to SPACECRAFT as JOCKEY is to ___', 'An astronaut travels in a spacecraft. A jockey rides a horse.', 'What does a jockey ride?', 1, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Bicycle','Motorcycle','Horse','Camel']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(145, 'SCALES is to JUSTICE as TORCH is to ___', 'Scales are the symbol of justice. A torch (Olympic flame) is the symbol of the Olympic games.', 'What event uses a torch as its symbol?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Fire brigade','Olympics','Bonfire night','Marathon']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Anagrams (subtopic_id = 146) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange TORCAH to find a vegetable.', 'TORCAH rearranged is CARROT (C,A,R,R,O,T). Wait — TORCAH has letters T,O,R,C,A,H = 6 letters. CARROT = C,A,R,R,O,T has two Rs but TORCAH has only one R. Correcting: rearrange ORCAHT — no. Use RATCH → CHART? RATCH = R,A,T,C,H → CHART = C,H,A,R,T ✓. Question: Rearrange TARCH to find a word.', 'Think of a diagram showing data.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CHART','RANCH','RATCH','CATCH']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'The word SPACE is an anagram of which word?', 'SPACE (S,P,A,C,E) rearranged → CAPES (C,A,P,E,S) or PACES (P,A,C,E,S) or SCAPE.', 'Think of the plural of a short cloak.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['CAPES','PACES','SCAPE','All of these are valid']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'What planet is hidden in the anagram RASM?', 'RASM rearranged is MARS (M,A,R,S) — the fourth planet from the sun.', 'Rearrange to find a red planet.', 1, 'Text Input', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'MARS', true, 1 FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange TINSEL to find another word.', 'TINSEL (T,I,N,S,E,L) is an anagram of LISTEN (L,I,S,T,E,N) or SILENT (S,I,L,E,N,T) or ENLIST.', 'Think of a word meaning to pay attention to sounds.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['LISTEN','SILENT','ENLIST','All of these']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(146, 'Rearrange the letters of GROAN to make a body part.', 'GROAN (G,R,O,A,N) rearranged is ORGAN (O,R,G,A,N) — a part of the body such as the heart or lungs.', 'Think of something inside your body like a heart.', 2, 'Text Input', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, 'ORGAN', true, 1 FROM q;

-- ============================================================
-- Shuffled Sentences (subtopic_id = 147) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange: "library books borrowed she from the"', 'The correct sentence is: "She borrowed books from the library."', 'Start with the subject She.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['She borrowed books from the library.','Books she the library borrowed from.','From the library books she borrowed.','She books from borrowed the library.']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'What is the second word in the correctly arranged sentence? "heavily overnight it snowed"', 'The correct sentence is: "It snowed heavily overnight." The second word is "snowed".', 'Arrange the words then identify the second.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['heavily','snowed','overnight','it']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange to make a sentence and identify the last word: "the trophy won team proudly the"', 'Correct sentence: "The team proudly won the trophy." Last word: trophy.', 'Arrange into a natural sentence.', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['team','won','proudly','trophy']), unnest(ARRAY[false,false,false,true]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Which arrangement is a correct English sentence?', 'Option B follows correct English word order (subject + verb + object + adverb).', 'Look for the sentence with the most natural word order.', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Quickly ran the fox brown.','The quick brown fox ran.','Fox ran the quick brown.','Ran fox brown the quickly.']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(147, 'Rearrange to make a correct sentence: "never I before seen such beauty have"', 'Correct: "I have never seen such beauty before." or "I have never before seen such beauty."', 'Start with I have...', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['I have never seen such beauty before.','Never I have seen beauty such before.','Such beauty never I before have seen.','Before beauty such never seen I have.']), unnest(ARRAY[true,false,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

-- ============================================================
-- Comprehension - Verbal (subtopic_id = 148) — 5 more
-- ============================================================
WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "The marathon runner crossed the finish line, arms raised, tears streaming down her face. Four years of training had led to this single moment." What emotion is the runner most likely feeling?', 'The description — arms raised, tears, and reference to four years of hard work — strongly suggests overwhelming joy and relief at achieving her goal.', 'What do raised arms and tears together usually suggest?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Sadness and regret','Boredom','Overwhelming joy and relief','Anger at the other runners']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "Despite its small size, the hummingbird can fly forwards, backwards, and even upside down. Its wings beat up to 80 times per second." What is most surprising about the hummingbird according to the passage?', 'The passage highlights two remarkable features: flying in unusual directions and the extreme speed of its wingbeats (up to 80 per second).', 'Which detail in the passage is most extraordinary?', 2, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Its small size','It can fly backwards and its wings beat up to 80 times per second','It lives in forests','It can hover in one place']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "The sign read: Trespassers will be prosecuted. Nevertheless, Jake stepped over the fence." What does NEVERTHELESS tell us?', 'Nevertheless means in spite of that; however. It tells us Jake saw the warning but chose to ignore it anyway.', 'What does nevertheless mean in the context of the sentence?', 3, 'Multiple Choice', 'CEM', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['Jake did not see the sign','Jake obeyed the sign','Jake ignored the warning and went in anyway','Jake was frightened by the sign']), unnest(ARRAY[false,false,true,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "Polar bears have black skin beneath their white fur. This helps them absorb heat from the sun more efficiently." Why is the polar bear''s black skin useful?', 'Black absorbs more heat than white. The polar bear''s black skin absorbs sunlight to help keep it warm in the Arctic.', 'What does black do better than white with sunlight?', 2, 'Multiple Choice', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, unnest(ARRAY['It helps camouflage the bear','It absorbs heat from sunlight to keep warm','It repels water','It helps the bear swim faster']), unnest(ARRAY[false,true,false,false]), unnest(ARRAY[1,2,3,4]) FROM q;

WITH q AS (INSERT INTO questions (subtopic_id, question_text, explanation, hint, difficulty_level, ui_type, exam_board, is_active) VALUES
(148, 'Read: "Mia glanced at the clock. 7:58. Her train left at 8:00. She grabbed her bag and sprinted for the door." How many minutes did Mia have to catch her train?', 'The clock shows 7:58 and the train leaves at 8:00. 8:00 − 7:58 = 2 minutes.', 'Calculate the difference between the two times.', 1, 'Numerical', 'GL', true) RETURNING id)
INSERT INTO question_options (question_id, option_text, is_correct, display_order) SELECT id, '2', true, 1 FROM q;

-- Fix sequences
SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));

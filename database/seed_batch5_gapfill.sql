-- ============================================================
-- Batch 5: Gap Fill — all subtopics brought to minimum 10
-- Run AFTER:
-- SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
-- SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));
-- Then Ctrl+A and F5
-- ============================================================

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word CELEBRATION?','Cel-e-bra-tion = 4 syllables.',2,'Numerical','GL','Clap as you say each part.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word HOSPITAL?','Hos-pi-tal = 3 syllables.',1,'Numerical','CEM','Break into spoken chunks.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word INDEPENDENT?','In-de-pen-dent = 4 syllables.',2,'Numerical','GL','Count the vowel sounds you hear.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word GEOGRAPHY?','Ge-og-ra-phy = 4 syllables.',2,'Numerical','CEM','Say it slowly and count the beats.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word PICTURE?','Pic-ture = 2 syllables.',1,'Numerical','GL','Clap as you say each part.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word COMPUTER?','Com-pu-ter = 3 syllables.',1,'Numerical','CEM','Count each distinct vowel sound.','Batch 5');

WITH q130_0 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (130,'Which word has exactly 3 syllables?','Beau-ti-ful = 3 syllables.',2,'Multiple Choice','GL','Count the beats in each word.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q130_0.id,o.t,o.c,o.d FROM q130_0,(VALUES
('cat',false,1),('happy',false,2),('beautiful',true,3),('extraordinary',false,4)
) o(t,c,d);

WITH q130_1 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (130,'Which word has the MOST syllables?','Un-be-liev-a-ble = 5 syllables.',3,'Multiple Choice','CEM','Count carefully for each word.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q130_1.id,o.t,o.c,o.d FROM q130_1,(VALUES
('garden',false,1),('umbrella',false,2),('unbelievable',true,3),('history',false,4)
) o(t,c,d);

WITH q130_2 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (130,'Which word has exactly 1 syllable?','Dog has one vowel sound = 1 syllable.',1,'Multiple Choice','GL','A single syllable has one vowel sound.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q130_2.id,o.t,o.c,o.d FROM q130_2,(VALUES
('happy',false,1),('dog',true,2),('running',false,3),('beautiful',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (130,'How many syllables are in the word VOCABULARY?','Vo-cab-u-lar-y = 5 syllables.',3,'Numerical','GL','Say each part clearly and count.','Batch 5');

WITH q3_3 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'The author writes shocking statistics about plastic in oceans. What is the intent?','Shocking facts are used to persuade readers to act against plastic pollution.',2,'Multiple Choice','GL','Is the author trying to persuade you to act?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_3.id,o.t,o.c,o.d FROM q3_3,(VALUES
('To entertain',false,1),('To persuade readers to reduce plastic use',true,2),('To explain how plastic is made',false,3),('To describe the ocean',false,4)
) o(t,c,d);

WITH q3_4 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'A story describes a character''s fear in vivid detail. What is the author''s likely intent?','Vivid description of emotions creates empathy and draws the reader in.',2,'Multiple Choice','CEM','Why describe feelings in detail?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_4.id,o.t,o.c,o.d FROM q3_4,(VALUES
('To inform about fear',false,1),('To entertain and create empathy',true,2),('To persuade readers to be brave',false,3),('To explain what fear is',false,4)
) o(t,c,d);

WITH q3_5 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'A leaflet about a local event lists times, prices and directions. What is the intent?','Factual information about an event is designed to inform readers.',1,'Multiple Choice','GL','Is this a story, an argument or information?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_5.id,o.t,o.c,o.d FROM q3_5,(VALUES
('To persuade',false,1),('To entertain',false,2),('To inform',true,3),('To express feelings',false,4)
) o(t,c,d);

WITH q3_6 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'An author ends a chapter: ''She reached for the door — but it was already turning.'' What is the intent?','A cliffhanger creates suspense and keeps readers hooked.',2,'Multiple Choice','CEM','What effect does this ending create?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_6.id,o.t,o.c,o.d FROM q3_6,(VALUES
('To inform',false,1),('To create suspense',true,2),('To persuade',false,3),('To describe a door',false,4)
) o(t,c,d);

WITH q3_7 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'A poem uses beautiful language to describe a sunset. What is the intent?','Poetry with beautiful language expresses feelings and creates imagery.',2,'Multiple Choice','GL','Is the poet giving facts or creating a feeling?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_7.id,o.t,o.c,o.d FROM q3_7,(VALUES
('To inform about weather',false,1),('To express feelings and create imagery',true,2),('To persuade readers',false,3),('To describe time of day',false,4)
) o(t,c,d);

WITH q3_8 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'An article says: ''School uniforms should be abolished immediately.'' What is the intent?','Strong opinion language shows the intent is to persuade.',2,'Multiple Choice','CEM','Is this a fact or a strong opinion?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_8.id,o.t,o.c,o.d FROM q3_8,(VALUES
('To inform',false,1),('To persuade readers that uniforms should be abolished',true,2),('To entertain',false,3),('To describe school life',false,4)
) o(t,c,d);

WITH q3_9 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'A biography describes a scientist''s struggles and triumphs. What is the likely intent?','Biographies inform and inspire through real life stories.',2,'Multiple Choice','GL','What is the purpose of a biography?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_9.id,o.t,o.c,o.d FROM q3_9,(VALUES
('To entertain with fiction',false,1),('To inform and inspire',true,2),('To persuade readers to become scientists',false,3),('To describe experiments',false,4)
) o(t,c,d);

WITH q3_10 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'An author repeats ''We must act NOW'' three times in a speech. What is the intent?','Repetition emphasises urgency and makes the message memorable.',3,'Multiple Choice','CEM','Why do authors repeat phrases?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_10.id,o.t,o.c,o.d FROM q3_10,(VALUES
('They forgot they wrote it',false,1),('To emphasise urgency and make it memorable',true,2),('To fill space',false,3),('To show uncertainty',false,4)
) o(t,c,d);

WITH q2_11 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''The first Olympic Games were held in Athens, Greece in 1896.'' Where were they held?','The text states Athens, Greece.',1,'Multiple Choice','GL','The answer is stated directly.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_11.id,o.t,o.c,o.d FROM q2_11,(VALUES
('London',false,1),('Athens, Greece',true,2),('Paris',false,3),('Rome',false,4)
) o(t,c,d);

WITH q2_12 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''A cheetah can reach 70 mph but only for about 30 seconds.'' How long can it maintain top speed?','The text states about 30 seconds.',1,'Multiple Choice','CEM','Find the time period in the text.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_12.id,o.t,o.c,o.d FROM q2_12,(VALUES
('1 minute',false,1),('30 seconds',true,2),('2 minutes',false,3),('10 seconds',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (2,'Read: ''The Nile is 6,650 km long, making it the longest river in the world.'' How long is the Nile?','The text states 6,650 km.',1,'Numerical','GL','Find the exact number in the text.','Batch 5');

WITH q2_13 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''Honeybees communicate by performing a waggle dance to indicate flower direction and distance.'' How do they communicate?','The text states they perform a waggle dance.',1,'Multiple Choice','CEM','Find the method in the text.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_13.id,o.t,o.c,o.d FROM q2_13,(VALUES
('By making sounds',false,1),('By performing a waggle dance',true,2),('By releasing scent',false,3),('By touching antennae',false,4)
) o(t,c,d);

WITH q2_14 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''School gates open at 8:45 am. All pupils must be seated by 9:00 am.'' When must pupils be seated?','The text states 9:00 am.',1,'Multiple Choice','GL','Read the second sentence carefully.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_14.id,o.t,o.c,o.d FROM q2_14,(VALUES
('8:45 am',false,1),('9:00 am',true,2),('8:30 am',false,3),('9:15 am',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (2,'Read: ''Jupiter is 11 times wider than Earth.'' How many times wider is Jupiter?','The text states 11 times wider.',1,'Numerical','CEM','Find the number in the text.','Batch 5');

WITH q2_15 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''Ada Lovelace worked with Charles Babbage in the 1840s.'' Who did she work with?','The text states Charles Babbage.',1,'Multiple Choice','GL','Find the person named in the text.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_15.id,o.t,o.c,o.d FROM q2_15,(VALUES
('Alan Turing',false,1),('Charles Babbage',true,2),('Isaac Newton',false,3),('Albert Einstein',false,4)
) o(t,c,d);

WITH q1_16 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''The shopkeeper locked the door, flipped the sign to CLOSED and counted the takings.'' What time of day is it?','Closing and counting takings = end of working day.',2,'Multiple Choice','GL','What does closing a shop suggest?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_16.id,o.t,o.c,o.d FROM q1_16,(VALUES
('Early morning',false,1),('End of the working day',true,2),('Lunchtime',false,3),('Just after opening',false,4)
) o(t,c,d);

WITH q1_17 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''The children arrived in coats and scarves, their breath making clouds in the air.'' What season is it?','Cold enough for coats and visible breath = winter.',1,'Multiple Choice','CEM','What conditions cause visible breath?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_17.id,o.t,o.c,o.d FROM q1_17,(VALUES
('Summer',false,1),('Winter',true,2),('Spring',false,3),('Autumn',false,4)
) o(t,c,d);

WITH q1_18 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''Jake stared at his blank exam paper. His pen lay untouched.'' What can we deduce?','A blank paper and untouched pen suggest he is struggling.',2,'Multiple Choice','GL','What does an untouched pen during an exam suggest?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_18.id,o.t,o.c,o.d FROM q1_18,(VALUES
('He has finished early',false,1),('He is struggling with the exam',true,2),('He is relaxed',false,3),('He lost his pen',false,4)
) o(t,c,d);

WITH q1_19 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''Mrs Brown hadn''t been to the shops. The fridge was empty and the children were complaining.'' What can we infer?','Empty fridge and complaining children = the family is hungry.',2,'Multiple Choice','CEM','Why would children complain if the fridge is empty?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_19.id,o.t,o.c,o.d FROM q1_19,(VALUES
('The children are bored',false,1),('The family is hungry',true,2),('The fridge is broken',false,3),('Mrs Brown is busy',false,4)
) o(t,c,d);

WITH q1_20 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''A trophy sat on the shelf. Beside it lay a gold medal on a purple ribbon.'' What can we deduce?','Trophies and medals = success in competitions.',2,'Multiple Choice','GL','What do trophies and medals represent?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_20.id,o.t,o.c,o.d FROM q1_20,(VALUES
('They collect objects',false,1),('They are highly successful in competitions',true,2),('They are very tidy',false,3),('They are wealthy',false,4)
) o(t,c,d);

WITH q1_21 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''The teacher smiled. Several hands shot up before she finished asking.'' What can we infer?','Hands shooting up eagerly = the class is engaged.',2,'Multiple Choice','CEM','What does raising hands eagerly suggest?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_21.id,o.t,o.c,o.d FROM q1_21,(VALUES
('Students want to leave',false,1),('The class is engaged and enthusiastic',true,2),('Students are confused',false,3),('The question was easy',false,4)
) o(t,c,d);

WITH q6_22 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the root AQUA mean?','Aqua = water. Seen in aquarium, aquatic.',1,'Multiple Choice','GL','Think of the word aquarium.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_22.id,o.t,o.c,o.d FROM q6_22,(VALUES
('Fire',false,1),('Water',true,2),('Earth',false,3),('Air',false,4)
) o(t,c,d);

WITH q6_23 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the prefix ANTI- mean?','Anti- = against. Anticlockwise, antibacterial.',1,'Multiple Choice','CEM','Think of anticlockwise.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_23.id,o.t,o.c,o.d FROM q6_23,(VALUES
('Before',false,1),('Against',true,2),('After',false,3),('With',false,4)
) o(t,c,d);

WITH q6_24 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the root TERRA mean?','Terra = earth/land. Territory, terrain.',2,'Multiple Choice','GL','Think of territory.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_24.id,o.t,o.c,o.d FROM q6_24,(VALUES
('Sea',false,1),('Sky',false,2),('Earth/Land',true,3),('Fire',false,4)
) o(t,c,d);

WITH q6_25 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the prefix TRANS- mean?','Trans- = across. Transport, translate.',2,'Multiple Choice','CEM','Think of transport.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_25.id,o.t,o.c,o.d FROM q6_25,(VALUES
('Under',false,1),('Across',true,2),('Before',false,3),('Above',false,4)
) o(t,c,d);

WITH q6_26 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the root PORT mean?','Port = carry. Portable, transport.',2,'Multiple Choice','GL','A portable object can be carried.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_26.id,o.t,o.c,o.d FROM q6_26,(VALUES
('Place',false,1),('Carry',true,2),('Write',false,3),('Speak',false,4)
) o(t,c,d);

WITH q6_27 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the prefix SUPER- mean?','Super- = above/beyond. Supernatural, superhero.',1,'Multiple Choice','CEM','Think of supernatural.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_27.id,o.t,o.c,o.d FROM q6_27,(VALUES
('Under',false,1),('Before',false,2),('Above/Beyond',true,3),('Against',false,4)
) o(t,c,d);

WITH q6_28 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'What does the root BENE mean?','Bene = good/well. Beneficial, benevolent.',2,'Multiple Choice','GL','Think of the word beneficial.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_28.id,o.t,o.c,o.d FROM q6_28,(VALUES
('Bad',false,1),('Good/Well',true,2),('Many',false,3),('Small',false,4)
) o(t,c,d);

WITH q5_29 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'''The TENACIOUS athlete refused to give up.'' What does TENACIOUS mean?','Tenacious = persistently determined.',2,'Multiple Choice','GL','Think of someone who never gives up.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_29.id,o.t,o.c,o.d FROM q5_29,(VALUES
('Talented',false,1),('Determined and persistent',true,2),('Experienced',false,3),('Nervous',false,4)
) o(t,c,d);

WITH q5_30 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'''The AMBIGUOUS answer left everyone confused.'' What does AMBIGUOUS mean?','Ambiguous = unclear or having more than one meaning.',2,'Multiple Choice','CEM','Why would an answer confuse people?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_30.id,o.t,o.c,o.d FROM q5_30,(VALUES
('Very clear',false,1),('Unclear or having multiple meanings',true,2),('Very long',false,3),('Dishonest',false,4)
) o(t,c,d);

WITH q5_31 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'''The ancient vase was FRAGILE, so it was kept behind glass.'' What does FRAGILE mean?','Fragile = easily broken, shown by being kept protected.',1,'Multiple Choice','GL','Why would something be kept behind glass?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_31.id,o.t,o.c,o.d FROM q5_31,(VALUES
('Very valuable',false,1),('Easily broken',true,2),('Very old',false,3),('Very heavy',false,4)
) o(t,c,d);

WITH q5_32 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'''The crowd was HOSTILE, booing loudly.'' What does HOSTILE mean?','Hostile = unfriendly and aggressive, shown by booing.',1,'Multiple Choice','CEM','What does booing suggest?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_32.id,o.t,o.c,o.d FROM q5_32,(VALUES
('Friendly',false,1),('Unfriendly and aggressive',true,2),('Excited',false,3),('Nervous',false,4)
) o(t,c,d);

WITH q5_33 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'''She gave a CONCISE summary in just three sentences.'' What does CONCISE mean?','Concise = brief and to the point.',2,'Multiple Choice','GL','Three sentences is very short.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_33.id,o.t,o.c,o.d FROM q5_33,(VALUES
('Very detailed',false,1),('Brief and to the point',true,2),('Very boring',false,3),('Inaccurate',false,4)
) o(t,c,d);

WITH q5_34 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'''The explorer was EXHAUSTED after twelve hours of trekking.'' What does EXHAUSTED mean?','Exhausted = extremely tired.',1,'Multiple Choice','CEM','What would twelve hours of trekking cause?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_34.id,o.t,o.c,o.d FROM q5_34,(VALUES
('Energetic',false,1),('Extremely tired',true,2),('Hungry',false,3),('Lost',false,4)
) o(t,c,d);

WITH q7_35 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (7,'What word class is QUICKLY?','Quickly describes how = adverb.',1,'Multiple Choice','GL','Words ending in -ly are often adverbs.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q7_35.id,o.t,o.c,o.d FROM q7_35,(VALUES
('Noun',false,1),('Adjective',false,2),('Adverb',true,3),('Verb',false,4)
) o(t,c,d);

WITH q7_36 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (7,'What word class is BETWEEN in ''She sat between her friends''?','Between shows position = preposition.',2,'Multiple Choice','CEM','A preposition shows position.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q7_36.id,o.t,o.c,o.d FROM q7_36,(VALUES
('Adjective',false,1),('Conjunction',false,2),('Preposition',true,3),('Adverb',false,4)
) o(t,c,d);

WITH q7_37 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (7,'Identify the NOUN in: ''The golden eagle soared gracefully.''','Eagle is the thing being described = noun.',1,'Multiple Choice','GL','A noun names a person, place or thing.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q7_37.id,o.t,o.c,o.d FROM q7_37,(VALUES
('golden',false,1),('eagle',true,2),('soared',false,3),('gracefully',false,4)
) o(t,c,d);

WITH q7_38 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (7,'What word class is BUT in ''I wanted to go but I was tired''?','But joins two clauses = coordinating conjunction.',2,'Multiple Choice','CEM','But connects two ideas.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q7_38.id,o.t,o.c,o.d FROM q7_38,(VALUES
('Preposition',false,1),('Adjective',false,2),('Conjunction',true,3),('Adverb',false,4)
) o(t,c,d);

WITH q7_39 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (7,'Identify the VERB in: ''The exhausted runner collapsed at the finish line.''','Collapsed is what the runner did = verb.',1,'Multiple Choice','GL','A verb is a doing or being word.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q7_39.id,o.t,o.c,o.d FROM q7_39,(VALUES
('exhausted',false,1),('runner',false,2),('collapsed',true,3),('finish',false,4)
) o(t,c,d);

WITH q7_40 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (7,'What word class is BEAUTIFUL?','Beautiful describes a noun = adjective.',1,'Multiple Choice','GL','An adjective describes a noun.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q7_40.id,o.t,o.c,o.d FROM q7_40,(VALUES
('Noun',false,1),('Verb',false,2),('Adjective',true,3),('Adverb',false,4)
) o(t,c,d);

WITH q8_41 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'Which sentence is COMPOUND?','She ran and he walked has two main clauses joined by and.',2,'Multiple Choice','GL','A compound sentence has two independent clauses.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_41.id,o.t,o.c,o.d FROM q8_41,(VALUES
('She ran.',false,1),('She ran quickly.',false,2),('She ran and he walked.',true,3),('Running fast, she fell.',false,4)
) o(t,c,d);

WITH q8_42 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'Which sentence is COMPLEX?','Although he was tired introduces a subordinate clause.',2,'Multiple Choice','CEM','A complex sentence has a subordinate clause.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_42.id,o.t,o.c,o.d FROM q8_42,(VALUES
('He read a book.',false,1),('He read and she wrote.',false,2),('Although he was tired, he read.',true,3),('He read a long book.',false,4)
) o(t,c,d);

WITH q8_43 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'What is the SUBJECT of: ''The tall girl won the race''?','The tall girl is who the sentence is about = subject.',1,'Multiple Choice','GL','The subject performs the action.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_43.id,o.t,o.c,o.d FROM q8_43,(VALUES
('tall',false,1),('The tall girl',true,2),('won',false,3),('the race',false,4)
) o(t,c,d);

WITH q8_44 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'What is the OBJECT of: ''The dog chased the cat''?','The cat receives the action = object.',1,'Multiple Choice','CEM','The object receives the action.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_44.id,o.t,o.c,o.d FROM q8_44,(VALUES
('The dog',false,1),('chased',false,2),('the cat',true,3),('dog',false,4)
) o(t,c,d);

WITH q8_45 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'Which sentence uses a FRONTED ADVERBIAL correctly?','Quietly, she tiptoed upstairs — fronted adverbial + comma.',2,'Multiple Choice','GL','A fronted adverbial comes before the main clause.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_45.id,o.t,o.c,o.d FROM q8_45,(VALUES
('She quietly tiptoed upstairs.',false,1),('Quietly, she tiptoed upstairs.',true,2),('She, quietly tiptoed upstairs.',false,3),('Quietly she, tiptoed upstairs.',false,4)
) o(t,c,d);

WITH q8_46 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'What type of sentence is: ''What a beautiful day it is!''?','Starts with What + exclamation = exclamatory sentence.',1,'Multiple Choice','CEM','This expresses strong feeling.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_46.id,o.t,o.c,o.d FROM q8_46,(VALUES
('Statement',false,1),('Question',false,2),('Command',false,3),('Exclamation',true,4)
) o(t,c,d);

WITH q8_47 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'Which sentence contains a SUBORDINATE clause?','When she arrived cannot stand alone = subordinate clause.',2,'Multiple Choice','GL','A subordinate clause cannot stand alone.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_47.id,o.t,o.c,o.d FROM q8_47,(VALUES
('She arrived early.',false,1),('She arrived and sat down.',false,2),('When she arrived, everyone clapped.',true,3),('She arrived, she sat down.',false,4)
) o(t,c,d);

WITH q9_48 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Which sentence uses INVERTED COMMAS correctly?','Speech marks surround the exact words spoken.',1,'Multiple Choice','GL','Inverted commas go around what is said.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_48.id,o.t,o.c,o.d FROM q9_48,(VALUES
('"Come here," she said.',true,1),('She said "be quiet".',false,2),('She, said "come here".',false,3),('"She said come here."',false,4)
) o(t,c,d);

WITH q9_49 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Where does a COLON go?','A colon introduces a list, explanation or quotation.',2,'Multiple Choice','CEM','A colon says: here comes more.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_49.id,o.t,o.c,o.d FROM q9_49,(VALUES
('Before a conjunction',false,1),('After a subordinate clause',false,2),('To introduce a list or explanation',true,3),('At the end of every sentence',false,4)
) o(t,c,d);

WITH q9_50 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Which sentence uses a SEMICOLON correctly?','A semicolon joins two closely related main clauses.',3,'Multiple Choice','GL','A semicolon can replace a full stop between related sentences.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_50.id,o.t,o.c,o.d FROM q9_50,(VALUES
('She was tired; and went to bed.',false,1),('She was tired; she went to bed.',true,2),('She; was tired and went to bed.',false,3),('She was; tired.',false,4)
) o(t,c,d);

WITH q9_51 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Which sentence uses BRACKETS correctly?','Brackets add extra non-essential information.',2,'Multiple Choice','CEM','Brackets add information that could be removed.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_51.id,o.t,o.c,o.d FROM q9_51,(VALUES
('The dog (barked) loudly.',false,1),('The dog (a golden retriever) barked.',true,2),('(The dog barked) loudly.',false,3),('The dog barked (loudly.)',false,4)
) o(t,c,d);

WITH q9_52 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Which sentence uses an ELLIPSIS correctly?','An ellipsis shows trailing off or creates suspense.',2,'Multiple Choice','GL','An ellipsis creates suspense.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_52.id,o.t,o.c,o.d FROM q9_52,(VALUES
('She opened the door... and screamed.',true,1),('She... opened the door.',false,2),('She opened the door and screamed...',false,3),('She... opened... the... door.',false,4)
) o(t,c,d);

WITH q9_53 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'When do we use a HYPHEN?','A hyphen joins compound adjectives or words.',2,'Multiple Choice','CEM','A hyphen links words together.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_53.id,o.t,o.c,o.d FROM q9_53,(VALUES
('After every adjective',false,1),('To join compound words or adjectives',true,2),('Instead of a comma',false,3),('At the end of lines',false,4)
) o(t,c,d);

WITH q9_54 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Which uses correct SPEECH PUNCTUATION?','Comma before quote, capital to start speech, full stop inside.',2,'Multiple Choice','GL','Check punctuation around the speech.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_54.id,o.t,o.c,o.d FROM q9_54,(VALUES
('She whispered "follow me".',false,1),('She whispered, "Follow me."',true,2),('"follow me," she whispered.',false,3),('She whispered "Follow me,"',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (11,'What is 2/5 as a percentage?','2 ÷ 5 = 0.4 = 40%.',1,'Numerical','GL','Divide 2 by 5 then multiply by 100.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (11,'What is 0.65 as a fraction in its simplest form?','0.65 = 65/100 = 13/20.',2,'Numerical','CEM','Write as /100 then simplify.','Batch 5');

WITH q11_55 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (11,'Which is largest: 3/4, 0.7, 72%?','3/4=75%>72%>70%=0.7.',2,'Multiple Choice','GL','Convert all to percentages.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q11_55.id,o.t,o.c,o.d FROM q11_55,(VALUES
('0.7',false,1),('72%',false,2),('3/4',true,3),('They are equal',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (11,'What is 45% as a decimal?','45 ÷ 100 = 0.45.',1,'Numerical','CEM','Divide percentage by 100.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (11,'What is 7/8 as a decimal?','7 ÷ 8 = 0.875.',3,'Numerical','GL','Divide numerator by denominator.','Batch 5');

WITH q11_56 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (11,'Which is equivalent to 0.25?','0.25 = 25/100 = 1/4.',1,'Multiple Choice','CEM','Convert 0.25 to a fraction.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q11_56.id,o.t,o.c,o.d FROM q11_56,(VALUES
('1/2',false,1),('1/4',true,2),('1/5',false,3),('2/5',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (11,'What is 1/3 as a decimal (to 2 d.p.)?','1 ÷ 3 = 0.33 recurring.',2,'Numerical','GL','Divide 1 by 3.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'What is 48 × 25?','48 × 100 ÷ 4 = 1200.',2,'Numerical','GL','Multiply by 100 then divide by 4.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'What is 756 ÷ 12?','756 ÷ 12 = 63.',2,'Numerical','CEM','Use short division.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'A factory produces 144 items per hour. How many in 8 hours?','144 × 8 = 1152.',2,'Numerical','GL','Multiply rate by time.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'What is 1260 ÷ 9?','1260 ÷ 9 = 140.',2,'Numerical','CEM','Use the 9 times table.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'What is 35 × 14?','35 × 10 + 35 × 4 = 350 + 140 = 490.',2,'Numerical','GL','Split 14 into 10 + 4.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'Share 432 equally among 12. How many each?','432 ÷ 12 = 36.',1,'Numerical','CEM','Divide 432 by 12.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (12,'What is 0.6 × 40?','6 × 40 = 240, ÷ 10 = 24.',2,'Numerical','GL','Multiply then adjust decimal.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (13,'Find the next term: 100, 50, 25, 12.5, ___','Divide by 2 each time. 12.5 ÷ 2 = 6.25.',2,'Numerical','GL','Each term is halved.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (13,'Find the 6th term: 4, 8, 12, 16, 20, ___','Add 4 each time. 6th = 24.',1,'Numerical','CEM','Common difference is 4.','Batch 5');

WITH q13_57 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (13,'What type of sequence is: 2, 4, 8, 16, 32?','Each term multiplies by 2 = geometric.',2,'Multiple Choice','GL','What operation links each term?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q13_57.id,o.t,o.c,o.d FROM q13_57,(VALUES
('Arithmetic',false,1),('Geometric',true,2),('Square',false,3),('Fibonacci',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (13,'Find the next term: 1, 1, 2, 3, 5, 8, ___','Fibonacci: add two previous terms. 5+8=13.',3,'Numerical','CEM','Add the two previous terms.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (13,'Find the next term: 1, 4, 9, 16, 25, ___','Square numbers. 6²=36.',2,'Numerical','CEM','These are square numbers.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (13,'A sequence starts at 3 and multiplies by 3 each time. What is the 5th term?','3,9,27,81,243. 5th=243.',2,'Numerical','GL','Multiply by 3 from each term.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (13,'The nth term of a sequence is 2n+1. What is the 10th term?','2×10+1=21.',2,'Numerical','CEM','Substitute n=10 into the formula.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'Function machine: input 5 → ×4 → −3 → output?','5×4=20. 20−3=17.',1,'Numerical','GL','Apply operations left to right.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'Function machine: input → ×6 → output=42. What is the input?','42÷6=7.',1,'Numerical','CEM','Work backwards.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'Function machine: input 8 → ÷2 → +7 → output?','8÷2=4. 4+7=11.',1,'Numerical','GL','Apply each operation in order.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'Function machine: input → +9 → ×3 → output=36. What is the input?','36÷3=12. 12−9=3.',2,'Numerical','CEM','Work backwards from the output.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'Function machine: input 15 → −7 → ×4 → output?','15−7=8. 8×4=32.',2,'Numerical','GL','Apply operations in order.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'Function machine: input → ×5 → −10 → output=40. What is the input?','40+10=50. 50÷5=10.',2,'Numerical','CEM','Reverse each operation.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (15,'A function machine doubles and adds 1. Output=15. What is the input?','2x+1=15. x=7.',2,'Numerical','GL','Set up and solve the equation.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A rectangle is 14 cm × 6 cm. What is its area?','14×6=84 cm².',1,'Numerical','GL','Area = length × width.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A square has perimeter 32 cm. What is its area?','Side=8. Area=64 cm².',2,'Numerical','CEM','Find side length first.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A rectangle has area 60 cm² and width 5 cm. What is its perimeter?','Length=12. Perimeter=2(12+5)=34 cm.',2,'Numerical','GL','Find length first.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A triangle has base 10 cm and height 7 cm. What is its area?','½×10×7=35 cm².',2,'Numerical','CEM','Area=½×base×height.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A regular hexagon has perimeter 48 cm. What is one side?','48÷6=8 cm.',1,'Numerical','GL','6 equal sides.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A rectangular garden is 20 m × 12 m. How long is the path around it?','2×(20+12)=64 m.',1,'Numerical','CEM','Perimeter=2(l+w).','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (16,'A rectangle has length 3× its width. Perimeter=56 cm. Find the area.','2(3w+w)=56. w=7, l=21. Area=147 cm².',3,'Numerical','GL','Set up from perimeter.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (17,'What do angles in a quadrilateral add up to?','Angles in a quadrilateral sum to 360°.',1,'Numerical','GL','(n-2)×180 with n=4.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (17,'Two angles of a triangle are 55° and 75°. What is the third?','180−55−75=50°.',1,'Numerical','CEM','Angles in a triangle sum to 180°.','Batch 5');

WITH q17_58 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (17,'What is a right angle?','A right angle is exactly 90°.',1,'Multiple Choice','GL','Corner of a square.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q17_58.id,o.t,o.c,o.d FROM q17_58,(VALUES
('45°',false,1),('90°',true,2),('180°',false,3),('360°',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (17,'An isosceles triangle has one angle of 100°. What are the other two?','(180−100)÷2=40° each.',2,'Numerical','CEM','Base angles of isosceles triangle are equal.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (17,'Angles around a point sum to ___°?','Angles around a point=360°.',1,'Numerical','GL','A full rotation is 360°.','Batch 5');

WITH q17_59 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (17,'Two parallel lines cut by a transversal. Co-interior angles sum to ___?','Co-interior angles between parallel lines sum to 180°.',3,'Multiple Choice','CEM','Co-interior angles are supplementary.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q17_59.id,o.t,o.c,o.d FROM q17_59,(VALUES
('90°',false,1),('180°',true,2),('360°',false,3),('270°',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (17,'Each interior angle of a regular pentagon measures ___°?','(5-2)×180÷5=108°.',2,'Numerical','GL','Total sum ÷ number of sides.','Batch 5');

WITH q24_60 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (24,'What is the contraction of ''I am''?','I am → I''m.',1,'Multiple Choice','GL','Apostrophe replaces the letter a.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q24_60.id,o.t,o.c,o.d FROM q24_60,(VALUES
('Im',false,1),('I''m',true,2),('I''am',false,3),('Iam',false,4)
) o(t,c,d);

WITH q24_61 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (24,'What is the contraction of ''she will''?','She will → she''ll.',1,'Multiple Choice','CEM','Apostrophe replaces wi.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q24_61.id,o.t,o.c,o.d FROM q24_61,(VALUES
('shel',false,1),('she''l',false,2),('she''ll',true,3),('shewill',false,4)
) o(t,c,d);

WITH q24_62 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (24,'What does ''won''t'' mean?','Won''t = will not. Irregular contraction.',2,'Multiple Choice','GL','This is an irregular contraction.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q24_62.id,o.t,o.c,o.d FROM q24_62,(VALUES
('was not',false,1),('will not',true,2),('would not',false,3),('we do not',false,4)
) o(t,c,d);

WITH q24_63 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (24,'What is the contraction of ''we have''?','We have → we''ve.',1,'Multiple Choice','CEM','Apostrophe replaces ha.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q24_63.id,o.t,o.c,o.d FROM q24_63,(VALUES
('we''have',false,1),('weve',false,2),('we''ve',true,3),('w''eve',false,4)
) o(t,c,d);

WITH q24_64 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (24,'What is the contraction of ''could not''?','Could not → couldn''t.',1,'Multiple Choice','GL','Apostrophe replaces the o in not.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q24_64.id,o.t,o.c,o.d FROM q24_64,(VALUES
('couldnt',false,1),('couldn''t',true,2),('could''nt',false,3),('c''uldnt',false,4)
) o(t,c,d);

WITH q24_65 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (24,'Which is a contraction?','They''re = they are.',1,'Multiple Choice','CEM','Contractions have apostrophes.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q24_65.id,o.t,o.c,o.d FROM q24_65,(VALUES
('their',false,1),('there',false,2),('they''re',true,3),('theyre',false,4)
) o(t,c,d);

WITH q25_66 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (25,'Which sentence contains a MODAL verb?','Must is a modal verb expressing obligation.',2,'Multiple Choice','GL','Modal verbs: can, must, should, will, might.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q25_66.id,o.t,o.c,o.d FROM q25_66,(VALUES
('She ran quickly.',false,1),('She must revise tonight.',true,2),('She revised all evening.',false,3),('She is a runner.',false,4)
) o(t,c,d);

WITH q25_67 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (25,'What is the past tense of TEACH?','Teach → taught. Irregular.',1,'Multiple Choice','CEM','Irregular verb.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q25_67.id,o.t,o.c,o.d FROM q25_67,(VALUES
('teached',false,1),('taught',true,2),('tought',false,3),('teachd',false,4)
) o(t,c,d);

WITH q25_68 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (25,'Which sentence uses PRESENT PERFECT tense?','Has finished = have/has + past participle.',2,'Multiple Choice','GL','Present perfect = have/has + past participle.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q25_68.id,o.t,o.c,o.d FROM q25_68,(VALUES
('She finished her work.',false,1),('She has finished her work.',true,2),('She was finishing.',false,3),('She will finish.',false,4)
) o(t,c,d);

WITH q25_69 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (25,'Identify the VERB PHRASE in: ''She has been working hard.''','Has been working = verb phrase showing ongoing past action.',2,'Multiple Choice','CEM','Verb phrase includes auxiliary verbs.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q25_69.id,o.t,o.c,o.d FROM q25_69,(VALUES
('She',false,1),('has been working',true,2),('working hard',false,3),('hard',false,4)
) o(t,c,d);

WITH q25_70 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (25,'Which is in the PASSIVE voice?','Was eaten = subject receives the action.',2,'Multiple Choice','GL','Passive = subject receives the action.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q25_70.id,o.t,o.c,o.d FROM q25_70,(VALUES
('The cat ate the fish.',false,1),('The fish was eaten.',true,2),('The cat is eating.',false,3),('The cat will eat.',false,4)
) o(t,c,d);

WITH q25_71 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (25,'What tense is: ''By tomorrow she will have left.''?','Will have left = future perfect.',3,'Multiple Choice','CEM','Future perfect = will have + past participle.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q25_71.id,o.t,o.c,o.d FROM q25_71,(VALUES
('Future simple',false,1),('Future continuous',false,2),('Future perfect',true,3),('Present perfect',false,4)
) o(t,c,d);

WITH q33_72 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (33,'Which is a COLLECTIVE noun?','A flock names a group of birds.',1,'Multiple Choice','GL','Collective nouns name groups.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q33_72.id,o.t,o.c,o.d FROM q33_72,(VALUES
('running',false,1),('flock',true,2),('beautiful',false,3),('quickly',false,4)
) o(t,c,d);

WITH q33_73 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (33,'Which is a PROPER noun?','London is a specific named place.',1,'Multiple Choice','CEM','Proper nouns are always capitalised.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q33_73.id,o.t,o.c,o.d FROM q33_73,(VALUES
('city',false,1),('London',true,2),('river',false,3),('mountain',false,4)
) o(t,c,d);

WITH q33_74 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (33,'Which is an ABSTRACT noun?','Freedom is a concept you cannot touch.',2,'Multiple Choice','GL','Abstract nouns are ideas or feelings.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q33_74.id,o.t,o.c,o.d FROM q33_74,(VALUES
('table',false,1),('freedom',true,2),('cat',false,3),('river',false,4)
) o(t,c,d);

WITH q33_75 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (33,'Which is a CONCRETE noun?','A book is a physical object.',1,'Multiple Choice','CEM','Concrete nouns can be seen and touched.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q33_75.id,o.t,o.c,o.d FROM q33_75,(VALUES
('happiness',false,1),('book',true,2),('courage',false,3),('freedom',false,4)
) o(t,c,d);

WITH q33_76 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (33,'Which is a NOUN PHRASE?','The fierce black dog = noun + modifiers.',2,'Multiple Choice','GL','A noun phrase is a noun with modifiers.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q33_76.id,o.t,o.c,o.d FROM q33_76,(VALUES
('ran quickly',false,1),('very slowly',false,2),('the fierce black dog',true,3),('was running',false,4)
) o(t,c,d);

WITH q33_77 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (33,'What is the plural of MOUSE?','Mouse → mice. Irregular plural.',1,'Multiple Choice','CEM','Irregular plural.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q33_77.id,o.t,o.c,o.d FROM q33_77,(VALUES
('mouses',false,1),('mice',true,2),('mices',false,3),('mouse''s',false,4)
) o(t,c,d);

WITH q34_78 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (34,'Past tense of THROW?','Throw → threw.',1,'Multiple Choice','GL','Irregular verb.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q34_78.id,o.t,o.c,o.d FROM q34_78,(VALUES
('throwed',false,1),('threw',true,2),('thrown',false,3),('threwn',false,4)
) o(t,c,d);

WITH q34_79 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (34,'Past tense of WRITE?','Write → wrote.',1,'Multiple Choice','CEM','Irregular verb.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q34_79.id,o.t,o.c,o.d FROM q34_79,(VALUES
('writed',false,1),('written',false,2),('wrote',true,3),('writ',false,4)
) o(t,c,d);

WITH q34_80 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (34,'Past participle of SPEAK?','Speak → spoken. Used with have.',2,'Multiple Choice','GL','Past participle used with have.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q34_80.id,o.t,o.c,o.d FROM q34_80,(VALUES
('speaked',false,1),('spoke',false,2),('spoken',true,3),('speaking',false,4)
) o(t,c,d);

WITH q34_81 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (34,'Which uses irregular past tense correctly?','Broke is the irregular past tense of break.',1,'Multiple Choice','CEM','Which uses the correct form?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q34_81.id,o.t,o.c,o.d FROM q34_81,(VALUES
('She breaked the vase.',false,1),('She broke the vase.',true,2),('She broked the vase.',false,3),('She braken.',false,4)
) o(t,c,d);

WITH q34_82 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (34,'Past tense of FIGHT?','Fight → fought.',1,'Multiple Choice','GL','-ight to -ought pattern.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q34_82.id,o.t,o.c,o.d FROM q34_82,(VALUES
('fighted',false,1),('fought',true,2),('faught',false,3),('fight',false,4)
) o(t,c,d);

WITH q34_83 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (34,'Past participle of CHOOSE?','Choose → chosen.',2,'Multiple Choice','CEM','Used with have: I have ___.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q34_83.id,o.t,o.c,o.d FROM q34_83,(VALUES
('choosed',false,1),('chose',false,2),('chosen',true,3),('chosed',false,4)
) o(t,c,d);

WITH q35_84 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (35,'Which is a SUBORDINATING conjunction?','Because introduces a subordinate clause.',2,'Multiple Choice','GL','Subordinating conjunctions introduce dependent clauses.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q35_84.id,o.t,o.c,o.d FROM q35_84,(VALUES
('and',false,1),('but',false,2),('because',true,3),('or',false,4)
) o(t,c,d);

WITH q35_85 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (35,'Which uses ALTHOUGH correctly?','Although introduces a contrasting subordinate clause.',2,'Multiple Choice','CEM','Although introduces a surprising contrast.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q35_85.id,o.t,o.c,o.d FROM q35_85,(VALUES
('She was tired although she ran.',false,1),('Although she was tired, she ran.',true,2),('She although was tired, ran.',false,3),('She ran, although tired.',false,4)
) o(t,c,d);

WITH q35_86 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (35,'Which conjunction shows CAUSE?','Because shows reason.',1,'Multiple Choice','GL','This explains why something happened.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q35_86.id,o.t,o.c,o.d FROM q35_86,(VALUES
('although',false,1),('unless',false,2),('because',true,3),('whereas',false,4)
) o(t,c,d);

WITH q35_87 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (35,'Which is a CORRELATIVE conjunction pair?','Both...and works in pairs.',2,'Multiple Choice','CEM','Correlative conjunctions work in pairs.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q35_87.id,o.t,o.c,o.d FROM q35_87,(VALUES
('and/but',false,1),('both/and',true,2),('so/then',false,3),('if/then',false,4)
) o(t,c,d);

WITH q35_88 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (35,'Which conjunction shows CONTRAST?','However introduces an opposing idea.',2,'Multiple Choice','GL','This introduces an opposing idea.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q35_88.id,o.t,o.c,o.d FROM q35_88,(VALUES
('furthermore',false,1),('however',true,2),('therefore',false,3),('additionally',false,4)
) o(t,c,d);

WITH q35_89 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (35,'Which uses UNLESS correctly?','Unless = except if. She will fail unless she studies.',2,'Multiple Choice','CEM','Unless = if...not.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q35_89.id,o.t,o.c,o.d FROM q35_89,(VALUES
('She''ll pass unless she studies.',false,1),('Unless she studies, she will fail.',true,2),('She unless studied, will fail.',false,3),('She will unless fail.',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (10,'What is the value of the digit 4 in 24,567?','4 is in the thousands column. Value = 4,000.',1,'Numerical','GL','Count columns from right.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (10,'Write 6 hundreds, 3 tens and 7 units as a number.','600 + 30 + 7 = 637.',1,'Numerical','CEM','Add the values of each digit.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (10,'What is the value of the digit 9 in 0.093?','9 is in the hundredths column. Value = 0.09.',3,'Numerical','GL','Count decimal places from the point.','Batch 5');

WITH q10_90 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (10,'Which digit has the highest value in 47,832?','4 is in the ten-thousands column = 40,000.',2,'Multiple Choice','CEM','Compare the column values.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q10_90.id,o.t,o.c,o.d FROM q10_90,(VALUES
('7',false,1),('4',true,2),('8',false,3),('3',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (10,'Write the number 3 ten-thousands, 2 thousands, 5 hundreds, 0 tens, 8 units.','30,000+2,000+500+0+8=32,508.',2,'Numerical','GL','Add each place value.','Batch 5');

WITH q133_91 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (133,'What does ''hit the sack'' mean?','Hit the sack = go to bed.',1,'Multiple Choice','GL','About sleeping.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q133_91.id,o.t,o.c,o.d FROM q133_91,(VALUES
('Hit a bag',false,1),('Go to bed',true,2),('Start a fight',false,3),('Go shopping',false,4)
) o(t,c,d);

WITH q133_92 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (133,'What does ''cost an arm and a leg'' mean?','= very expensive.',1,'Multiple Choice','CEM','About price.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q133_92.id,o.t,o.c,o.d FROM q133_92,(VALUES
('To be painful',false,1),('To be very expensive',true,2),('To be dangerous',false,3),('To require effort',false,4)
) o(t,c,d);

WITH q133_93 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (133,'What does ''break the ice'' mean?','= relieve tension in an awkward situation.',2,'Multiple Choice','GL','About social situations.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q133_93.id,o.t,o.c,o.d FROM q133_93,(VALUES
('Break something cold',false,1),('Relieve tension in an awkward situation',true,2),('Start a fight',false,3),('Go ice skating',false,4)
) o(t,c,d);

WITH q133_94 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (133,'What does ''sit on the fence'' mean?','= avoid taking sides.',2,'Multiple Choice','CEM','About not deciding.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q133_94.id,o.t,o.c,o.d FROM q133_94,(VALUES
('Afraid of heights',false,1),('Avoid taking sides',true,2),('Be lazy',false,3),('Be outside',false,4)
) o(t,c,d);

WITH q133_95 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (133,'What does ''add fuel to the fire'' mean?','= make a bad situation worse.',2,'Multiple Choice','GL','Adding fuel makes fire bigger.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q133_95.id,o.t,o.c,o.d FROM q133_95,(VALUES
('Start a fire',false,1),('Make a bad situation worse',true,2),('Help someone',false,3),('Cook something',false,4)
) o(t,c,d);

WITH q124_96 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (124,'Read: ''Solar panels, wind turbines and hydroelectric dams generate clean energy.'' Main idea?','All examples are types of clean energy.',2,'Multiple Choice','GL','What do all three have in common?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q124_96.id,o.t,o.c,o.d FROM q124_96,(VALUES
('Solar panels are best',false,1),('There are many ways to generate clean energy',true,2),('Fossil fuels are harmful',false,3),('Dams generate electricity',false,4)
) o(t,c,d);

WITH q124_97 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (124,'Read: ''Brushing, flossing and check-ups all contribute to good oral health.'' Main idea?','All three habits maintain oral health.',1,'Multiple Choice','CEM','What do all three habits achieve?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q124_97.id,o.t,o.c,o.d FROM q124_97,(VALUES
('Visit the dentist',false,1),('Good oral health requires regular care',true,2),('Flossing is important',false,3),('Brushing prevents cavities',false,4)
) o(t,c,d);

WITH q124_98 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (124,'Read: ''The industrial revolution brought factories, railways and mass production, transforming daily life.'' Main idea?','All changes transformed how people lived.',2,'Multiple Choice','GL','What is the overall effect?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q124_98.id,o.t,o.c,o.d FROM q124_98,(VALUES
('Factories were built',false,1),('The industrial revolution transformed daily life',true,2),('Railways were invented',false,3),('Mass production began',false,4)
) o(t,c,d);

WITH q124_99 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (124,'A passage describes how different animals migrate thousands of miles. Most likely main idea?','All examples focus on remarkable distances.',2,'Multiple Choice','CEM','What do all examples have in common?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q124_99.id,o.t,o.c,o.d FROM q124_99,(VALUES
('Birds fly south in winter',false,1),('Animals travel remarkable distances in migration',true,2),('Migration is dangerous',false,3),('Animals navigate well',false,4)
) o(t,c,d);

WITH q124_100 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (124,'Read: ''Keeping a diary, exercising and talking to friends can all help manage stress.'' Main idea?','All three are methods of managing stress.',1,'Multiple Choice','GL','What are all three activities helping with?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q124_100.id,o.t,o.c,o.d FROM q124_100,(VALUES
('Diaries are useful',false,1),('There are several ways to manage stress',true,2),('Exercise reduces anxiety',false,3),('Talking helps people',false,4)
) o(t,c,d);

WITH q4_101 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Synonym for WEARY?','Weary=tired. Exhausted is synonym.',2,'Multiple Choice','GL','Weary means very tired.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_101.id,o.t,o.c,o.d FROM q4_101,(VALUES
('Alert',false,1),('Exhausted',true,2),('Energetic',false,3),('Calm',false,4)
) o(t,c,d);

WITH q4_102 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Antonym for ANCIENT?','Ancient=very old. Opposite=modern.',1,'Multiple Choice','CEM','Ancient opposite is modern.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_102.id,o.t,o.c,o.d FROM q4_102,(VALUES
('Old',false,1),('Historic',false,2),('Modern',true,3),('Antique',false,4)
) o(t,c,d);

WITH q4_103 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Synonym for FEROCIOUS?','Ferocious=fierce. Savage is synonym.',2,'Multiple Choice','GL','Ferocious=very fierce.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_103.id,o.t,o.c,o.d FROM q4_103,(VALUES
('Gentle',false,1),('Savage',true,2),('Timid',false,3),('Friendly',false,4)
) o(t,c,d);

WITH q4_104 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Antonym for TRANSPARENT?','Transparent=see-through. Opposite=opaque.',2,'Multiple Choice','CEM','Transparent=can see through.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_104.id,o.t,o.c,o.d FROM q4_104,(VALUES
('Clear',false,1),('Opaque',true,2),('Shiny',false,3),('Glossy',false,4)
) o(t,c,d);

WITH q127_105 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (127,'Read: ''Tom clenched his fists and gritted his teeth.'' What emotion?','Clenching fists and gritting teeth = anger.',1,'Multiple Choice','GL','Physical signs of anger.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q127_105.id,o.t,o.c,o.d FROM q127_105,(VALUES
('Sadness',false,1),('Anger',true,2),('Fear',false,3),('Excitement',false,4)
) o(t,c,d);

WITH q127_106 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (127,'Read: ''Her heart pounded as she stepped onto the stage, legs trembling.'' What emotion?','Pounding heart and trembling legs = nervousness/fear.',2,'Multiple Choice','CEM','Physical signs of being scared.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q127_106.id,o.t,o.c,o.d FROM q127_106,(VALUES
('Excitement',false,1),('Nervousness or fear',true,2),('Anger',false,3),('Pride',false,4)
) o(t,c,d);

WITH q127_107 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (127,'Read: ''She read the letter twice, a slow smile spreading across her face.'' What emotion?','A slow spreading smile = quiet happiness or relief.',2,'Multiple Choice','GL','What does a slow smile suggest?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q127_107.id,o.t,o.c,o.d FROM q127_107,(VALUES
('Sadness',false,1),('Quiet happiness or relief',true,2),('Anger',false,3),('Confusion',false,4)
) o(t,c,d);

WITH q127_108 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (127,'Read: ''He stared out of the window, not hearing what anyone said to him.'' What emotion?','Staring vacantly and not listening = sadness or deep thought.',2,'Multiple Choice','CEM','Why might someone not hear what others say?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q127_108.id,o.t,o.c,o.d FROM q127_108,(VALUES
('Happiness',false,1),('Sadness or distraction',true,2),('Excitement',false,3),('Anger',false,4)
) o(t,c,d);

WITH q131_109 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (131,'What is a PROTAGONIST?','The protagonist is the main character who drives the story.',1,'Multiple Choice','GL','The protagonist faces the central problem.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q131_109.id,o.t,o.c,o.d FROM q131_109,(VALUES
('The villain',false,1),('The main character',true,2),('A minor character',false,3),('The narrator',false,4)
) o(t,c,d);

WITH q131_110 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (131,'Which clue shows a character is the main character?','The protagonist faces and solves the central problem.',2,'Multiple Choice','CEM','The protagonist drives the story forward.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q131_110.id,o.t,o.c,o.d FROM q131_110,(VALUES
('They appear in the first chapter only',false,1),('They face and solve the central problem',true,2),('They always win',false,3),('They have the most dialogue',false,4)
) o(t,c,d);

WITH q131_111 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (131,'A character who changes during a story is called a ___ character.','A dynamic character develops — unlike a static character.',3,'Multiple Choice','GL','What word describes something that changes?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q131_111.id,o.t,o.c,o.d FROM q131_111,(VALUES
('Static',false,1),('Dynamic',true,2),('Minor',false,3),('Flat',false,4)
) o(t,c,d);

WITH q87_112 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'A rectangle divided into 10 equal parts has 3 shaded. What fraction is shaded?','3 out of 10 = 3/10.',1,'Multiple Choice','GL','Count shaded parts over total.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_112.id,o.t,o.c,o.d FROM q87_112,(VALUES
('3/7',false,1),('3/10',true,2),('7/10',false,3),('1/3',false,4)
) o(t,c,d);

WITH q87_113 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'Two fraction bars show 2/3 and 4/6. What is true?','2/3 = 4/6. They are equivalent.',1,'Multiple Choice','CEM','Are these fractions equal?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_113.id,o.t,o.c,o.d FROM q87_113,(VALUES
('2/3 is greater',false,1),('4/6 is greater',false,2),('They are equal',true,3),('Cannot compare',false,4)
) o(t,c,d);

WITH q87_114 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'A number line from 0 to 1 is divided into 8 equal parts. What fraction is the 5th mark?','5 parts out of 8 = 5/8.',2,'Multiple Choice','GL','Count from 0.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_114.id,o.t,o.c,o.d FROM q87_114,(VALUES
('4/8',false,1),('5/8',true,2),('6/8',false,3),('3/8',false,4)
) o(t,c,d);

WITH q132_115 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (132,'A funny story about a talking dog. Author''s purpose?','A funny story is designed to entertain.',1,'Multiple Choice','GL','Is the author making you laugh or learn?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q132_115.id,o.t,o.c,o.d FROM q132_115,(VALUES
('To persuade',false,1),('To entertain',true,2),('To inform',false,3),('To warn',false,4)
) o(t,c,d);

WITH q132_116 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (132,'A charity website shows images of suffering and asks for donations. Purpose?','Emotional images + donation request = to persuade.',2,'Multiple Choice','CEM','What does asking for donations tell you?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q132_116.id,o.t,o.c,o.d FROM q132_116,(VALUES
('To entertain',false,1),('To persuade readers to donate',true,2),('To inform about charity',false,3),('To describe poverty',false,4)
) o(t,c,d);

WITH q132_117 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (132,'A recipe book tells you how to bake a cake. Purpose?','Step-by-step instructions = to instruct.',1,'Multiple Choice','GL','What type of text tells you how to do something?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q132_117.id,o.t,o.c,o.d FROM q132_117,(VALUES
('To entertain',false,1),('To persuade',false,2),('To instruct',true,3),('To inform about history',false,4)
) o(t,c,d);

WITH q125_118 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (125,'Read: ''The empty street was silent except for the distant wail of a siren.'' What can we infer?','A distant siren on an empty street suggests something serious is happening nearby.',2,'Multiple Choice','GL','What does a siren in a silent street suggest?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q125_118.id,o.t,o.c,o.d FROM q125_118,(VALUES
('It is daytime',false,1),('Something serious is happening nearby',true,2),('The street is always empty',false,3),('Someone is playing music',false,4)
) o(t,c,d);

WITH q125_119 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (125,'Read: ''She smiled and nodded when asked if she liked the food, but left most of it on the plate.'' What can we infer?','Leaving food despite smiling = she did not enjoy it but was being polite.',3,'Multiple Choice','CEM','Do her actions match her words?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q125_119.id,o.t,o.c,o.d FROM q125_119,(VALUES
('She enjoyed the food',false,1),('She was being polite but did not enjoy it',true,2),('She was not hungry',false,3),('She was in a hurry',false,4)
) o(t,c,d);

WITH q125_120 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (125,'Read: ''The lights were off and the post was piling up.'' What can we infer?','Lights off and piling post = nobody has been home for a while.',2,'Multiple Choice','GL','Why would post pile up?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q125_120.id,o.t,o.c,o.d FROM q125_120,(VALUES
('The owners are asleep',false,1),('Nobody has been home for some time',true,2),('The lights are broken',false,3),('The post arrived late',false,4)
) o(t,c,d);

WITH q128_121 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (128,'''The waves crashed against black rocks. Gulls screamed overhead.'' Where is this set?','Crashing waves, rocks and gulls = a stormy coastline.',1,'Multiple Choice','GL','What place has waves and gulls?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q128_121.id,o.t,o.c,o.d FROM q128_121,(VALUES
('A forest',false,1),('A stormy coastline',true,2),('A harbour town',false,3),('A cliff-top garden',false,4)
) o(t,c,d);

WITH q128_122 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (128,'''Fluorescent lights buzzed overhead. The smell of disinfectant filled the air.'' Where?','Fluorescent lights and disinfectant = hospital or clinic.',1,'Multiple Choice','CEM','Where would you find disinfectant and buzzing lights?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q128_122.id,o.t,o.c,o.d FROM q128_122,(VALUES
('A supermarket',false,1),('A hospital or clinic',true,2),('A school',false,3),('A library',false,4)
) o(t,c,d);

WITH q128_123 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (128,'''Gold lettering glittered on leather-bound spines. Dust motes drifted in shafts of light.'' Where?','Old books with gold lettering in shafts of light = a library or old study.',2,'Multiple Choice','GL','Where would you find leather-bound books?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q128_123.id,o.t,o.c,o.d FROM q128_123,(VALUES
('A bookshop',false,1),('A library or old study',true,2),('A museum',false,3),('A classroom',false,4)
) o(t,c,d);

WITH q129_124 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (129,'A character trains every morning at 5am even in winter. What motivates her?','Training at 5am in winter shows extreme dedication to a goal.',2,'Multiple Choice','GL','Why would someone train in freezing conditions?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q129_124.id,o.t,o.c,o.d FROM q129_124,(VALUES
('She cannot sleep',false,1),('She is deeply dedicated to achieving her goal',true,2),('She enjoys the cold',false,3),('She has nothing else to do',false,4)
) o(t,c,d);

WITH q129_125 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (129,'A character gives away his only food to a starving child. What does this reveal?','Giving away your only food shows selflessness and compassion.',2,'Multiple Choice','CEM','What kind of person gives away their last food?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q129_125.id,o.t,o.c,o.d FROM q129_125,(VALUES
('He was not hungry',false,1),('He is selfless and compassionate',true,2),('He dislikes the food',false,3),('He wants to impress someone',false,4)
) o(t,c,d);

WITH q129_126 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (129,'A character keeps entering a competition she always loses. What motivates her?','Entering repeatedly after losing shows resilience and determination.',2,'Multiple Choice','GL','What does entering again after losing show?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q129_126.id,o.t,o.c,o.d FROM q129_126,(VALUES
('She enjoys competitions',false,1),('She is determined and resilient',true,2),('She forgets she has lost',false,3),('She wants a prize',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A triangle has base 16 cm and height 9 cm. What is its area?','½×16×9=72 cm².',1,'Numerical','GL','Area=½×base×height.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A triangle has area 35 cm² and base 10 cm. What is the height?','35=½×10×h. h=7 cm.',2,'Numerical','CEM','Rearrange: h=2×area÷base.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A cuboid is 6 cm × 4 cm × 3 cm. What is its volume?','6×4×3=72 cm³.',1,'Numerical','GL','Volume=l×w×h.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A cube has volume 125 cm³. What is its side length?','∛125=5 cm.',2,'Numerical','CEM','Cube root of the volume.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (122,'Solve: 4x + 5 = 29','4x=24. x=6.',2,'Numerical','GL','Subtract 5 then divide by 4.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (122,'Solve: 2(x − 3) = 10','2x−6=10. 2x=16. x=8.',2,'Numerical','CEM','Expand bracket first.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (83,'Calculate: 1/2 + 2/5','LCD=10. 5/10+4/10=9/10.',2,'Numerical','GL','Find lowest common denominator.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (83,'Calculate: 3/4 + 5/8','6/8+5/8=11/8=1 3/8.',2,'Numerical','CEM','Convert 3/4 to eighths.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'An L-shape: 12×8 rectangle minus a 4×3 corner. What is the area?','96−12=84 cm².',2,'Numerical','GL','Total minus removed area.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'A shape is made of a 5×4 rectangle and a triangle with base 5 and height 3. Total area?','20+7.5=27.5 cm².',2,'Numerical','CEM','Calculate each part and add.','Batch 5');

WITH q126_127 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (126,'Read: ''The match kicked off at 3pm and ended at 4:45pm.'' How long did the match last?','4:45pm − 3:00pm = 1 hour 45 minutes.',1,'Multiple Choice','GL','Subtract start from end time.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q126_127.id,o.t,o.c,o.d FROM q126_127,(VALUES
('1 hour',false,1),('1 hour 45 minutes',true,2),('2 hours',false,3),('45 minutes',false,4)
) o(t,c,d);

WITH q126_128 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (126,'Read: ''The train stops at York, Leeds and Manchester.'' How many stops are mentioned?','York, Leeds and Manchester = 3 stops.',1,'Multiple Choice','CEM','Count the stops listed.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q126_128.id,o.t,o.c,o.d FROM q126_128,(VALUES
('2',false,1),('3',true,2),('4',false,3),('5',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'A bag of 48 sweets is shared between 3 children in ratio 1:2:3. How many does the largest share get?','Total parts=6. Each=8. Largest=3×8=24.',2,'Numerical','GL','Find value of one part.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'A car travels 240 km in 3 hours. What is its average speed in km/h?','240÷3=80 km/h.',1,'Numerical','CEM','Speed=distance÷time.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'What is 3,456 + 2,789?','3456+2789=6245.',1,'Numerical','GL','Add column by column.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'Four friends collect £3.50, £4.25, £2.75 and £5.00. What is the total?','3.50+4.25+2.75+5.00=£15.50.',2,'Numerical','CEM','Add all four amounts.','Batch 5');

WITH q38_129 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'Which sentence uses capital letters correctly?','Emma visited France last July — names and months need capitals.',1,'Multiple Choice','GL','Names of people, places and months need capitals.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_129.id,o.t,o.c,o.d FROM q38_129,(VALUES
('emma visited france last july.',false,1),('Emma visited France last July.',true,2),('emma Visited France last july.',false,3),('Emma visited france last July.',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A rectangle has length twice its width. Perimeter=48 cm. What is the area?','2(2w+w)=48. 6w=48. w=8, l=16. Area=128 cm².',3,'Numerical','CEM','Set up from perimeter then find area.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (69,'How many lines of symmetry does a regular octagon have?','A regular octagon has 8 lines of symmetry.',2,'Numerical','GL','A regular polygon has as many lines of symmetry as sides.','Batch 5');

WITH q52_130 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Odd one out: Rose, Tulip, Daisy, Carrot','Carrot is a vegetable — the others are all flowers.',1,'Multiple Choice','GL','Three are flowers — one is not.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_130.id,o.t,o.c,o.d FROM q52_130,(VALUES
('Rose',false,1),('Tulip',false,2),('Daisy',false,3),('Carrot',true,4)
) o(t,c,d);

WITH q70_131 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (70,'What is the sum of interior angles of a pentagon?','(5-2)×180=540°.',2,'Multiple Choice','CEM','Use (n-2)×180.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q70_131.id,o.t,o.c,o.d FROM q70_131,(VALUES
('360°',false,1),('540°',true,2),('720°',false,3),('900°',false,4)
) o(t,c,d);

WITH q68_132 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (68,'How many faces does a triangular prism have?','A triangular prism has 2 triangular faces and 3 rectangular faces = 5 faces.',2,'Multiple Choice','GL','Count each face carefully.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q68_132.id,o.t,o.c,o.d FROM q68_132,(VALUES
('3',false,1),('4',false,2),('5',true,3),('6',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'Three angles on a straight line are 2x, 3x and x. Find x.','2x+3x+x=180. 6x=180. x=30.',3,'Numerical','GL','Set up and solve equation.','Batch 5');

WITH q37_133 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Which sentence needs a question mark?','Do you like reading? is a direct question.',1,'Multiple Choice','GL','Direct questions need a question mark.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_133.id,o.t,o.c,o.d FROM q37_133,(VALUES
('I like reading.',false,1),('Do you like reading',true,2),('She likes reading.',false,3),('Tell me about reading.',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (77,'What is 64 × 15?','64×15=64×10+64×5=640+320=960.',2,'Numerical','CEM','Split 15 into 10+5.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'A container is 8 cm × 5 cm × 6 cm. How many 1 cm³ cubes fit inside?','8×5×6=240 cubes.',1,'Numerical','GL','Volume=l×w×h.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'A quadrilateral has angles 95°, 85°, 110° and x°. Find x.','360−95−85−110=70°.',2,'Numerical','CEM','Angles in quadrilateral sum to 360°.','Batch 5');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (67,'What is 3.6 + 4.85?','3.60+4.85=8.45.',1,'Numerical','GL','Line up decimal points.','Batch 5');

WITH q85_134 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Convert 23/5 to a mixed number.','23÷5=4 remainder 3. So 23/5=4 3/5.',2,'Multiple Choice','GL','Divide and find remainder.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_134.id,o.t,o.c,o.d FROM q85_134,(VALUES
('4 2/5',false,1),('4 3/5',true,2),('3 3/5',false,3),('5 2/5',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What is 3/8 as a percentage?','3÷8=0.375=37.5%.',2,'Numerical','CEM','Divide then multiply by 100.','Batch 5');

WITH q43_135 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (43,'Which is the correct spelling?','Accommodate has two c''s and two m''s.',3,'Multiple Choice','GL','Double letters: two c''s, two m''s.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q43_135.id,o.t,o.c,o.d FROM q43_135,(VALUES
('accomodate',false,1),('accommodate',true,2),('acommodate',false,3),('accommoddate',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'A prize of £300 is shared in ratio 1:2:3. What is the smallest share?','Total parts=6. Each=£50. Smallest=1×50=£50.',2,'Numerical','GL','Find value of one part.','Batch 5');

WITH q82_136 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (82,'In a pie chart of 360°, a sector of 72° represents what fraction?','72/360=1/5.',2,'Multiple Choice','CEM','Divide sector by 360.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q82_136.id,o.t,o.c,o.d FROM q82_136,(VALUES
('1/4',false,1),('1/5',true,2),('1/3',false,3),('1/6',false,4)
) o(t,c,d);

WITH q73_137 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (73,'Which 2D shape has exactly ONE pair of parallel sides?','A trapezium has exactly one pair of parallel sides.',2,'Multiple Choice','GL','Which shape has one pair of parallel sides?','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q73_137.id,o.t,o.c,o.d FROM q73_137,(VALUES
('Rectangle',false,1),('Parallelogram',false,2),('Trapezium',true,3),('Rhombus',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A rectangle has area 72 cm² and length 9 cm. What is its perimeter?','Width=72÷9=8. Perimeter=2(9+8)=34 cm.',2,'Numerical','CEM','Find width first, then perimeter.','Batch 5');

WITH q46_138 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character bursts into tears when she hears good news. What emotion is shown?','Tears of joy — not all tears show sadness.',2,'Multiple Choice','GL','Not all tears show sadness.','Batch 5') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_138.id,o.t,o.c,o.d FROM q46_138,(VALUES
('Sadness',false,1),('Overwhelming joy',true,2),('Fear',false,3),('Anger',false,4)
) o(t,c,d);


-- ============================================================
-- Batch 4: English Questions (subtopics 1-64)
-- Run AFTER:
-- SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
-- SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));
-- ============================================================

WITH q1_0 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''Dogs make loyal companions. They protect their owners, provide comfort when sad, and are always happy to see you.'' What is the main idea?','All details show dogs are loyal and caring companions.',1,'Multiple Choice','GL','What do all the details say about dogs?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_0.id,o.t,o.c,o.d FROM q1_0,(VALUES
('Dogs enjoy playing with owners',false,1),('Dogs are loyal and caring companions',true,2),('Dogs protect houses from danger',false,3),('Dogs like it when owners are sad',false,4)
) o(t,c,d);

WITH q1_1 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''Plastic waste is clogging our oceans. Sea creatures mistake plastic bags for food. Every year thousands of animals die as a result.'' What is the main idea?','All the details highlight the danger plastic waste poses to ocean life.',2,'Multiple Choice','CEM','What is the passage arguing about plastic?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_1.id,o.t,o.c,o.d FROM q1_1,(VALUES
('Sea creatures eat plastic bags',false,1),('Plastic waste is harming ocean life',true,2),('We should clean beaches',false,3),('Thousands of fish live in the ocean',false,4)
) o(t,c,d);

WITH q1_2 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''Thomas Edison failed thousands of times before inventing the light bulb. He said each failure taught him something new.'' What is the main idea?','The passage highlights persistence and learning from failure.',2,'Multiple Choice','GL','What lesson does the whole passage teach?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_2.id,o.t,o.c,o.d FROM q1_2,(VALUES
('Edison was a famous inventor',false,1),('Failure can lead to eventual success',true,2),('The light bulb changed the world',false,3),('Edison worked very hard',false,4)
) o(t,c,d);

WITH q1_3 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''The Great Barrier Reef is home to thousands of species. Rising sea temperatures are bleaching the coral. Scientists warn it may not survive.'''' What is the main idea?','All details point to the threat climate change poses to the reef.',3,'Multiple Choice','CEM','What concern does the whole passage express?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_3.id,o.t,o.c,o.d FROM q1_3,(VALUES
('The reef has many species',false,1),('The Great Barrier Reef is under threat from climate change',true,2),('Scientists study coral bleaching',false,3),('Sea temperatures are rising globally',false,4)
) o(t,c,d);

WITH q1_4 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (1,'Read: ''Regular exercise strengthens the heart, improves mood and helps maintain a healthy weight.'' What is the main idea?','All three details explain the multiple benefits of regular exercise.',1,'Multiple Choice','GL','What do all three details have in common?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q1_4.id,o.t,o.c,o.d FROM q1_4,(VALUES
('Exercise helps you lose weight',false,1),('Exercise has many health benefits',true,2),('A healthy heart is important',false,3),('Mood improves with activity',false,4)
) o(t,c,d);

WITH q2_5 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''The boy stared at the wrapped boxes under the tree, his eyes wide, barely able to sit still.'' What can we infer?','Wide eyes and inability to sit still suggest excitement, likely about presents.',1,'Multiple Choice','GL','What do his actions suggest about his feelings?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_5.id,o.t,o.c,o.d FROM q2_5,(VALUES
('He is frightened of the tree',false,1),('He is excited about the presents',true,2),('He is confused by the boxes',false,3),('He wants to go to sleep',false,4)
) o(t,c,d);

WITH q2_6 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''Despite smiling and saying everything was fine, Anna kept glancing at her phone.'' What can we infer about Anna?','Her body language contradicts her words, suggesting she is worried or distracted.',3,'Multiple Choice','CEM','Do her words match her actions?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_6.id,o.t,o.c,o.d FROM q2_6,(VALUES
('She is happy and relaxed',false,1),('She is worried despite pretending otherwise',true,2),('She is expecting a call from a friend',false,3),('She does not like being watched',false,4)
) o(t,c,d);

WITH q2_7 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''The empty plates, crumpled napkins and scattered crumbs told their own story.'' What can we infer?','These details tell us people have recently eaten and finished their meal.',2,'Multiple Choice','GL','What has clearly just happened?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_7.id,o.t,o.c,o.d FROM q2_7,(VALUES
('The room has been untidy for days',false,1),('People have recently finished eating',true,2),('Someone spilled their drink',false,3),('The table was never cleaned',false,4)
) o(t,c,d);

WITH q2_8 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''As the final whistle blew, the losing team sank to their knees while the winners hugged each other.'' What can we infer about the losing team?','Sinking to their knees shows devastation and disappointment at losing.',2,'Multiple Choice','CEM','What do you think the losing team is feeling?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_8.id,o.t,o.c,o.d FROM q2_8,(VALUES
('They are relieved the game is over',false,1),('They are devastated by the loss',true,2),('They are planning to celebrate',false,3),('They are angry at the referee',false,4)
) o(t,c,d);

WITH q2_9 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''The house was dark and all the curtains were drawn at midday.'' What can we infer?','A dark house at midday with curtains drawn suggests nobody is home or someone is unwell.',3,'Multiple Choice','GL','Why might curtains be drawn at midday?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_9.id,o.t,o.c,o.d FROM q2_9,(VALUES
('The family likes darkness',false,1),('Nobody is home or someone is unwell',true,2),('It is a very sunny day',false,3),('The curtains are new',false,4)
) o(t,c,d);

WITH q2_10 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''She hesitated at the door, took a deep breath, and knocked three times.'' What can we infer?','Hesitating and taking a deep breath suggest nervousness about what lies ahead.',2,'Multiple Choice','CEM','Why might someone hesitate and take a deep breath?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_10.id,o.t,o.c,o.d FROM q2_10,(VALUES
('She is very cold',false,1),('She is nervous about something',true,2),('She forgot to knock at first',false,3),('She enjoys knocking on doors',false,4)
) o(t,c,d);

WITH q2_11 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (2,'Read: ''The doctor frowned at the test results and asked the patient to sit down.'' What can we infer?','A frown at results and asking to sit down often signals serious or bad news.',3,'Multiple Choice','GL','What might the doctor be about to say?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q2_11.id,o.t,o.c,o.d FROM q2_11,(VALUES
('The results were excellent',false,1),('The news is likely serious or worrying',true,2),('The patient needs to rest',false,3),('The test was incomplete',false,4)
) o(t,c,d);

WITH q3_12 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'Read: ''Venus is the hottest planet in our solar system with surface temperatures reaching 465°C.'' What is the surface temperature of Venus?','The text states Venus reaches 465°C.',1,'Multiple Choice','GL','Find the exact temperature in the passage.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_12.id,o.t,o.c,o.d FROM q3_12,(VALUES
('365°C',false,1),('400°C',false,2),('465°C',true,3),('500°C',false,4)
) o(t,c,d);

WITH q3_13 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'Read: ''The Titanic sank on 15th April 1912 after hitting an iceberg in the North Atlantic.'' On what date did the Titanic sink?','The text states it sank on 15th April 1912.',1,'Multiple Choice','CEM','The date is stated directly in the text.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_13.id,o.t,o.c,o.d FROM q3_13,(VALUES
('12th April 1912',false,1),('14th April 1912',false,2),('15th April 1912',true,3),('16th April 1912',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (3,'Read: ''The human body has 206 bones. The femur, in the thigh, is the longest bone.'' How many bones does the human body have?','The text clearly states 206 bones.',1,'Numerical','GL','Find the number in the first sentence.','Batch 4');

WITH q3_14 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'Read: ''Shakespeare was born in Stratford-upon-Avon in 1564 and died in 1616.'' How old was Shakespeare when he died?','1616 - 1564 = 52 years old.',2,'Multiple Choice','GL','Subtract his birth year from his death year.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_14.id,o.t,o.c,o.d FROM q3_14,(VALUES
('48',false,1),('52',true,2),('56',false,3),('60',false,4)
) o(t,c,d);

WITH q3_15 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'Read: ''The Olympic Games are held every four years. The 2020 Games were held in Tokyo, Japan.'' In which city were the 2020 Olympics held?','The text states the 2020 Games were in Tokyo.',1,'Multiple Choice','CEM','Find the city name in the text.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_15.id,o.t,o.c,o.d FROM q3_15,(VALUES
('Paris',false,1),('London',false,2),('Tokyo',true,3),('Sydney',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (3,'Read: ''Light travels at approximately 300,000 kilometres per second.'' How fast does light travel per second (in km)?','The text states approximately 300,000 km per second.',2,'Numerical','GL','Find the exact number in the text.','Batch 4');

WITH q3_16 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'Read: ''The school sells three types of sandwich: cheese, tuna and egg. Cheese costs £1.20, tuna costs £1.50 and egg costs £1.00.'' Which sandwich is the most expensive?','Tuna at £1.50 is the highest price listed.',1,'Multiple Choice','CEM','Compare the three prices.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_16.id,o.t,o.c,o.d FROM q3_16,(VALUES
('Cheese',false,1),('Tuna',true,2),('Egg',false,3),('They all cost the same',false,4)
) o(t,c,d);

WITH q3_17 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (3,'Read: ''Dogs were first domesticated over 15,000 years ago, making them the oldest known domesticated animal.'' What makes dogs special according to the passage?','The text states dogs are the oldest known domesticated animal.',2,'Multiple Choice','GL','What record do dogs hold according to the text?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q3_17.id,o.t,o.c,o.d FROM q3_17,(VALUES
('They are the most intelligent animals',false,1),('They are the oldest known domesticated animal',true,2),('They have been around for 20,000 years',false,3),('They are the most common pet',false,4)
) o(t,c,d);

WITH q4_18 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Read: ''Lily received her exam results. She read the paper twice, then sat very still with a small smile on her face.'' How does Lily feel?','A small smile after reading results twice suggests quiet satisfaction or relief.',2,'Multiple Choice','GL','What does her small smile suggest?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_18.id,o.t,o.c,o.d FROM q4_18,(VALUES
('Disappointed',false,1),('Quietly pleased or relieved',true,2),('Confused',false,3),('Angry',false,4)
) o(t,c,d);

WITH q4_19 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Read: ''When his name was not called out, Joe felt his stomach drop. He stared at his feet all the way home.'' How does Joe feel?','A dropping stomach and staring at feet show deep disappointment.',2,'Multiple Choice','CEM','What do these physical reactions suggest?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_19.id,o.t,o.c,o.d FROM q4_19,(VALUES
('Relieved',false,1),('Disappointed and dejected',true,2),('Excited for tomorrow',false,3),('Bored',false,4)
) o(t,c,d);

WITH q4_20 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Read: ''Grandma''''s eyes lit up when she opened the door and saw all the family gathered inside.'' How does Grandma feel?','Eyes lighting up shows joy and delight at a pleasant surprise.',1,'Multiple Choice','GL','Eyes lighting up shows what kind of feeling?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_20.id,o.t,o.c,o.d FROM q4_20,(VALUES
('Shocked and scared',false,1),('Overjoyed and delighted',true,2),('Confused and uncertain',false,3),('Tired and emotional',false,4)
) o(t,c,d);

WITH q4_21 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Read: ''Ryan sat alone at lunch, poking his food without eating, not joining in the laughter around him.'' How does Ryan feel?','Not eating and not joining in suggests Ryan feels unhappy or isolated.',2,'Multiple Choice','CEM','What do his actions suggest about how he feels?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_21.id,o.t,o.c,o.d FROM q4_21,(VALUES
('Happy and relaxed',false,1),('Lonely and unhappy',true,2),('Too full to eat',false,3),('Excited about something',false,4)
) o(t,c,d);

WITH q4_22 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Read: ''Her face went red and she could not look anyone in the eye after making the mistake in front of the class.'' How does she feel?','Going red and avoiding eye contact are classic signs of embarrassment.',1,'Multiple Choice','GL','Going red and avoiding eye contact suggest what emotion?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_22.id,o.t,o.c,o.d FROM q4_22,(VALUES
('Angry',false,1),('Embarrassed',true,2),('Sad',false,3),('Excited',false,4)
) o(t,c,d);

WITH q4_23 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (4,'Read: ''The explorer stood at the top of the mountain, arms spread wide, laughing into the wind.'' How does the explorer feel?','Spreading arms wide and laughing suggests triumph and exhilaration.',2,'Multiple Choice','CEM','What does this triumphant pose suggest?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q4_23.id,o.t,o.c,o.d FROM q4_23,(VALUES
('Tired after the climb',false,1),('Triumphant and exhilarated',true,2),('Frightened by the height',false,3),('Cold from the wind',false,4)
) o(t,c,d);

WITH q5_24 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''Neon signs reflected in puddles. Taxis honked and crowds rushed past with umbrellas raised.'' Where is this set?','Neon signs, taxis, crowds and umbrellas describe a busy, rainy city.',1,'Multiple Choice','GL','What type of place has neon signs and taxis?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_24.id,o.t,o.c,o.d FROM q5_24,(VALUES
('A quiet village',false,1),('A busy city at night in the rain',true,2),('A beach resort',false,3),('An airport',false,4)
) o(t,c,d);

WITH q5_25 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''Rows of desks faced a whiteboard. Colourful displays covered the walls and the smell of pencils filled the air.'' Where is this set?','Desks, whiteboard, displays and pencils all describe a classroom.',1,'Multiple Choice','CEM','What place has desks, a whiteboard and pencil displays?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_25.id,o.t,o.c,o.d FROM q5_25,(VALUES
('A library',false,1),('A classroom',true,2),('An office',false,3),('A museum',false,4)
) o(t,c,d);

WITH q5_26 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''The trees here were ancient and towering. Sunlight filtered through the canopy and a deer watched silently from the shadows.'' Where is this set?','Ancient trees, canopy, sunlight and deer describe a forest.',1,'Multiple Choice','GL','What natural place has ancient trees and deer?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_26.id,o.t,o.c,o.d FROM q5_26,(VALUES
('A park',false,1),('A forest',true,2),('A garden',false,3),('A farm',false,4)
) o(t,c,d);

WITH q5_27 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''The waiting room was white and sterile. The smell of disinfectant lingered and nurses moved briskly between curtained bays.'' Where is this set?','White walls, disinfectant, nurses and curtained bays describe a hospital.',1,'Multiple Choice','CEM','Where would you find nurses and disinfectant smells?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_27.id,o.t,o.c,o.d FROM q5_27,(VALUES
('A supermarket',false,1),('A hospital',true,2),('A school canteen',false,3),('A hotel',false,4)
) o(t,c,d);

WITH q5_28 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''He queued at the checkout, basket in hand. The freezer aisles had fogged his glasses and the trolleys rattled past.'' Where is this set?','Checkout, basket, freezer aisles and trolleys describe a supermarket.',1,'Multiple Choice','GL','What shop has checkouts, aisles and trolleys?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_28.id,o.t,o.c,o.d FROM q5_28,(VALUES
('A market stall',false,1),('A supermarket',true,2),('A pharmacy',false,3),('A warehouse',false,4)
) o(t,c,d);

WITH q5_29 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''Flags fluttered at the start line. Runners stretched and trainers barked instructions through megaphones.'' What type of event is this?','Start line, runners, trainers and megaphones all describe a running race or athletics event.',2,'Multiple Choice','CEM','What event has a start line and runners?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_29.id,o.t,o.c,o.d FROM q5_29,(VALUES
('A football match',false,1),('A running race or athletics event',true,2),('A cycling competition',false,3),('A school sports day assembly',false,4)
) o(t,c,d);

WITH q5_30 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (5,'Read: ''Snow settled on the rooftops. The market stalls glowed with fairy lights and the smell of mulled wine drifted through the cold air.'' When and where is this set?','Snow, fairy lights and mulled wine describe a Christmas market in winter.',2,'Multiple Choice','GL','What season and event fits all these details?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q5_30.id,o.t,o.c,o.d FROM q5_30,(VALUES
('A summer fair',false,1),('A Christmas market in winter',true,2),('A Halloween night',false,3),('An autumn harvest festival',false,4)
) o(t,c,d);

WITH q6_31 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'Zara refused to stop studying even when her friends called her to play. Why is Zara most likely doing this?','Refusing to stop studying when friends call shows a strong motivation to do well.',2,'Multiple Choice','GL','What does refusing to take a break show about Zara''s priorities?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_31.id,o.t,o.c,o.d FROM q6_31,(VALUES
('She does not like her friends',false,1),('She is highly motivated to succeed',true,2),('She has nothing else to do',false,3),('She finds studying easy and fun',false,4)
) o(t,c,d);

WITH q6_32 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'Ben saved every penny of his pocket money for months instead of spending it on sweets. What motivates Ben?','Saving money consistently shows he has a specific goal he wants to achieve.',2,'Multiple Choice','CEM','What does saving money instead of spending it show?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_32.id,o.t,o.c,o.d FROM q6_32,(VALUES
('He does not like sweets',false,1),('He has a goal he is saving towards',true,2),('He is given too much pocket money',false,3),('He wants to impress his parents',false,4)
) o(t,c,d);

WITH q6_33 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'Every evening after school, Priya practised her violin even when she was tired. What does this show about Priya?','Practising when tired shows great dedication and commitment.',2,'Multiple Choice','GL','Why would someone practise when tired?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_33.id,o.t,o.c,o.d FROM q6_33,(VALUES
('She has to practise or she gets into trouble',false,1),('She is deeply committed to improving',true,2),('She finds violin easy to play',false,3),('She has no other hobbies',false,4)
) o(t,c,d);

WITH q6_34 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'Despite being afraid of heights, Leo volunteered to climb the rope first. What motivated Leo?','Volunteering despite fear shows bravery and desire to overcome challenges.',3,'Multiple Choice','CEM','Why would someone volunteer to do something they fear?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_34.id,o.t,o.c,o.d FROM q6_34,(VALUES
('He forgot he was afraid',false,1),('He wanted to show courage and overcome his fear',true,2),('He thought it would be easy',false,3),('He wanted to impress the teacher',false,4)
) o(t,c,d);

WITH q6_35 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'Mia spent her Saturday at the animal shelter instead of going to the cinema. What does this tell us about Mia?','Choosing to help animals over entertainment shows she cares about animals.',1,'Multiple Choice','GL','What do Mia''s choices tell us about what matters to her?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_35.id,o.t,o.c,o.d FROM q6_35,(VALUES
('She does not like cinema',false,1),('She cares deeply about helping animals',true,2),('She had no money for the cinema',false,3),('Her parents made her go',false,4)
) o(t,c,d);

WITH q6_36 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'Jack kept entering the writing competition even after losing three times. What motivates Jack?','Entering repeatedly after losing shows resilience and determination.',2,'Multiple Choice','CEM','What does entering again after losing show?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_36.id,o.t,o.c,o.d FROM q6_36,(VALUES
('He enjoys competitions',false,1),('He is determined and resilient',true,2),('He forgets he has lost before',false,3),('He wants a prize',false,4)
) o(t,c,d);

WITH q6_37 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (6,'A character gives all her lunch to a classmate who forgot theirs. What does this reveal about her character?','Giving away your own food shows kindness and selflessness.',1,'Multiple Choice','GL','What kind of person gives away their own food?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q6_37.id,o.t,o.c,o.d FROM q6_37,(VALUES
('She was not hungry',false,1),('She is kind and selfless',true,2),('She dislikes her lunch',false,3),('She wanted to make a friend',false,4)
) o(t,c,d);

WITH q8_38 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'In a story, one character is described in detail in every chapter and faces the main problem. This character is most likely the ___?','The main character is the one the story follows throughout and who faces the central problem.',1,'Multiple Choice','GL','Who does the story follow most closely?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_38.id,o.t,o.c,o.d FROM q8_38,(VALUES
('Villain',false,1),('Main character / protagonist',true,2),('Minor character',false,3),('Narrator',false,4)
) o(t,c,d);

WITH q8_39 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'Which clue BEST shows that a character is the protagonist?','The protagonist drives the story forward by facing and solving the main problem.',2,'Multiple Choice','CEM','The protagonist is who the story is really about.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_39.id,o.t,o.c,o.d FROM q8_39,(VALUES
('They appear in the first chapter only',false,1),('They face and try to solve the central problem',true,2),('They always win in the end',false,3),('They have the most dialogue',false,4)
) o(t,c,d);

WITH q8_40 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'In a story, Anna leaves home to find her missing brother. What role does Anna play?','Anna drives the plot — she has a goal and takes action, making her the protagonist.',1,'Multiple Choice','GL','Who has a goal and drives the story forward?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_40.id,o.t,o.c,o.d FROM q8_40,(VALUES
('Antagonist',false,1),('Supporting character',false,2),('Protagonist',true,3),('Narrator',false,4)
) o(t,c,d);

WITH q8_41 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'A character who creates obstacles for the main character is called the ___?','The antagonist is the character who opposes the protagonist.',2,'Multiple Choice','CEM','This character works against the main character.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_41.id,o.t,o.c,o.d FROM q8_41,(VALUES
('Protagonist',false,1),('Antagonist',true,2),('Minor character',false,3),('Narrator',false,4)
) o(t,c,d);

WITH q8_42 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'How is a main character usually introduced in a story?','Main characters are usually introduced early with detailed description to help the reader connect with them.',2,'Multiple Choice','GL','How does an author make readers care about a character?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_42.id,o.t,o.c,o.d FROM q8_42,(VALUES
('Briefly mentioned at the end',false,1),('Introduced early with detailed description',true,2),('Never described physically',false,3),('Mentioned only in dialogue',false,4)
) o(t,c,d);

WITH q8_43 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'A main character who changes or grows during a story is called a ___ character.','A dynamic character develops or changes — unlike a static character who stays the same.',3,'Multiple Choice','CEM','What word describes something that changes?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_43.id,o.t,o.c,o.d FROM q8_43,(VALUES
('Static',false,1),('Dynamic',true,2),('Minor',false,3),('Flat',false,4)
) o(t,c,d);

WITH q8_44 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (8,'Which sentence is MOST likely to introduce a main character?','Detailed physical and personality description at the opening marks someone as a main character.',2,'Multiple Choice','GL','Main characters are usually introduced with rich detail.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q8_44.id,o.t,o.c,o.d FROM q8_44,(VALUES
('A man walked past in the background.',false,1),('Twelve-year-old Ellie had always believed the old lighthouse hid a secret.',true,2),('The sun set over the horizon.',false,3),('Some people were sitting in the park.',false,4)
) o(t,c,d);

WITH q9_45 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'An author writes a funny story about a talking cat. What is their main purpose?','A funny story about a talking animal is designed to entertain the reader.',1,'Multiple Choice','GL','Is the author trying to make the reader laugh or learn?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_45.id,o.t,o.c,o.d FROM q9_45,(VALUES
('To persuade',false,1),('To entertain',true,2),('To inform',false,3),('To warn',false,4)
) o(t,c,d);

WITH q9_46 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'A leaflet lists the opening times, prices and activities at a museum. What is the author''s purpose?','Factual information about a venue is designed to inform readers.',1,'Multiple Choice','CEM','Is the author telling a story or giving facts?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_46.id,o.t,o.c,o.d FROM q9_46,(VALUES
('To entertain',false,1),('To inform',true,2),('To persuade',false,3),('To express feelings',false,4)
) o(t,c,d);

WITH q9_47 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'An article ends with: ''Sign the petition today — our parks need YOUR support!'' What is the author''s purpose?','Calling readers to take action shows the purpose is to persuade.',2,'Multiple Choice','GL','What does asking readers to sign a petition show?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_47.id,o.t,o.c,o.d FROM q9_47,(VALUES
('To entertain',false,1),('To persuade readers to take action',true,2),('To describe a park',false,3),('To explain what a petition is',false,4)
) o(t,c,d);

WITH q9_48 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'A poem uses vivid imagery to describe a rainy morning. What is the author''s likely purpose?','Poetry with vivid imagery is usually written to express feelings or create a mood.',2,'Multiple Choice','CEM','Why would a poet use vivid images?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_48.id,o.t,o.c,o.d FROM q9_48,(VALUES
('To inform about weather',false,1),('To express feelings and create atmosphere',true,2),('To persuade readers to like rain',false,3),('To teach about poetry techniques',false,4)
) o(t,c,d);

WITH q9_49 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'A newspaper article presents both sides of a debate about building a new road. What is the main purpose?','Presenting both sides shows the aim is to inform readers of different viewpoints.',3,'Multiple Choice','GL','Does the article take a side or present both views?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_49.id,o.t,o.c,o.d FROM q9_49,(VALUES
('To entertain with a story',false,1),('To inform readers of different viewpoints',true,2),('To persuade readers to oppose the road',false,3),('To describe the road in detail',false,4)
) o(t,c,d);

WITH q9_50 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'A charity website shows images of hungry children and asks for donations. What is the main purpose?','Using emotional images and asking for donations is designed to persuade readers to give.',2,'Multiple Choice','CEM','What does asking for donations tell you about the purpose?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_50.id,o.t,o.c,o.d FROM q9_50,(VALUES
('To entertain',false,1),('To persuade readers to donate',true,2),('To inform about charity work',false,3),('To describe poverty',false,4)
) o(t,c,d);

WITH q9_51 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (9,'Which of these would most likely have the purpose of INSTRUCTING?','A recipe tells the reader how to do something step by step — its purpose is to instruct.',1,'Multiple Choice','GL','Which type of text tells you how to do something?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q9_51.id,o.t,o.c,o.d FROM q9_51,(VALUES
('A fairy tale',false,1),('A recipe',true,2),('A poem',false,3),('A newspaper story',false,4)
) o(t,c,d);

WITH q10_52 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (10,'What does the idiom ''hit the nail on the head'' mean?','To hit the nail on the head means to say or do exactly the right thing.',2,'Multiple Choice','GL','Think about being exactly right.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q10_52.id,o.t,o.c,o.d FROM q10_52,(VALUES
('To hammer something',false,1),('To say or do exactly the right thing',true,2),('To hurt yourself',false,3),('To make a mistake',false,4)
) o(t,c,d);

WITH q10_53 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (10,'What does ''spill the beans'' mean?','To spill the beans means to reveal a secret accidentally or intentionally.',1,'Multiple Choice','GL','It has nothing to do with actual beans!','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q10_53.id,o.t,o.c,o.d FROM q10_53,(VALUES
('To make a mess',false,1),('To reveal a secret',true,2),('To cook a meal',false,3),('To drop something',false,4)
) o(t,c,d);

WITH q10_54 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (10,'What does ''a piece of cake'' mean?','A piece of cake means something that is very easy.',1,'Multiple Choice','CEM','This phrase does not involve actual cake.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q10_54.id,o.t,o.c,o.d FROM q10_54,(VALUES
('A delicious dessert',false,1),('Something very easy',true,2),('A celebration',false,3),('A small task',false,4)
) o(t,c,d);

WITH q10_55 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (10,'What does ''once in a blue moon'' mean?','Once in a blue moon means something happens very rarely.',2,'Multiple Choice','CEM','Blue moons are very rare events.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q10_55.id,o.t,o.c,o.d FROM q10_55,(VALUES
('During a full moon',false,1),('Very rarely',true,2),('Once a month',false,3),('When it is cold outside',false,4)
) o(t,c,d);

WITH q10_56 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (10,'What does ''feeling under the weather'' mean?','This idiom means feeling ill or unwell.',1,'Multiple Choice','GL','It is not actually about weather!','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q10_56.id,o.t,o.c,o.d FROM q10_56,(VALUES
('Standing outside in rain',false,1),('Feeling ill',true,2),('Being cold',false,3),('Watching storms',false,4)
) o(t,c,d);

WITH q14_57 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (14,'Which sentence uses the word ''SPRING'' to mean a season?','Spring as a season means the time after winter when flowers grow.',1,'Multiple Choice','GL','Spring can mean a season, a jump, or a coiled metal object.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q14_57.id,o.t,o.c,o.d FROM q14_57,(VALUES
('The spring in the sofa broke.',false,1),('The fox will spring over the fence.',false,2),('The flowers bloom every spring.',true,3),('She felt the spring in her step.',false,4)
) o(t,c,d);

WITH q14_58 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (14,'The word FINE has many meanings. Which sentence uses FINE to mean a penalty?','A fine as a penalty is money paid as punishment.',2,'Multiple Choice','CEM','Fine can mean good, thin, or a money penalty.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q14_58.id,o.t,o.c,o.d FROM q14_58,(VALUES
('The weather is fine today.',false,1),('She drew a fine line.',false,2),('He received a fine for speeding.',true,3),('That is a fine idea.',false,4)
) o(t,c,d);

WITH q14_59 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (14,'Which sentence uses CROSS to mean angry?','Cross meaning angry is a common informal use.',2,'Multiple Choice','GL','Cross can mean angry, a shape (+), or to go over something.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q14_59.id,o.t,o.c,o.d FROM q14_59,(VALUES
('She crossed the road carefully.',false,1),('Draw a cross in the box.',false,2),('He was very cross when he lost.',true,3),('The paths cross at the bridge.',false,4)
) o(t,c,d);

WITH q14_60 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (14,'The word POOL can mean a swimming pool or a shared collection. Which sentence uses POOL to mean a shared collection?','A car pool means sharing cars — pool here means a shared resource.',3,'Multiple Choice','CEM','Pool can mean a body of water or a shared group.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q14_60.id,o.t,o.c,o.d FROM q14_60,(VALUES
('They swam in the pool.',false,1),('The pool was heated.',false,2),('They shared a car pool.',true,3),('The pool was very deep.',false,4)
) o(t,c,d);

WITH q14_61 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (14,'Which sentence uses SHARP to mean a musical note that is slightly higher?','In music, a sharp raises a note by a semitone.',3,'Multiple Choice','GL','Sharp can mean pointed, intelligent, or a musical term.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q14_61.id,o.t,o.c,o.d FROM q14_61,(VALUES
('The knife is very sharp.',false,1),('She gave a sharp reply.',false,2),('Play that note as a sharp.',true,3),('He is a sharp student.',false,4)
) o(t,c,d);

WITH q14_62 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (14,'Which sentence uses the word WELL to mean in good health?','Well meaning in good health is one of its common meanings.',1,'Multiple Choice','CEM','Well can mean a water source, properly, or healthy.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q14_62.id,o.t,o.c,o.d FROM q14_62,(VALUES
('Draw water from the well.',false,1),('She did the work well.',false,2),('I hope you feel well soon.',true,3),('Well, that is surprising!',false,4)
) o(t,c,d);

WITH q19_71 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of CHILD?','The irregular plural of child is children.',1,'Multiple Choice','GL','This is an irregular plural.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_71.id,o.t,o.c,o.d FROM q19_71,(VALUES
('Childs',false,1),('Childen',false,2),('Children',true,3),('Childrens',false,4)
) o(t,c,d);

WITH q19_72 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of LEAF?','Leaf changes the f to v and adds -es: leaves.',1,'Multiple Choice','CEM','Words ending in -f often change to -ves.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_72.id,o.t,o.c,o.d FROM q19_72,(VALUES
('Leafs',false,1),('Leaves',true,2),('Leafs',false,3),('Leafes',false,4)
) o(t,c,d);

WITH q19_73 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of TOMATO?','Tomato adds -es to make tomatoes.',1,'Multiple Choice','GL','Some words ending in -o add -es.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_73.id,o.t,o.c,o.d FROM q19_73,(VALUES
('Tomatos',false,1),('Tomatoes',true,2),('Tomatoe',false,3),('Tomato''s',false,4)
) o(t,c,d);

WITH q19_74 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of MOUSE?','Mouse has the irregular plural mice.',1,'Multiple Choice','CEM','This is an irregular plural.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_74.id,o.t,o.c,o.d FROM q19_74,(VALUES
('Mouses',false,1),('Moose',false,2),('Mice',true,3),('Mouse''s',false,4)
) o(t,c,d);

WITH q19_75 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of KNIFE?','Knife changes the f to v: knives.',2,'Multiple Choice','GL','This follows the f to -ves pattern.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_75.id,o.t,o.c,o.d FROM q19_75,(VALUES
('Knifes',false,1),('Knives',true,2),('Knife''s',false,3),('Kniefs',false,4)
) o(t,c,d);

WITH q19_76 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of CACTUS?','The Latin-origin plural of cactus is cacti.',3,'Multiple Choice','CEM','This is a Latin origin word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_76.id,o.t,o.c,o.d FROM q19_76,(VALUES
('Cactuses',false,1),('Cactuss',false,2),('Cacti',true,3),('Cactus''s',false,4)
) o(t,c,d);

WITH q19_77 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'Which sentence uses the correct plural?','Geese is the correct irregular plural of goose.',2,'Multiple Choice','GL','Find the correctly pluralised sentence.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_77.id,o.t,o.c,o.d FROM q19_77,(VALUES
('The gooses flew south.',false,1),('The geese flew south.',true,2),('The goose flew south together.',false,3),('The gooses flew souths.',false,4)
) o(t,c,d);

WITH q19_78 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (19,'What is the plural of SHEEP?','Sheep is an invariant noun — its plural form is the same as the singular.',1,'Multiple Choice','CEM','Some nouns do not change in plural form.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q19_78.id,o.t,o.c,o.d FROM q19_78,(VALUES
('Sheeps',false,1),('Sheepes',false,2),('Sheepen',false,3),('Sheep',true,4)
) o(t,c,d);

WITH q20_79 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (20,'Choose the correct form: ''The cat ___ on the mat.''','Cat is singular so uses the singular verb sits.',1,'Multiple Choice','GL','Is the subject singular or plural?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q20_79.id,o.t,o.c,o.d FROM q20_79,(VALUES
('sit',false,1),('sits',true,2),('sitting',false,3),('are sitting',false,4)
) o(t,c,d);

WITH q20_80 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (20,'Choose the correct form: ''The children ___ playing in the park.''','Children is plural so uses the plural verb are.',1,'Multiple Choice','CEM','Children is a plural noun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q20_80.id,o.t,o.c,o.d FROM q20_80,(VALUES
('is',false,1),('was',false,2),('are',true,3),('am',false,4)
) o(t,c,d);

WITH q20_81 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (20,'Which sentence has correct subject-verb agreement?','Nobody is singular so takes a singular verb.',3,'Multiple Choice','GL','Nobody is treated as singular in English.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q20_81.id,o.t,o.c,o.d FROM q20_81,(VALUES
('Nobody are allowed in.',false,1),('Nobody were there.',false,2),('Nobody is allowed in.',true,3),('Nobody were coming.',false,4)
) o(t,c,d);

WITH q20_82 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (20,'Choose the correct form: ''Either the teacher or the students ___ to blame.''','With either/or, the verb agrees with the nearest subject — students (plural) takes are.',3,'Multiple Choice','CEM','With either/or, match the verb to the nearest subject.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q20_82.id,o.t,o.c,o.d FROM q20_82,(VALUES
('is',false,1),('was',false,2),('are',true,3),('am',false,4)
) o(t,c,d);

WITH q20_83 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (20,'Choose the correct form: ''A pack of wolves ___ howling at the moon.''','Pack is a collective noun treated as singular — takes is/was.',2,'Multiple Choice','GL','Collective nouns like pack take singular verbs.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q20_83.id,o.t,o.c,o.d FROM q20_83,(VALUES
('are',false,1),('is',true,2),('were',false,3),('have',false,4)
) o(t,c,d);

WITH q20_84 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (20,'Which sentence is correct?','The team plays is correct — team is singular collective noun.',2,'Multiple Choice','CEM','Choose the sentence with matching subject and verb.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q20_84.id,o.t,o.c,o.d FROM q20_84,(VALUES
('The team play well today.',false,1),('The team plays well today.',true,2),('The team playing well today.',false,3),('The team are plays well today.',false,4)
) o(t,c,d);

WITH q21_85 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (21,'Which sentence is in the PAST PERFECT tense?','Had finished is past perfect: had + past participle.',3,'Multiple Choice','GL','Past perfect = had + past participle.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q21_85.id,o.t,o.c,o.d FROM q21_85,(VALUES
('She is finishing her lunch.',false,1),('She finishes her lunch.',false,2),('She had finished her lunch.',true,3),('She will finish her lunch.',false,4)
) o(t,c,d);

WITH q21_86 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (21,'Change to future tense: ''He walks to school.''','He will walk — using will creates the future tense.',1,'Multiple Choice','CEM','Future tense uses will or shall.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q21_86.id,o.t,o.c,o.d FROM q21_86,(VALUES
('He walked to school.',false,1),('He is walking to school.',false,2),('He will walk to school.',true,3),('He has walked to school.',false,4)
) o(t,c,d);

WITH q21_87 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (21,'Which sentence uses the PRESENT CONTINUOUS tense?','Is running uses is + -ing form which is present continuous.',1,'Multiple Choice','GL','Present continuous = is/are + verb-ing.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q21_87.id,o.t,o.c,o.d FROM q21_87,(VALUES
('She ran quickly.',false,1),('She is running quickly.',true,2),('She runs quickly.',false,3),('She has run quickly.',false,4)
) o(t,c,d);

WITH q21_88 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (21,'What tense is used in: ''By tomorrow, she will have finished the book.''','Will have finished is the future perfect tense.',3,'Multiple Choice','CEM','This tense describes something completed before a future point.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q21_88.id,o.t,o.c,o.d FROM q21_88,(VALUES
('Future simple',false,1),('Future continuous',false,2),('Future perfect',true,3),('Present perfect',false,4)
) o(t,c,d);

WITH q21_89 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (21,'Which verb form correctly completes: ''Yesterday, they ___ football all afternoon.''','Played is simple past — used for completed past actions.',1,'Multiple Choice','GL','Yesterday tells you this is past tense.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q21_89.id,o.t,o.c,o.d FROM q21_89,(VALUES
('play',false,1),('playing',false,2),('played',true,3),('are playing',false,4)
) o(t,c,d);

WITH q22_90 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (22,'Which sentence is in the PASSIVE voice?','The window was broken by someone — the subject (window) receives the action.',2,'Multiple Choice','GL','In passive voice, the subject receives the action.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q22_90.id,o.t,o.c,o.d FROM q22_90,(VALUES
('The boy broke the window.',false,1),('The window was broken by the boy.',true,2),('The boy is breaking the window.',false,3),('The boy will break the window.',false,4)
) o(t,c,d);

WITH q22_91 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (22,'Rewrite in PASSIVE voice: ''The chef prepared the meal.''','The meal was prepared by the chef — object becomes subject.',2,'Multiple Choice','CEM','Swap who does and who receives the action.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q22_91.id,o.t,o.c,o.d FROM q22_91,(VALUES
('The chef was preparing the meal.',false,1),('The meal was prepared by the chef.',true,2),('The chef had prepared the meal.',false,3),('The meal prepared the chef.',false,4)
) o(t,c,d);

WITH q22_92 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (22,'Which sentence is in the ACTIVE voice?','The dog chased the cat — the subject (dog) performs the action.',1,'Multiple Choice','GL','In active voice, the subject performs the action.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q22_92.id,o.t,o.c,o.d FROM q22_92,(VALUES
('The cat was chased by the dog.',false,1),('The dog chased the cat.',true,2),('The cat was being chased.',false,3),('A chase was begun by the dog.',false,4)
) o(t,c,d);

WITH q22_93 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (22,'Why might a writer choose passive voice?','Passive voice is used to focus on what happened rather than who did it.',3,'Multiple Choice','CEM','Think about when the doer of the action is less important.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q22_93.id,o.t,o.c,o.d FROM q22_93,(VALUES
('To make a sentence shorter',false,1),('To focus on what happened rather than who did it',true,2),('To make sentences easier to read',false,3),('To avoid using verbs',false,4)
) o(t,c,d);

WITH q22_94 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (22,'Change to active voice: ''The book was written by J.K. Rowling.''','J.K. Rowling wrote the book — subject performs the action.',2,'Multiple Choice','GL','In active voice, the person doing the action comes first.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q22_94.id,o.t,o.c,o.d FROM q22_94,(VALUES
('The book was being written.',false,1),('J.K. Rowling wrote the book.',true,2),('The book had been written.',false,3),('Written by J.K. Rowling, the book was.',false,4)
) o(t,c,d);

WITH q23_95 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (23,'Which word is an adjective in: ''The enormous whale surfaced slowly.''','Enormous describes the whale — it is the adjective.',1,'Multiple Choice','GL','An adjective describes a noun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q23_95.id,o.t,o.c,o.d FROM q23_95,(VALUES
('whale',false,1),('surfaced',false,2),('enormous',true,3),('slowly',false,4)
) o(t,c,d);

WITH q23_96 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (23,'Which is the correct comparative adjective for GOOD?','The comparative of good is better — not more good.',2,'Multiple Choice','CEM','Good is an irregular adjective.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q23_96.id,o.t,o.c,o.d FROM q23_96,(VALUES
('More good',false,1),('Gooder',false,2),('Better',true,3),('Goodest',false,4)
) o(t,c,d);

WITH q23_97 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (23,'Which sentence uses an adjective correctly?','Delicious describes the cake — it is used correctly as an adjective.',1,'Multiple Choice','GL','An adjective must describe a noun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q23_97.id,o.t,o.c,o.d FROM q23_97,(VALUES
('She ran quick.',false,1),('The cake was delicious.',true,2),('He spoke loud.',false,3),('They walked careful.',false,4)
) o(t,c,d);

WITH q23_98 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (23,'What is the superlative form of TALL?','The superlative of tall is tallest — tallest of all.',1,'Multiple Choice','CEM','Superlative = most/least or -est.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q23_98.id,o.t,o.c,o.d FROM q23_98,(VALUES
('More tall',false,1),('Taller',false,2),('Most tall',false,3),('Tallest',true,4)
) o(t,c,d);

WITH q23_99 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (23,'Which word is a COMPARATIVE adjective?','Faster is comparative — it compares two things.',2,'Multiple Choice','GL','Comparative adjectives compare two things.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q23_99.id,o.t,o.c,o.d FROM q23_99,(VALUES
('Fast',false,1),('Fastest',false,2),('Faster',true,3),('Very fast',false,4)
) o(t,c,d);

WITH q23_100 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (23,'Which sentence uses the adjective correctly?','Colourful is an adjective correctly describing the painting.',1,'Multiple Choice','CEM','Adjectives go before or after the noun they describe.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q23_100.id,o.t,o.c,o.d FROM q23_100,(VALUES
('The colourful painted well.',false,1),('She ran colourful.',false,2),('The painting was colourful.',true,3),('Colourful the flowers grew.',false,4)
) o(t,c,d);

WITH q26_101 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'Choose the correct article: ''___ honest man stood up.''','An is used before words with a vowel sound. Honest starts with a silent h — it sounds like ''onest''.',2,'Multiple Choice','GL','The article before ''honest'' depends on the sound.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_101.id,o.t,o.c,o.d FROM q26_101,(VALUES
('A',false,1),('An',true,2),('The',false,3),('No article needed',false,4)
) o(t,c,d);

WITH q26_102 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'Choose the correct article: ''She plays ___ piano every day.''','The definite article the is always used with musical instruments.',1,'Multiple Choice','CEM','Musical instruments always use the definite article.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_102.id,o.t,o.c,o.d FROM q26_102,(VALUES
('a',false,1),('an',false,2),('the',true,3),('no article',false,4)
) o(t,c,d);

WITH q26_103 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'Which sentence uses the indefinite article correctly?','A university — university starts with a ''you'' sound, so a not an.',3,'Multiple Choice','GL','Indefinite article depends on the first SOUND not letter.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_103.id,o.t,o.c,o.d FROM q26_103,(VALUES
('She is an university student.',false,1),('She is a university student.',true,2),('She is the university student.',false,3),('She is university student.',false,4)
) o(t,c,d);

WITH q26_104 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'Choose the correct article: ''___ Eiffel Tower is in Paris.''','The is used with unique, specific landmarks.',1,'Multiple Choice','CEM','Specific, unique places use the definite article.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_104.id,o.t,o.c,o.d FROM q26_104,(VALUES
('A',false,1),('An',false,2),('The',true,3),('No article',false,4)
) o(t,c,d);

WITH q26_105 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'Which sentence uses an article INCORRECTLY?','School, work, home and bed — these places do not take an article in common usage.',2,'Multiple Choice','GL','Some nouns don''t use articles in set phrases.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_105.id,o.t,o.c,o.d FROM q26_105,(VALUES
('She went to school.',false,1),('He went to the work.',true,2),('They went to bed.',false,3),('I went home.',false,4)
) o(t,c,d);

WITH q26_106 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'''I saw ___ old man and ___ young woman.'' Fill in the correct articles.','Both need ''an'' for old (vowel sound) and ''a'' for young (consonant sound).',2,'Multiple Choice','CEM','Choose based on the first sound of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_106.id,o.t,o.c,o.d FROM q26_106,(VALUES
('a, a',false,1),('an, a',true,2),('a, an',false,3),('an, an',false,4)
) o(t,c,d);

WITH q26_107 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (26,'When do we use the DEFINITE article THE?','The is used when referring to a specific, known noun.',2,'Multiple Choice','GL','The definite article points to a specific thing.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q26_107.id,o.t,o.c,o.d FROM q26_107,(VALUES
('Before any noun',false,1),('Before a specific, known noun',true,2),('Before vowel sounds only',false,3),('Before plural nouns only',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (27,'How many vowels are in the word BEAUTIFUL?','B-E-A-U-T-I-F-U-L has 5 vowels: E, A, U, I, U.',2,'Numerical','GL','Count every a, e, i, o, u in the word.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (27,'How many vowels are in the word EXTRAORDINARY?','E-X-T-R-A-O-R-D-I-N-A-R-Y has 6 vowels: E, A, O, I, A.',3,'Numerical','CEM','Count every a, e, i, o, u carefully.','Batch 4');

WITH q27_108 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (27,'Which of these words contains all five vowels?','Houseplant contains h-o-u-s-e-p-l-a-n-t — has o, u, e, a but not all five. Education has E-d-u-c-a-t-i-o-n — e, u, a, i, o — all five.',3,'Multiple Choice','GL','Which word contains a, e, i, o AND u?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q27_108.id,o.t,o.c,o.d FROM q27_108,(VALUES
('Dog',false,1),('Education',true,2),('Bright',false,3),('Lamp',false,4)
) o(t,c,d);

WITH q27_109 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (27,'Which word starts with a vowel sound?','Hour starts with a silent h — the first sound is the vowel ''ow''.',3,'Multiple Choice','CEM','A vowel SOUND may come from a letter that isn''t a vowel.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q27_109.id,o.t,o.c,o.d FROM q27_109,(VALUES
('Uniform',false,1),('European',false,2),('Hour',true,3),('University',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (27,'How many vowels are in the word RHYTHM?','Rhythm — R-H-Y-T-H-M. Y is not a standard vowel here. There are 0 traditional vowels.',3,'Numerical','GL','Count only a, e, i, o, u.','Batch 4');

WITH q27_110 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (27,'Which list shows ALL the vowels in the English alphabet?','The five vowels are A, E, I, O, U.',1,'Multiple Choice','GL','There are 5 standard vowels in English.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q27_110.id,o.t,o.c,o.d FROM q27_110,(VALUES
('A, B, I, O, U',false,1),('A, E, I, O, U',true,2),('A, E, I, O, U, Y',false,3),('E, I, O, U',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (27,'How many vowels are in the word COMMUNICATION?','C-O-M-M-U-N-I-C-A-T-I-O-N has 6 vowels: O, U, I, A, I, O.',3,'Numerical','CEM','Count each a, e, i, o, u including repeated ones.','Batch 4');

WITH q27_111 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (27,'A word with no vowels is very rare in English. Which of these has the fewest vowels?','Rhythm has no standard vowels — just y which is sometimes considered a vowel.',3,'Multiple Choice','GL','Count the a, e, i, o, u in each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q27_111.id,o.t,o.c,o.d FROM q27_111,(VALUES
('apple',false,1),('rhythm',true,2),('blue',false,3),('free',false,4)
) o(t,c,d);

WITH q28_112 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'Identify the ADVERB in: ''She smiled warmly at the audience.''','Warmly describes how she smiled — it is the adverb.',1,'Multiple Choice','GL','An adverb describes a verb.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_112.id,o.t,o.c,o.d FROM q28_112,(VALUES
('She',false,1),('smiled',false,2),('warmly',true,3),('audience',false,4)
) o(t,c,d);

WITH q28_113 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'Which word is an adverb in: ''The dog barked loudly outside.''','Outside tells us where the barking happened — it is an adverb of place.',2,'Multiple Choice','CEM','Adverbs can describe where, when, or how.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_113.id,o.t,o.c,o.d FROM q28_113,(VALUES
('dog',false,1),('barked',false,2),('loudly',false,3),('outside',true,4)
) o(t,c,d);

WITH q28_114 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'What type of adverb is YESTERDAY in ''Yesterday, she left early''?','Yesterday tells us when — it is an adverb of time.',1,'Multiple Choice','GL','Adverbs of time tell us when.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_114.id,o.t,o.c,o.d FROM q28_114,(VALUES
('Manner',false,1),('Place',false,2),('Time',true,3),('Degree',false,4)
) o(t,c,d);

WITH q28_115 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'Choose the correct adverb: ''He spoke ___ so everyone could hear.''','Clearly is an adverb of manner — it describes how he spoke.',1,'Multiple Choice','CEM','Which word describes how he spoke?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_115.id,o.t,o.c,o.d FROM q28_115,(VALUES
('clear',false,1),('clearing',false,2),('clearful',false,3),('clearly',true,4)
) o(t,c,d);

WITH q28_116 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'Which sentence uses an adverb INCORRECTLY?','Ran quick is wrong — quick is an adjective. It should be ran quickly.',2,'Multiple Choice','GL','Adverbs modify verbs, not adjectives alone.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_116.id,o.t,o.c,o.d FROM q28_116,(VALUES
('She sang beautifully.',false,1),('He ran quick to the door.',true,2),('They arrived early.',false,3),('She spoke softly.',false,4)
) o(t,c,d);

WITH q28_117 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'What does the adverb ALMOST do in ''She almost won the race''?','Almost modifies the verb won — it is an adverb of degree.',2,'Multiple Choice','CEM','What kind of adverb changes the extent of the verb?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_117.id,o.t,o.c,o.d FROM q28_117,(VALUES
('Describes where she ran',false,1),('Modifies won showing degree',true,2),('Describes when she ran',false,3),('Describes how she ran',false,4)
) o(t,c,d);

WITH q28_118 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'Which of these is an adverb of FREQUENCY?','Always describes how often something happens — it is an adverb of frequency.',2,'Multiple Choice','GL','Frequency adverbs say how often.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_118.id,o.t,o.c,o.d FROM q28_118,(VALUES
('quickly',false,1),('upstairs',false,2),('always',true,3),('very',false,4)
) o(t,c,d);

WITH q28_119 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (28,'Identify the adverb in: ''The baby finally fell asleep.''','Finally tells us when — it is an adverb of time.',1,'Multiple Choice','CEM','Finally tells us about the timing of the action.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q28_119.id,o.t,o.c,o.d FROM q28_119,(VALUES
('baby',false,1),('finally',true,2),('fell',false,3),('asleep',false,4)
) o(t,c,d);

WITH q29_120 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Choose the correct pronoun: ''The doctor called ___ patients one by one.''','His or her is correct — the doctor (singular) needs singular pronoun. Their is acceptable in modern usage.',2,'Multiple Choice','GL','The pronoun must agree in number with the noun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_120.id,o.t,o.c,o.d FROM q29_120,(VALUES
('their',true,1),('our',false,2),('its',false,3),('your',false,4)
) o(t,c,d);

WITH q29_121 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Which sentence has CORRECT pronoun agreement?','The boys finished their homework — their agrees with boys (plural).',1,'Multiple Choice','CEM','Make sure the pronoun matches the noun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_121.id,o.t,o.c,o.d FROM q29_121,(VALUES
('The boys finished his homework.',false,1),('The boys finished its homework.',false,2),('The boys finished their homework.',true,3),('The boys finished our homework.',false,4)
) o(t,c,d);

WITH q29_122 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Choose the correct pronoun: ''Everyone must bring ___ own pen.''','Everyone is singular so needs their (or his/her).',2,'Multiple Choice','GL','Everyone is treated as singular.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_122.id,o.t,o.c,o.d FROM q29_122,(VALUES
('their',true,1),('our',false,2),('its',false,3),('these',false,4)
) o(t,c,d);

WITH q29_123 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Which pronoun correctly replaces ''the dog'' in a sentence?','It is used for animals unless their gender is specified.',1,'Multiple Choice','CEM','Non-human animals usually use it.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_123.id,o.t,o.c,o.d FROM q29_123,(VALUES
('he',false,1),('she',false,2),('it',true,3),('they',false,4)
) o(t,c,d);

WITH q29_124 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Choose the correct form: ''___ and I went to the market.''','She and I is correct — I is the subject pronoun.',2,'Multiple Choice','GL','Remove the other person to test: I went — correct.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_124.id,o.t,o.c,o.d FROM q29_124,(VALUES
('Her and me',false,1),('She and I',true,2),('Her and I',false,3),('She and me',false,4)
) o(t,c,d);

WITH q29_125 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Which sentence uses REFLEXIVE pronouns correctly?','Himself is the correct reflexive pronoun for a male subject.',2,'Multiple Choice','CEM','Reflexive pronouns end in -self or -selves.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_125.id,o.t,o.c,o.d FROM q29_125,(VALUES
('He hurt hisself.',false,1),('He hurt himself.',true,2),('He hurt himselves.',false,3),('He hurt hims.',false,4)
) o(t,c,d);

WITH q29_126 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (29,'Choose the correct pronoun: ''The team celebrated ___ victory.''','Its is correct here — the team is singular collective noun.',2,'Multiple Choice','GL','Team is a collective noun taking singular pronoun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q29_126.id,o.t,o.c,o.d FROM q29_126,(VALUES
('their',false,1),('its',true,2),('our',false,3),('his',false,4)
) o(t,c,d);

WITH q30_127 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Choose the correct preposition: ''She sat ___ the chair.''','On is the correct preposition for sitting on a chair.',1,'Multiple Choice','GL','Which preposition shows where she sat?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_127.id,o.t,o.c,o.d FROM q30_127,(VALUES
('in',false,1),('on',true,2),('at',false,3),('by',false,4)
) o(t,c,d);

WITH q30_128 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Choose the correct preposition: ''The cat hid ___ the sofa.''','Under is the correct preposition for hiding beneath something.',1,'Multiple Choice','CEM','Which preposition means beneath?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_128.id,o.t,o.c,o.d FROM q30_128,(VALUES
('over',false,1),('above',false,2),('under',true,3),('through',false,4)
) o(t,c,d);

WITH q30_129 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'What type of word is BETWEEN in ''She sat between her parents''?','Between shows the relationship between positions — it is a preposition.',2,'Multiple Choice','GL','A preposition shows relationship or position.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_129.id,o.t,o.c,o.d FROM q30_129,(VALUES
('Adjective',false,1),('Conjunction',false,2),('Preposition',true,3),('Adverb',false,4)
) o(t,c,d);

WITH q30_130 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Choose the correct preposition: ''He arrived ___ time for the meeting.''','On time is the correct phrase — on is used with time.',1,'Multiple Choice','CEM','What preposition collocates with time in this phrase?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_130.id,o.t,o.c,o.d FROM q30_130,(VALUES
('at',false,1),('in',false,2),('on',true,3),('by',false,4)
) o(t,c,d);

WITH q30_131 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Which preposition correctly completes: ''She is afraid ___ spiders.''','Afraid of is the correct collocation.',1,'Multiple Choice','GL','This is a fixed prepositional phrase.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_131.id,o.t,o.c,o.d FROM q30_131,(VALUES
('from',false,1),('about',false,2),('of',true,3),('with',false,4)
) o(t,c,d);

WITH q30_132 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Choose the correct preposition: ''The train goes ___ the tunnel.''','Through means from one end to the other — correct for a tunnel.',1,'Multiple Choice','CEM','Which preposition means from one end to the other?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_132.id,o.t,o.c,o.d FROM q30_132,(VALUES
('above',false,1),('over',false,2),('through',true,3),('along',false,4)
) o(t,c,d);

WITH q30_133 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Which sentence uses a preposition INCORRECTLY?','Interested in is correct — interested at is wrong.',2,'Multiple Choice','GL','Check which preposition goes with interested.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_133.id,o.t,o.c,o.d FROM q30_133,(VALUES
('She is good at maths.',false,1),('He is interested at science.',true,2),('They arrived before noon.',false,3),('She sat beside her friend.',false,4)
) o(t,c,d);

WITH q30_134 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (30,'Which preposition shows LOCATION inside something?','In shows something is inside or within a space.',1,'Multiple Choice','CEM','Which preposition means inside?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q30_134.id,o.t,o.c,o.d FROM q30_134,(VALUES
('on',false,1),('at',false,2),('in',true,3),('by',false,4)
) o(t,c,d);

WITH q31_135 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Which of these is an abstract noun?','Happiness is a feeling you cannot touch — it is abstract.',1,'Multiple Choice','GL','Abstract nouns are things you cannot see or touch.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_135.id,o.t,o.c,o.d FROM q31_135,(VALUES
('table',false,1),('happiness',true,2),('dog',false,3),('mountain',false,4)
) o(t,c,d);

WITH q31_136 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Which of these is NOT an abstract noun?','Book is a physical object you can touch — it is a concrete noun.',1,'Multiple Choice','CEM','Concrete nouns can be seen or touched.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_136.id,o.t,o.c,o.d FROM q31_136,(VALUES
('freedom',false,1),('love',false,2),('book',true,3),('courage',false,4)
) o(t,c,d);

WITH q31_137 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Identify the abstract noun in: ''Her kindness inspired the whole class.''','Kindness is a quality you cannot touch — it is abstract.',1,'Multiple Choice','GL','Which word names a quality rather than a physical thing?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_137.id,o.t,o.c,o.d FROM q31_137,(VALUES
('Her',false,1),('kindness',true,2),('inspired',false,3),('class',false,4)
) o(t,c,d);

WITH q31_138 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Which suffix often creates abstract nouns from adjectives?','-ness turns adjectives like kind, dark, sad into abstract nouns: kindness, darkness, sadness.',2,'Multiple Choice','CEM','Which suffix turns kind into kindness?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_138.id,o.t,o.c,o.d FROM q31_138,(VALUES
('-ful',false,1),('-ness',true,2),('-er',false,3),('-ing',false,4)
) o(t,c,d);

WITH q31_139 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Which sentence contains an abstract noun?','Knowledge is something you cannot physically touch — it is abstract.',2,'Multiple Choice','GL','Find the sentence with a concept or quality.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_139.id,o.t,o.c,o.d FROM q31_139,(VALUES
('She threw the ball.',false,1),('His knowledge impressed everyone.',true,2),('The cat sat on the mat.',false,3),('She opened the door.',false,4)
) o(t,c,d);

WITH q31_140 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Which of these is an abstract noun?','Justice is a concept — you cannot see or touch it.',2,'Multiple Choice','CEM','Choose the concept, not the physical object.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_140.id,o.t,o.c,o.d FROM q31_140,(VALUES
('river',false,1),('justice',true,2),('pencil',false,3),('building',false,4)
) o(t,c,d);

WITH q31_141 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (31,'Which word is an abstract noun?','Loyalty is a quality — an abstract noun.',2,'Multiple Choice','GL','Loyalty is a quality you cannot physically handle.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q31_141.id,o.t,o.c,o.d FROM q31_141,(VALUES
('soldier',false,1),('battle',false,2),('loyalty',true,3),('sword',false,4)
) o(t,c,d);

WITH q32_142 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Which word is a pronoun in: ''She gave them the book.''','She is a personal pronoun replacing a person''s name.',1,'Multiple Choice','GL','A pronoun replaces a noun.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_142.id,o.t,o.c,o.d FROM q32_142,(VALUES
('gave',false,1),('She',true,2),('book',false,3),('the',false,4)
) o(t,c,d);

WITH q32_143 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Replace ''the children'' with the correct pronoun.','Children is plural so is replaced by they.',1,'Multiple Choice','CEM','Which pronoun replaces a plural noun?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_143.id,o.t,o.c,o.d FROM q32_143,(VALUES
('he',false,1),('she',false,2),('they',true,3),('it',false,4)
) o(t,c,d);

WITH q32_144 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Which sentence uses a POSSESSIVE pronoun?','Mine is a possessive pronoun — it shows ownership.',2,'Multiple Choice','GL','A possessive pronoun shows ownership.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_144.id,o.t,o.c,o.d FROM q32_144,(VALUES
('She gave it to him.',false,1),('That book is mine.',true,2),('They went together.',false,3),('It ran away quickly.',false,4)
) o(t,c,d);

WITH q32_145 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Which is a REFLEXIVE pronoun?','Themselves is a reflexive pronoun — they refer back to the subject.',2,'Multiple Choice','CEM','Reflexive pronouns end in -self or -selves.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_145.id,o.t,o.c,o.d FROM q32_145,(VALUES
('them',false,1),('themselves',true,2),('they',false,3),('their',false,4)
) o(t,c,d);

WITH q32_146 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Choose the correct object pronoun: ''She gave the gift to ___ .''','Me is the object pronoun — I is the subject pronoun.',1,'Multiple Choice','GL','The object pronoun is used after prepositions.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_146.id,o.t,o.c,o.d FROM q32_146,(VALUES
('I',false,1),('me',true,2),('my',false,3),('mine',false,4)
) o(t,c,d);

WITH q32_147 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Which sentence uses WHO correctly?','Who is used for people as subject of the clause.',2,'Multiple Choice','CEM','Who refers to people, which refers to things.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_147.id,o.t,o.c,o.d FROM q32_147,(VALUES
('The dog who barked.',false,1),('The girl who won the prize.',true,2),('The book who fell.',false,3),('The car who was red.',false,4)
) o(t,c,d);

WITH q32_148 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Which pronoun correctly completes: ''___ is my best friend.''','She is the subject pronoun used at the start of a sentence.',1,'Multiple Choice','GL','Subject pronouns include I, you, he, she, we, they.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_148.id,o.t,o.c,o.d FROM q32_148,(VALUES
('Her',false,1),('She',true,2),('Hers',false,3),('Herself',false,4)
) o(t,c,d);

WITH q32_149 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (32,'Which word is an INTERROGATIVE pronoun?','Who, what, which, whom, whose are interrogative pronouns — used to ask questions.',2,'Multiple Choice','CEM','Interrogative pronouns ask questions.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q32_149.id,o.t,o.c,o.d FROM q32_149,(VALUES
('and',false,1),('the',false,2),('who',true,3),('quickly',false,4)
) o(t,c,d);

WITH q36_150 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'Which relative pronoun is used for things?','Which is used for things and animals; who is for people.',1,'Multiple Choice','GL','Who = people. Which = things.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_150.id,o.t,o.c,o.d FROM q36_150,(VALUES
('who',false,1),('which',true,2),('what',false,3),('where',false,4)
) o(t,c,d);

WITH q36_151 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'Identify the relative clause in: ''The car that was parked outside belongs to my teacher.''','That was parked outside is the relative clause — it adds information about the car.',2,'Multiple Choice','CEM','A relative clause usually starts with who, which, or that.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_151.id,o.t,o.c,o.d FROM q36_151,(VALUES
('The car belongs to my teacher',false,1),('that was parked outside',true,2),('belongs to my teacher',false,3),('The car that was',false,4)
) o(t,c,d);

WITH q36_152 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'Which sentence contains a DEFINING relative clause?','A defining relative clause identifies which specific thing is meant.',3,'Multiple Choice','GL','Defining clauses identify which specific noun is meant.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_152.id,o.t,o.c,o.d FROM q36_152,(VALUES
('My brother, who lives in Leeds, is a doctor.',false,1),('The student who came top was delighted.',true,2),('The Eiffel Tower, which is in Paris, is famous.',false,3),('My cat, which is grey, loves tuna.',false,4)
) o(t,c,d);

WITH q36_153 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'Add a relative clause: ''The book ___ I borrowed was excellent.''','That or which I borrowed is the correct relative clause for a thing.',1,'Multiple Choice','CEM','Use that or which for objects.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_153.id,o.t,o.c,o.d FROM q36_153,(VALUES
('who',false,1),('that',true,2),('whose',false,3),('whom',false,4)
) o(t,c,d);

WITH q36_154 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'Which relative pronoun shows POSSESSION?','Whose shows that something belongs to the person or thing.',2,'Multiple Choice','GL','Whose shows ownership.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_154.id,o.t,o.c,o.d FROM q36_154,(VALUES
('who',false,1),('which',false,2),('whose',true,3),('whom',false,4)
) o(t,c,d);

WITH q36_155 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'What punctuation is used around a NON-DEFINING relative clause?','Non-defining relative clauses — which add extra info — are surrounded by commas.',2,'Multiple Choice','CEM','Non-defining clauses add extra, non-essential information.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_155.id,o.t,o.c,o.d FROM q36_155,(VALUES
('Brackets',false,1),('Commas',true,2),('Dashes only',false,3),('No punctuation',false,4)
) o(t,c,d);

WITH q36_156 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (36,'Which sentence uses WHOM correctly?','Whom is used as an object — the teacher taught him, so whom is correct.',3,'Multiple Choice','GL','Whom is the object form of who.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q36_156.id,o.t,o.c,o.d FROM q36_156,(VALUES
('Whom is coming tonight?',false,1),('The teacher whom I admire taught us well.',true,2),('Whom did this?',false,3),('Whom is your friend?',false,4)
) o(t,c,d);

WITH q37_157 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Which sentence NEEDS a question mark?','Do you like football is a direct question and needs a question mark.',1,'Multiple Choice','GL','Direct questions need a question mark.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_157.id,o.t,o.c,o.d FROM q37_157,(VALUES
('I like football.',false,1),('Do you like football',true,2),('She likes football.',false,3),('Tell me about football.',false,4)
) o(t,c,d);

WITH q37_158 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Which sentence uses a question mark INCORRECTLY?','She asked if it was raining is an indirect question — no question mark needed.',2,'Multiple Choice','CEM','Indirect questions do not use a question mark.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_158.id,o.t,o.c,o.d FROM q37_158,(VALUES
('Where are you going?',false,1),('She asked if it was raining?',true,2),('Why did you leave?',false,3),('Are you coming?',false,4)
) o(t,c,d);

WITH q37_159 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'A question mark goes at the ___ of a sentence.','A question mark always appears at the end of a direct question.',1,'Multiple Choice','GL','Where does all sentence punctuation go?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_159.id,o.t,o.c,o.d FROM q37_159,(VALUES
('beginning',false,1),('middle',false,2),('end',true,3),('anywhere',false,4)
) o(t,c,d);

WITH q37_160 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Which sentence is a DIRECT question?','What time is it? is a direct question — it directly asks for information.',1,'Multiple Choice','CEM','Direct questions ask for information directly.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_160.id,o.t,o.c,o.d FROM q37_160,(VALUES
('I wonder what time it is.',false,1),('She asked what time it was.',false,2),('What time is it?',true,3),('He told me the time.',false,4)
) o(t,c,d);

WITH q37_161 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Should a question mark follow: ''He asked whether she was coming''?','This is an indirect/reported question — no question mark needed.',2,'Multiple Choice','GL','Indirect questions report a question — they do not ask one.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_161.id,o.t,o.c,o.d FROM q37_161,(VALUES
('Yes, it is a question',false,1),('No, it is an indirect question',true,2),('Yes, any question needs one',false,3),('No, questions never need marks',false,4)
) o(t,c,d);

WITH q37_162 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Which is a RHETORICAL question?','Isn''t that wonderful? is asked for effect, not to get an answer — it is rhetorical.',3,'Multiple Choice','CEM','A rhetorical question is asked for effect, not for an answer.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_162.id,o.t,o.c,o.d FROM q37_162,(VALUES
('What is your name?',false,1),('Isn''t that wonderful?',true,2),('Where do you live?',false,3),('What time does it start?',false,4)
) o(t,c,d);

WITH q37_163 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (37,'Which sentence is punctuated correctly?','Why are you late? has a correct question mark at the end.',1,'Multiple Choice','GL','Direct questions end with a question mark.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q37_163.id,o.t,o.c,o.d FROM q37_163,(VALUES
('Why are you late.',false,1),('Why are you late?',true,2),('Why are you late!',false,3),('Why are you, late?',false,4)
) o(t,c,d);

WITH q38_164 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'Which word ALWAYS starts with a capital letter?','Names of specific people always start with capital letters.',1,'Multiple Choice','GL','Proper nouns always take capital letters.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_164.id,o.t,o.c,o.d FROM q38_164,(VALUES
('cat',false,1),('london',false,2),('oliver',true,3),('run',false,4)
) o(t,c,d);

WITH q38_165 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'Which sentence uses capital letters correctly?','Emma visited France last July — names and months are proper nouns.',2,'Multiple Choice','CEM','Names of people, places and months need capitals.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_165.id,o.t,o.c,o.d FROM q38_165,(VALUES
('emma visited france last july.',false,1),('Emma visited France last July.',true,2),('emma Visited France last july.',false,3),('Emma visited france last July.',false,4)
) o(t,c,d);

WITH q38_166 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'Which does NOT need a capital letter?','Seasons like winter, spring, summer and autumn do not take capitals in English.',2,'Multiple Choice','GL','Seasons are common nouns in English.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_166.id,o.t,o.c,o.d FROM q38_166,(VALUES
('Names of people',false,1),('Names of countries',false,2),('The season winter',true,3),('The title of a book',false,4)
) o(t,c,d);

WITH q38_167 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'When do we use a capital letter at the START of a sentence?','Every sentence begins with a capital letter, always.',1,'Multiple Choice','CEM','This is the most basic rule of capital letters.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_167.id,o.t,o.c,o.d FROM q38_167,(VALUES
('Only for long sentences',false,1),('Always',true,2),('Only for important sentences',false,3),('Only after a full stop',false,4)
) o(t,c,d);

WITH q38_168 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'Which word needs a capital letter?','Tuesday is a day of the week — a proper noun.',1,'Multiple Choice','GL','Days of the week are proper nouns.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_168.id,o.t,o.c,o.d FROM q38_168,(VALUES
('yesterday',false,1),('tuesday',true,2),('quickly',false,3),('large',false,4)
) o(t,c,d);

WITH q38_169 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (38,'Which title is punctuated correctly?','Harry Potter and the Chamber of Secrets — main words are capitalised.',2,'Multiple Choice','CEM','In book titles, important words take capitals.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q38_169.id,o.t,o.c,o.d FROM q38_169,(VALUES
('harry potter and the chamber of secrets',false,1),('Harry potter And The chamber Of secrets',false,2),('Harry Potter and the Chamber of Secrets',true,3),('HARRY POTTER AND THE CHAMBER OF SECRETS',false,4)
) o(t,c,d);

WITH q39_170 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'Which sentence uses a comma correctly in a LIST?','Commas separate items in a list.',1,'Multiple Choice','GL','Commas go between items in a list.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_170.id,o.t,o.c,o.d FROM q39_170,(VALUES
('I bought apples oranges and bananas.',false,1),('I bought apples, oranges and bananas.',true,2),('I, bought, apples, oranges, and, bananas.',false,3),('I bought apples; oranges; and bananas.',false,4)
) o(t,c,d);

WITH q39_171 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'Where does the comma go in this sentence? ''After the storm the sun appeared.''','After a fronted adverbial phrase, a comma is required.',2,'Multiple Choice','CEM','A comma follows a fronted adverbial.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_171.id,o.t,o.c,o.d FROM q39_171,(VALUES
('After the, storm the sun appeared.',false,1),('After the storm, the sun appeared.',true,2),('After the storm the sun, appeared.',false,3),('After the storm the, sun appeared.',false,4)
) o(t,c,d);

WITH q39_172 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'Which sentence uses a PAIR of commas correctly?','Commas surround a relative clause that adds extra information.',3,'Multiple Choice','GL','Commas are used to separate non-essential clauses.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_172.id,o.t,o.c,o.d FROM q39_172,(VALUES
('My brother, is tall and funny.',false,1),('My brother who is tall is funny.',false,2),('My brother, who is tall, is funny.',true,3),('My, brother, who is tall is funny.',false,4)
) o(t,c,d);

WITH q39_173 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'A comma is used before a coordinating conjunction in a compound sentence. Which is correct?','A comma before but in a compound sentence is correct.',2,'Multiple Choice','CEM','Commas are used before FANBOYS conjunctions in compound sentences.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_173.id,o.t,o.c,o.d FROM q39_173,(VALUES
('She wanted to go but she was tired.',false,1),('She wanted to go, but she was tired.',true,2),('She wanted, to go but she was tired.',false,3),('She wanted to go but, she was tired.',false,4)
) o(t,c,d);

WITH q39_174 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'Which sentence needs a comma added?','Although it was raining needs a comma after the fronted clause.',2,'Multiple Choice','GL','Fronted adverbial clauses need a comma.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_174.id,o.t,o.c,o.d FROM q39_174,(VALUES
('She left early.',false,1),('Although it was raining we went out.',true,2),('He ran quickly.',false,3),('The cat sat on the mat.',false,4)
) o(t,c,d);

WITH q39_175 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'Which sentence uses the Oxford comma?','The Oxford comma appears before ''and'' in a list of three or more items.',3,'Multiple Choice','CEM','The Oxford comma is the comma before ''and'' in a list.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_175.id,o.t,o.c,o.d FROM q39_175,(VALUES
('I like cats and dogs and fish.',false,1),('I like cats, dogs, and fish.',true,2),('I like cats, dogs and fish.',false,3),('I like, cats, dogs and fish.',false,4)
) o(t,c,d);

WITH q39_176 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (39,'Commas are used to separate a NON-DEFINING relative clause. Which is correct?','Non-defining clauses that add extra info are surrounded by commas.',2,'Multiple Choice','GL','Non-defining clauses are separated by commas.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q39_176.id,o.t,o.c,o.d FROM q39_176,(VALUES
('My sister who lives in London is a nurse.',false,1),('My sister, who lives in London, is a nurse.',true,2),('My sister who, lives in London is a nurse.',false,3),('My, sister who lives in London is a nurse.',false,4)
) o(t,c,d);

WITH q40_177 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (40,'Which punctuation mark ends a statement?','A full stop ends a declarative sentence.',1,'Multiple Choice','GL','Statements end with a full stop.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q40_177.id,o.t,o.c,o.d FROM q40_177,(VALUES
('!',false,1),('?',false,2),('.',true,3),(',',false,4)
) o(t,c,d);

WITH q40_178 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (40,'Which punctuation mark ends a direct question?','A question mark ends a direct question.',1,'Multiple Choice','CEM','Direct questions need a question mark.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q40_178.id,o.t,o.c,o.d FROM q40_178,(VALUES
('.',false,1),('!',false,2),(',',false,3),('?',true,4)
) o(t,c,d);

WITH q40_179 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (40,'Which sentence ends with the correct punctuation?','Stop is a strong command — an exclamation mark is appropriate.',2,'Multiple Choice','GL','Strong commands often end with an exclamation mark.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q40_179.id,o.t,o.c,o.d FROM q40_179,(VALUES
('Stop.',false,1),('Stop!',true,2),('Stop?',false,3),('Stop,',false,4)
) o(t,c,d);

WITH q40_180 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (40,'When would you use an exclamation mark?','Exclamation marks express strong emotion or emphasis.',1,'Multiple Choice','CEM','An exclamation mark shows strong feeling.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q40_180.id,o.t,o.c,o.d FROM q40_180,(VALUES
('At the end of any sentence',false,1),('For strong emotions or commands',true,2),('For all questions',false,3),('After a list',false,4)
) o(t,c,d);

WITH q40_181 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (40,'Which sentence is punctuated correctly?','What a beautiful day! ends with an exclamation mark — correct for an exclamation.',1,'Multiple Choice','GL','Sentences that begin with What or How are usually exclamations.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q40_181.id,o.t,o.c,o.d FROM q40_181,(VALUES
('What a beautiful day.',false,1),('What a beautiful day?',false,2),('What a beautiful day!',true,3),('What a beautiful, day',false,4)
) o(t,c,d);

WITH q40_182 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (40,'Which sentence should end with a FULL STOP?','The sky is blue is a statement — it ends with a full stop.',1,'Multiple Choice','CEM','Statements end with a full stop.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q40_182.id,o.t,o.c,o.d FROM q40_182,(VALUES
('Watch out',false,1),('Is it raining',false,2),('The sky is blue',true,3),('What a surprise',false,4)
) o(t,c,d);

WITH q41_183 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Which sentence uses the apostrophe correctly for POSSESSION?','The dog''s bowl — apostrophe + s shows the bowl belongs to the dog.',1,'Multiple Choice','GL','Apostrophe + s shows possession.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_183.id,o.t,o.c,o.d FROM q41_183,(VALUES
('The dogs bowl.',false,1),('The dog''s bowl.',true,2),('The dogs'' bowl.',false,3),('The dogs bowl''s.',false,4)
) o(t,c,d);

WITH q41_184 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Which sentence uses the apostrophe correctly for CONTRACTION?','Don''t is the contraction of do not — apostrophe replaces the missing o.',1,'Multiple Choice','CEM','Apostrophes in contractions replace missing letters.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_184.id,o.t,o.c,o.d FROM q41_184,(VALUES
('Do''nt go.',false,1),('Dont go.',false,2),('Don''t go.',true,3),('D''ont go.',false,4)
) o(t,c,d);

WITH q41_185 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Where does the apostrophe go for PLURAL possession? (The books belonging to the girls)','Girls'' — apostrophe after the plural noun girls.',2,'Multiple Choice','GL','For plural nouns ending in s, apostrophe goes after the s.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_185.id,o.t,o.c,o.d FROM q41_185,(VALUES
('The girl''s books.',false,1),('The girls''s books.',false,2),('The girls'' books.',true,3),('The girls books''.',false,4)
) o(t,c,d);

WITH q41_186 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'What is the contraction of THEY ARE?','They are contracts to they''re — apostrophe replaces the a.',1,'Multiple Choice','CEM','The apostrophe replaces the missing letter.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_186.id,o.t,o.c,o.d FROM q41_186,(VALUES
('their',false,1),('there',false,2),('they''re',true,3),('theyre',false,4)
) o(t,c,d);

WITH q41_187 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Which sentence uses IT''S correctly?','It''s means it is — the apostrophe shows a contraction.',2,'Multiple Choice','GL','It''s = it is. Its = belonging to it.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_187.id,o.t,o.c,o.d FROM q41_187,(VALUES
('The cat licked its paws.',false,1),('It''s a lovely day.',true,2),('Its raining outside.',false,3),('The dog ate it''s food.',false,4)
) o(t,c,d);

WITH q41_188 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Which is the correct possessive for: (the toys belonging to the children)?','Children is an irregular plural — children''s uses apostrophe + s.',2,'Multiple Choice','CEM','Irregular plurals not ending in s use apostrophe + s.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_188.id,o.t,o.c,o.d FROM q41_188,(VALUES
('The childrens toys.',false,1),('The children''s toys.',true,2),('The childrens'' toys.',false,3),('The child''s toys.',false,4)
) o(t,c,d);

WITH q41_189 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Which word is a contraction?','Couldn''t is the contraction of could not.',1,'Multiple Choice','GL','Contractions contain an apostrophe replacing letters.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_189.id,o.t,o.c,o.d FROM q41_189,(VALUES
('cat',false,1),('couldn''t',true,2),('running',false,3),('beautiful',false,4)
) o(t,c,d);

WITH q41_190 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (41,'Which sentence uses the apostrophe INCORRECTLY?','Potato''s is wrong — apostrophes should not be used to make plurals.',2,'Multiple Choice','CEM','Apostrophes do not make plurals.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q41_190.id,o.t,o.c,o.d FROM q41_190,(VALUES
('James''s bag is here.',false,1),('The dog''s lead is red.',false,2),('She couldn''t come.',false,3),('Five potato''s please.',true,4)
) o(t,c,d);

WITH q42_191 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'Where does the full stop go?','A full stop goes at the very end of a statement.',1,'Multiple Choice','GL','Full stops end statements.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_191.id,o.t,o.c,o.d FROM q42_191,(VALUES
('Before the first word',false,1),('After the last word',true,2),('In the middle',false,3),('After every noun',false,4)
) o(t,c,d);

WITH q42_192 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'Which sentence is correctly punctuated with a full stop?','The cat sat on the mat. has a capital letter at the start and full stop at the end.',1,'Multiple Choice','CEM','Correct sentences start with a capital and end with a full stop.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_192.id,o.t,o.c,o.d FROM q42_192,(VALUES
('the cat sat on the mat.',false,1),('The cat sat on the mat.',true,2),('The cat sat on the mat',false,3),('the cat sat on the mat',false,4)
) o(t,c,d);

WITH q42_193 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'Full stops are also used in ___?','Full stops are used in abbreviations like Dr. and Mr.',2,'Multiple Choice','GL','Full stops appear in abbreviated titles.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_193.id,o.t,o.c,o.d FROM q42_193,(VALUES
('Poetry only',false,1),('Abbreviations like Dr. and Mr.',true,2),('Lists only',false,3),('After every noun',false,4)
) o(t,c,d);

WITH q42_194 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'Which sentence needs a full stop added?','She walked home slowly is a statement that needs a full stop.',1,'Multiple Choice','CEM','Which sentence is an incomplete statement?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_194.id,o.t,o.c,o.d FROM q42_194,(VALUES
('Did she walk home?',false,1),('She walked home slowly',true,2),('Walk home now!',false,3),('Did you see her?',false,4)
) o(t,c,d);

WITH q42_195 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'Which sentence is correctly punctuated?','Correct: capital letter, statement, full stop.',1,'Multiple Choice','GL','Check capital letter and full stop.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_195.id,o.t,o.c,o.d FROM q42_195,(VALUES
('she loves reading books',false,1),('She loves reading books.',true,2),('she loves reading books.',false,3),('She loves reading books',false,4)
) o(t,c,d);

WITH q42_196 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'A full stop is NOT used at the end of a ___?','A question ends with a question mark, not a full stop.',1,'Multiple Choice','CEM','What other punctuation marks end sentences?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_196.id,o.t,o.c,o.d FROM q42_196,(VALUES
('statement',false,1),('direct question',true,2),('fact',false,3),('description',false,4)
) o(t,c,d);

WITH q42_197 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (42,'Which correctly uses a full stop as an ABBREVIATION?','Prof. is a common abbreviation using a full stop.',2,'Multiple Choice','GL','Abbreviations of titles often use full stops.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q42_197.id,o.t,o.c,o.d FROM q42_197,(VALUES
('Prof.',true,1),('Professor.',false,2),('prof',false,3),('Profesr.',false,4)
) o(t,c,d);

WITH q43_198 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (43,'Which is the correct spelling?','Necessary: one collar (c), two socks (ss) — a common mnemonic.',2,'Multiple Choice','GL','One c, two s''s.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q43_198.id,o.t,o.c,o.d FROM q43_198,(VALUES
('Necesary',false,1),('Neccessary',false,2),('Necessary',true,3),('Nessecary',false,4)
) o(t,c,d);

WITH q43_199 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (43,'Which is the correct spelling?','Separate has a rat in it — sep-a-rate.',1,'Multiple Choice','CEM','There is an ''a'' in the middle.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q43_199.id,o.t,o.c,o.d FROM q43_199,(VALUES
('Seperate',false,1),('Separate',true,2),('Seprate',false,3),('Separrate',false,4)
) o(t,c,d);

WITH q43_200 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (43,'Which is the correct spelling?','Rhythm: no vowels — R-H-Y-T-H-M.',3,'Multiple Choice','GL','This word has no standard vowels.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q43_200.id,o.t,o.c,o.d FROM q43_200,(VALUES
('Rythm',false,1),('Rhytm',false,2),('Rythem',false,3),('Rhythm',true,4)
) o(t,c,d);

WITH q43_201 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (43,'Which is the correct spelling?','Definitely: DEF-IN-ITE-LY — not definitaly.',2,'Multiple Choice','CEM','The root word is definite.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q43_201.id,o.t,o.c,o.d FROM q43_201,(VALUES
('Definately',false,1),('Definitly',false,2),('Definitely',true,3),('Definitley',false,4)
) o(t,c,d);

WITH q44_202 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Which is correct: ''The wind ___ through the trees.'' (blew/blue)','Blew is the past tense of blow. Blue is a colour.',1,'Multiple Choice','GL','Blew = past of blow. Blue = colour.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_202.id,o.t,o.c,o.d FROM q44_202,(VALUES
('blue',false,1),('blew',true,2),('bloo',false,3),('bluw',false,4)
) o(t,c,d);

WITH q44_203 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Which is correct: ''I need to ___ the flour.'' (weight/wait/weigh)','Weigh means to measure the weight of something.',2,'Multiple Choice','CEM','To measure heaviness is to weigh.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_203.id,o.t,o.c,o.d FROM q44_203,(VALUES
('weight',false,1),('wait',false,2),('weigh',true,3),('way',false,4)
) o(t,c,d);

WITH q44_204 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Which is correct: ''She ___ a beautiful song.'' (sang/sung)','Sang is the simple past tense. Sung is used with has/have.',2,'Multiple Choice','GL','Simple past tense of sing is sang.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_204.id,o.t,o.c,o.d FROM q44_204,(VALUES
('sung',false,1),('sang',true,2),('singed',false,3),('sange',false,4)
) o(t,c,d);

WITH q44_205 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Which is correct: ''The knight wore a coat of ___.'' (male/mail/armour)','Armour is the metal protective clothing worn by knights.',1,'Multiple Choice','CEM','A knight wears metal protection.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_205.id,o.t,o.c,o.d FROM q44_205,(VALUES
('male',false,1),('mail',false,2),('armour',true,3),('armer',false,4)
) o(t,c,d);

WITH q44_206 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Choose the correct homophone: ''The ship ___ past the lighthouse.'' (sailed/sale/sail)','Sailed is the past tense verb — the ship moved past.',1,'Multiple Choice','GL','The ship performed an action — use the past tense verb.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_206.id,o.t,o.c,o.d FROM q44_206,(VALUES
('sale',false,1),('sail',false,2),('sailed',true,3),('saild',false,4)
) o(t,c,d);

WITH q44_207 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Which is correct: ''He has a ___ in his plan.'' (flaw/floor/flew)','Flaw means a mistake or defect in something.',2,'Multiple Choice','CEM','A flaw is an imperfection or mistake.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_207.id,o.t,o.c,o.d FROM q44_207,(VALUES
('floor',false,1),('flew',false,2),('flaw',true,3),('flore',false,4)
) o(t,c,d);

WITH q44_208 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (44,'Which is correct: ''The ___ of the matter is...'' (crux/cruks/crucs)','Crux is the correct spelling — meaning the most important point.',3,'Multiple Choice','GL','The crux means the most important part.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q44_208.id,o.t,o.c,o.d FROM q44_208,(VALUES
('cruks',false,1),('crucs',false,2),('crux',true,3),('crucks',false,4)
) o(t,c,d);

WITH q45_209 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of HERO?','Hero adds -es to make heroes.',1,'Multiple Choice','GL','Some words ending in o add -es.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_209.id,o.t,o.c,o.d FROM q45_209,(VALUES
('Heros',false,1),('Heroes',true,2),('Hero''s',false,3),('Heroes',false,4)
) o(t,c,d);

WITH q45_210 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of HALF?','Half changes the f to v: halves.',1,'Multiple Choice','CEM','The f changes to v.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_210.id,o.t,o.c,o.d FROM q45_210,(VALUES
('Halfs',false,1),('Halfes',false,2),('Halves',true,3),('Half''s',false,4)
) o(t,c,d);

WITH q45_211 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of PHOTO?','Photo adds -s to make photos (not photoes).',1,'Multiple Choice','GL','Some words ending in o just add -s.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_211.id,o.t,o.c,o.d FROM q45_211,(VALUES
('Photoes',false,1),('Photoss',false,2),('Photo''s',false,3),('Photos',true,4)
) o(t,c,d);

WITH q45_212 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of TOOTH?','Tooth has the irregular plural teeth.',1,'Multiple Choice','CEM','This is an irregular plural.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_212.id,o.t,o.c,o.d FROM q45_212,(VALUES
('Tooths',false,1),('Teeths',false,2),('Teeth',true,3),('Tooth''s',false,4)
) o(t,c,d);

WITH q45_213 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of WOMAN?','Woman has the irregular plural women.',1,'Multiple Choice','GL','This is an irregular plural.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_213.id,o.t,o.c,o.d FROM q45_213,(VALUES
('Womans',false,1),('Womens',false,2),('Women',true,3),('Woman''s',false,4)
) o(t,c,d);

WITH q45_214 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of QUIZ?','Quiz doubles the z: quizzes.',2,'Multiple Choice','CEM','Double the final consonant before adding -es.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_214.id,o.t,o.c,o.d FROM q45_214,(VALUES
('Quizs',false,1),('Quizes',false,2),('Quizzes',true,3),('Quiz''s',false,4)
) o(t,c,d);

WITH q45_215 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of CALF?','Calf changes the f to v: calves.',2,'Multiple Choice','GL','F to -ves pattern.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_215.id,o.t,o.c,o.d FROM q45_215,(VALUES
('Calfs',false,1),('Calves',true,2),('Calfes',false,3),('Calf''s',false,4)
) o(t,c,d);

WITH q45_216 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'What is the correct plural of CRITERION?','Criterion is a Latin word — its plural is criteria.',3,'Multiple Choice','CEM','This is a Latin origin word with an unusual plural.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_216.id,o.t,o.c,o.d FROM q45_216,(VALUES
('Criterions',false,1),('Criterias',false,2),('Criteria',true,3),('Criterium',false,4)
) o(t,c,d);

WITH q45_217 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (45,'Which sentence uses the correct plural?','Wolves is the correct plural of wolf.',1,'Multiple Choice','GL','Check which plural is correctly formed.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q45_217.id,o.t,o.c,o.d FROM q45_217,(VALUES
('The wolfs howled at the moon.',false,1),('The wolves howled at the moon.',true,2),('The wolfes howled at the moon.',false,3),('The wolf''s howled at the moon.',false,4)
) o(t,c,d);

WITH q46_218 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character clenches their fists and grits their teeth. What emotion are they likely feeling?','Clenching fists and gritting teeth are physical signs of anger.',2,'Multiple Choice','GL','These are typical physical signs of one strong emotion.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_218.id,o.t,o.c,o.d FROM q46_218,(VALUES
('Sadness',false,1),('Anger',true,2),('Fear',false,3),('Excitement',false,4)
) o(t,c,d);

WITH q46_219 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character''s hands tremble and they cannot stop looking over their shoulder. What emotion is shown?','Trembling hands and constantly checking behind suggest fear or anxiety.',2,'Multiple Choice','CEM','What emotion makes people check behind them?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_219.id,o.t,o.c,o.d FROM q46_219,(VALUES
('Joy',false,1),('Boredom',false,2),('Fear',true,3),('Pride',false,4)
) o(t,c,d);

WITH q46_220 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character skips down the street and waves to everyone they pass. What emotion is shown?','Skipping and waving show happiness and high spirits.',1,'Multiple Choice','GL','What emotion makes you skip and wave?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_220.id,o.t,o.c,o.d FROM q46_220,(VALUES
('Sadness',false,1),('Happiness',true,2),('Jealousy',false,3),('Fear',false,4)
) o(t,c,d);

WITH q46_221 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character crosses their arms and turns away when their name is called. What might this suggest?','Crossing arms and turning away suggest defiance or sulking.',3,'Multiple Choice','CEM','What emotion involves closed-off body language?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_221.id,o.t,o.c,o.d FROM q46_221,(VALUES
('Excitement',false,1),('Defiance or sulking',true,2),('Confusion',false,3),('Happiness',false,4)
) o(t,c,d);

WITH q46_222 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character''s face turns red and they avoid eye contact after dropping their tray in the canteen. What emotion is shown?','Turning red and avoiding eye contact after an embarrassing incident shows embarrassment.',1,'Multiple Choice','GL','What emotion makes you go red?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_222.id,o.t,o.c,o.d FROM q46_222,(VALUES
('Anger',false,1),('Embarrassment',true,2),('Fear',false,3),('Pride',false,4)
) o(t,c,d);

WITH q46_223 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character bursts into tears upon seeing an old friend after many years. These tears most likely show ___?','Crying upon seeing someone after a long time apart can express overwhelming joy.',2,'Multiple Choice','CEM','Not all tears show sadness.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_223.id,o.t,o.c,o.d FROM q46_223,(VALUES
('Sadness',false,1),('Overwhelming joy',true,2),('Fear',false,3),('Anger',false,4)
) o(t,c,d);

WITH q46_224 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (46,'A character stiffens, goes pale and cannot speak when they hear a loud bang. What emotion is shown?','Going pale, stiffening and losing speech are classic signs of shock or fear.',2,'Multiple Choice','GL','These are physical reactions to something sudden and alarming.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q46_224.id,o.t,o.c,o.d FROM q46_224,(VALUES
('Boredom',false,1),('Shock or fear',true,2),('Happiness',false,3),('Anger',false,4)
) o(t,c,d);

WITH q47_225 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'A person is leaning forward, arms reaching out, with a look of concentration. What action is most likely happening?','Reaching arms forward with concentration suggests catching or receiving something.',2,'Multiple Choice','GL','What action requires reaching arms forward?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_225.id,o.t,o.c,o.d FROM q47_225,(VALUES
('Sleeping',false,1),('Catching something',true,2),('Reading',false,3),('Running',false,4)
) o(t,c,d);

WITH q47_226 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'A picture shows someone with a brush in hand, standing before a large canvas. What action are they doing?','A brush and canvas are used for painting.',1,'Multiple Choice','CEM','What activity uses a brush on a canvas?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_226.id,o.t,o.c,o.d FROM q47_226,(VALUES
('Writing',false,1),('Painting',true,2),('Drawing with pencil',false,3),('Cleaning',false,4)
) o(t,c,d);

WITH q47_227 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'A picture shows two people facing each other, one with an open mouth and a raised finger. What is most likely happening?','An open mouth and raised finger during a face-to-face encounter suggests an argument.',2,'Multiple Choice','GL','What does a raised finger in conversation often suggest?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_227.id,o.t,o.c,o.d FROM q47_227,(VALUES
('They are laughing together',false,1),('They are having an argument',true,2),('They are singing',false,3),('They are playing a game',false,4)
) o(t,c,d);

WITH q47_228 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'A person is shown lying flat, eyes closed, breathing slowly and evenly. What are they doing?','Lying flat with eyes closed and slow breathing describes sleep.',1,'Multiple Choice','CEM','What activity looks like this?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_228.id,o.t,o.c,o.d FROM q47_228,(VALUES
('Exercising',false,1),('Sleeping',true,2),('Reading',false,3),('Meditating loudly',false,4)
) o(t,c,d);

WITH q47_229 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'A picture shows someone on their knees, hands pressed together, eyes closed. What action is shown?','Kneeling with hands pressed and eyes closed describes praying.',2,'Multiple Choice','GL','What activity uses this posture?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_229.id,o.t,o.c,o.d FROM q47_229,(VALUES
('Gardening',false,1),('Praying',true,2),('Searching for something',false,3),('Exercising',false,4)
) o(t,c,d);

WITH q47_230 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'An image shows a person with both hands gripping a steering wheel, eyes fixed ahead. What are they doing?','Gripping a steering wheel with eyes fixed forward describes driving.',1,'Multiple Choice','CEM','What activity requires a steering wheel?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_230.id,o.t,o.c,o.d FROM q47_230,(VALUES
('Cycling',false,1),('Driving',true,2),('Flying',false,3),('Reading a map',false,4)
) o(t,c,d);

WITH q47_231 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (47,'A figure is shown with arms spread wide, both feet off the ground. What are they most likely doing?','Arms spread and both feet off the ground describes jumping or leaping.',1,'Multiple Choice','GL','What action involves leaving the ground?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q47_231.id,o.t,o.c,o.d FROM q47_231,(VALUES
('Sleeping',false,1),('Jumping',true,2),('Swimming',false,3),('Sitting',false,4)
) o(t,c,d);

WITH q48_232 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A green circle with a white arrow pointing right means ___?','A green circle with an arrow is a direction sign showing you must go that way.',1,'Multiple Choice','GL','Green circles usually mean something is permitted or directed.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_232.id,o.t,o.c,o.d FROM q48_232,(VALUES
('Stop here',false,1),('Turn right',true,2),('No entry',false,3),('Speed limit ahead',false,4)
) o(t,c,d);

WITH q48_233 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A red triangle with a black lightning bolt symbol warns of ___?','A red triangle warning with a lightning bolt means electric shock danger.',2,'Multiple Choice','CEM','Red triangles are warning signs — the lightning bolt means electricity.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_233.id,o.t,o.c,o.d FROM q48_233,(VALUES
('Storm ahead',false,1),('Electric shock danger',true,2),('Flash photography',false,3),('Radio signal',false,4)
) o(t,c,d);

WITH q48_234 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A sign showing a person walking with a line through it means ___?','A picture with a line through it means that action is not allowed — no pedestrians.',1,'Multiple Choice','GL','A line through a symbol means that thing is prohibited.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_234.id,o.t,o.c,o.d FROM q48_234,(VALUES
('Pedestrians should hurry',false,1),('No pedestrians allowed',true,2),('Walk carefully',false,3),('Crossing ahead',false,4)
) o(t,c,d);

WITH q48_235 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A blue square with a white letter P means ___?','A blue square P is the universal parking sign.',1,'Multiple Choice','CEM','Blue squares often show what you are permitted to do.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_235.id,o.t,o.c,o.d FROM q48_235,(VALUES
('No parking',false,1),('Parking allowed',true,2),('Police station',false,3),('Post office',false,4)
) o(t,c,d);

WITH q48_236 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A yellow triangle with a black exclamation mark (!) means ___?','A yellow triangle with an exclamation mark is a general warning sign.',1,'Multiple Choice','GL','Yellow triangles are warning signs.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_236.id,o.t,o.c,o.d FROM q48_236,(VALUES
('Proceed with speed',false,1),('General warning or hazard',true,2),('Road closed',false,3),('Speed limit zone',false,4)
) o(t,c,d);

WITH q48_237 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A sign shows a knife and fork. What does this sign most likely indicate?','A knife and fork symbol indicates food is available nearby.',1,'Multiple Choice','CEM','Knife and fork is the universal symbol for eating.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_237.id,o.t,o.c,o.d FROM q48_237,(VALUES
('No food allowed',false,1),('Eating area or restaurant nearby',true,2),('Cooking class',false,3),('Supermarket ahead',false,4)
) o(t,c,d);

WITH q48_238 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (48,'A sign with a red circle and the number 30 inside means ___?','A red circle with a number is a speed limit sign — maximum 30mph.',1,'Multiple Choice','GL','Red circles with numbers show maximum speed limits.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q48_238.id,o.t,o.c,o.d FROM q48_238,(VALUES
('Minimum speed 30',false,1),('Maximum speed 30',true,2),('30 miles to next town',false,3),('Road number 30',false,4)
) o(t,c,d);

WITH q49_239 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''The PARCHED traveller drank every drop of water.'' What does PARCHED mean?','Parched means extremely thirsty — shown by drinking every drop.',1,'Multiple Choice','GL','Why would someone drink every drop?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_239.id,o.t,o.c,o.d FROM q49_239,(VALUES
('Happy',false,1),('Extremely thirsty',true,2),('Lost',false,3),('Tired',false,4)
) o(t,c,d);

WITH q49_240 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''The OPULENT mansion had golden taps and marble floors.'' What does OPULENT mean?','Opulent means very luxurious and wealthy — shown by golden taps and marble.',2,'Multiple Choice','CEM','What do golden taps and marble floors suggest?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_240.id,o.t,o.c,o.d FROM q49_240,(VALUES
('Small and simple',false,1),('Very luxurious and wealthy',true,2),('Old and broken',false,3),('Dark and cold',false,4)
) o(t,c,d);

WITH q49_241 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''She gave a TENTATIVE knock — barely audible.'' What does TENTATIVE mean?','Tentative means uncertain or hesitant — shown by barely audible knocking.',2,'Multiple Choice','GL','A barely audible knock shows what kind of confidence?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_241.id,o.t,o.c,o.d FROM q49_241,(VALUES
('Loud and confident',false,1),('Uncertain and hesitant',true,2),('Angry',false,3),('Excited',false,4)
) o(t,c,d);

WITH q49_242 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''The JOVIAL teacher had the whole class laughing.'' What does JOVIAL mean?','Jovial means cheerful and friendly — shown by making everyone laugh.',1,'Multiple Choice','CEM','What type of person makes a whole class laugh?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_242.id,o.t,o.c,o.d FROM q49_242,(VALUES
('Strict',false,1),('Cheerful and friendly',true,2),('Quiet',false,3),('Tired',false,4)
) o(t,c,d);

WITH q49_243 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''The FRUGAL shopper compared prices at every stall.'' What does FRUGAL mean?','Frugal means careful with money — shown by comparing prices.',2,'Multiple Choice','GL','Why would someone compare prices at every stall?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_243.id,o.t,o.c,o.d FROM q49_243,(VALUES
('Very generous',false,1),('Careful with money',true,2),('Very rich',false,3),('In a hurry',false,4)
) o(t,c,d);

WITH q49_244 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''Despite being FAMISHED, she waited politely for others.'' What does FAMISHED mean?','Famished means very hungry — she could still wait despite extreme hunger.',1,'Multiple Choice','CEM','Famished describes a strong physical state.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_244.id,o.t,o.c,o.d FROM q49_244,(VALUES
('Full',false,1),('Very hungry',true,2),('Tired',false,3),('Excited',false,4)
) o(t,c,d);

WITH q49_245 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''The DILAPIDATED bridge was closed to traffic.'' What does DILAPIDATED mean?','Dilapidated means in a very poor state of repair — that is why the bridge was closed.',2,'Multiple Choice','GL','Why would a bridge be closed to traffic?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_245.id,o.t,o.c,o.d FROM q49_245,(VALUES
('Brand new',false,1),('In a very poor state of repair',true,2),('Very long',false,3),('Recently painted',false,4)
) o(t,c,d);

WITH q49_246 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (49,'''He spoke with such ELOQUENCE that the audience was captivated.'' What does ELOQUENCE mean?','Eloquence means the ability to speak fluently and persuasively.',3,'Multiple Choice','CEM','What quality captures an audience''s attention through speaking?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q49_246.id,o.t,o.c,o.d FROM q49_246,(VALUES
('Rudeness',false,1),('Fluent and persuasive speaking ability',true,2),('A loud voice',false,3),('Nervousness',false,4)
) o(t,c,d);

WITH q50_247 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'An object has six equal faces, all square, and 12 equal edges. What is it?','Six square faces and 12 equal edges describe a cube.',1,'Multiple Choice','GL','Count the faces and their shape.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_247.id,o.t,o.c,o.d FROM q50_247,(VALUES
('Sphere',false,1),('Cube',true,2),('Cuboid',false,3),('Pyramid',false,4)
) o(t,c,d);

WITH q50_248 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'An object is round, has two flat circular ends and one curved surface. What is it?','Two flat circular faces and one curved surface describe a cylinder.',1,'Multiple Choice','CEM','Think about a tin can or rolling pin.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_248.id,o.t,o.c,o.d FROM q50_248,(VALUES
('Cone',false,1),('Sphere',false,2),('Cylinder',true,3),('Cuboid',false,4)
) o(t,c,d);

WITH q50_249 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'An object has a circular base, one curved surface, and comes to a point at the top. What is it?','A circular base, curved surface and point at the top describe a cone.',1,'Multiple Choice','GL','Think about an ice cream cone shape.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_249.id,o.t,o.c,o.d FROM q50_249,(VALUES
('Cylinder',false,1),('Pyramid',false,2),('Cone',true,3),('Sphere',false,4)
) o(t,c,d);

WITH q50_250 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'An object is completely round in every direction, like a ball. What is it?','A completely round 3D object is a sphere.',1,'Multiple Choice','CEM','It looks the same from every angle.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_250.id,o.t,o.c,o.d FROM q50_250,(VALUES
('Circle',false,1),('Oval',false,2),('Sphere',true,3),('Cube',false,4)
) o(t,c,d);

WITH q50_251 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'An object has a flat square base and four triangular faces meeting at a point. What is it?','A square base with four triangular faces meeting at the top is a square-based pyramid.',2,'Multiple Choice','GL','What famous structure in Egypt has this shape?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_251.id,o.t,o.c,o.d FROM q50_251,(VALUES
('Cube',false,1),('Cone',false,2),('Triangular prism',false,3),('Square-based pyramid',true,4)
) o(t,c,d);

WITH q50_252 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'An object has two triangular faces and three rectangular faces. What is it?','Two triangular ends and three rectangular faces describe a triangular prism.',2,'Multiple Choice','CEM','Think about a Toblerone box shape.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_252.id,o.t,o.c,o.d FROM q50_252,(VALUES
('Square prism',false,1),('Triangular pyramid',false,2),('Triangular prism',true,3),('Rectangular pyramid',false,4)
) o(t,c,d);

WITH q50_253 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (50,'Which object has NO straight edges?','A sphere has no edges, vertices or flat faces — it is entirely curved.',2,'Multiple Choice','GL','Which 3D shape has no flat surfaces or edges?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q50_253.id,o.t,o.c,o.d FROM q50_253,(VALUES
('Cube',false,1),('Cylinder',false,2),('Cone',false,3),('Sphere',true,4)
) o(t,c,d);

WITH q51_254 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'An image shows sand dunes, a bright sun and a caravan of camels. Where is this setting?','Sand dunes, intense sun and camels all describe a desert.',1,'Multiple Choice','GL','Where do you find camels and sand dunes?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_254.id,o.t,o.c,o.d FROM q51_254,(VALUES
('Arctic tundra',false,1),('A desert',true,2),('A rainforest',false,3),('A beach resort',false,4)
) o(t,c,d);

WITH q51_255 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'An image shows underwater plants, fish and beams of sunlight filtering through the water. Where is this?','Underwater plants, fish and sunbeams underwater describe the sea or ocean floor.',1,'Multiple Choice','CEM','These are all things found under the sea.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_255.id,o.t,o.c,o.d FROM q51_255,(VALUES
('A swimming pool',false,1),('Under the sea',true,2),('A river bank',false,3),('A fish tank',false,4)
) o(t,c,d);

WITH q51_256 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'A picture shows snow-capped mountains, pine trees and a wooden cabin with smoke rising from the chimney. What setting is this?','Snow mountains, pine trees and a log cabin describe a mountain or alpine setting.',2,'Multiple Choice','GL','Where would you find snow mountains and pine trees?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_256.id,o.t,o.c,o.d FROM q51_256,(VALUES
('A tropical island',false,1),('A mountain wilderness',true,2),('A city suburb',false,3),('An English village',false,4)
) o(t,c,d);

WITH q51_257 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'An image shows a cave with stalactites hanging from the ceiling and bats roosting. Where is this?','Stalactites and bats roosting describe a cave setting.',1,'Multiple Choice','CEM','Where do stalactites form and bats roost?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_257.id,o.t,o.c,o.d FROM q51_257,(VALUES
('A forest',false,1),('A cave',true,2),('A basement',false,3),('A mine shaft',false,4)
) o(t,c,d);

WITH q51_258 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'A picture shows market stalls, a crowded street, colourful fabrics and spice merchants. What setting is this?','Market stalls with fabrics and spice merchants describe a busy marketplace.',2,'Multiple Choice','GL','What type of place has spice merchants and colourful stalls?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_258.id,o.t,o.c,o.d FROM q51_258,(VALUES
('A shopping centre',false,1),('A busy marketplace',true,2),('A school fair',false,3),('A quiet village',false,4)
) o(t,c,d);

WITH q51_259 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'An image shows flames, smoke, charred wood and firefighters in the background. What setting is this?','Flames, smoke and firefighters describe a fire scene.',1,'Multiple Choice','CEM','What event involves these elements?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_259.id,o.t,o.c,o.d FROM q51_259,(VALUES
('A bonfire night party',false,1),('A building fire',true,2),('A forest in autumn',false,3),('A factory at work',false,4)
) o(t,c,d);

WITH q51_260 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'A picture shows cobblestone streets, horse-drawn carriages and women in long dresses. What time period does this suggest?','Cobblestones, horse carriages and Victorian-style dresses suggest a historical setting.',2,'Multiple Choice','GL','These details suggest what era?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_260.id,o.t,o.c,o.d FROM q51_260,(VALUES
('The future',false,1),('A historical period (Victorian era)',true,2),('The present day',false,3),('A fantasy world',false,4)
) o(t,c,d);

WITH q51_261 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (51,'An image shows rows of computers, white coats, whiteboards and scientific equipment. What is the setting?','Computers, white coats and scientific equipment describe a laboratory or research centre.',2,'Multiple Choice','CEM','Where would you find all of these things?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q51_261.id,o.t,o.c,o.d FROM q51_261,(VALUES
('A hospital ward',false,1),('A scientific laboratory',true,2),('A school classroom',false,3),('A tech shop',false,4)
) o(t,c,d);

WITH q52_262 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Eagle, Robin, Salmon, Sparrow','Salmon is a fish — the others are all birds.',1,'Multiple Choice','GL','Three belong to the same category — one does not.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_262.id,o.t,o.c,o.d FROM q52_262,(VALUES
('Eagle',false,1),('Robin',false,2),('Salmon',true,3),('Sparrow',false,4)
) o(t,c,d);

WITH q52_263 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Square, Triangle, Circle, Rectangle','Circle is the only shape with no straight edges or corners.',1,'Multiple Choice','CEM','Three shapes have straight edges — one does not.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_263.id,o.t,o.c,o.d FROM q52_263,(VALUES
('Square',false,1),('Triangle',false,2),('Circle',true,3),('Rectangle',false,4)
) o(t,c,d);

WITH q52_264 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Red, Blue, Yellow, Green, Colour','Colour is not a colour itself — it is the category name.',3,'Multiple Choice','GL','One of these is a category, not a member.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_264.id,o.t,o.c,o.d FROM q52_264,(VALUES
('Red',false,1),('Blue',false,2),('Yellow',false,3),('Colour',true,4)
) o(t,c,d);

WITH q52_265 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Violin, Trumpet, Flute, Cello','Trumpet is a brass/wind instrument — violin and cello are strings, flute is wind. Trumpet does not belong with string instruments.',2,'Multiple Choice','CEM','Which instrument is played differently from the others?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_265.id,o.t,o.c,o.d FROM q52_265,(VALUES
('Violin',false,1),('Trumpet',true,2),('Cello',false,3),('Flute',false,4)
) o(t,c,d);

WITH q52_266 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Shark, Whale, Dolphin, Tuna','Whale and dolphin are mammals — shark and tuna are fish. Whale is the only mammal in a fish group.',2,'Multiple Choice','GL','Which animal is a mammal, not a fish?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_266.id,o.t,o.c,o.d FROM q52_266,(VALUES
('Shark',false,1),('Whale',true,2),('Tuna',false,3),('Shark',false,4)
) o(t,c,d);

WITH q52_267 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? January, March, May, June','January, March and May have 31 days — June has 30 days.',3,'Multiple Choice','CEM','Look at how many days each month has.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_267.id,o.t,o.c,o.d FROM q52_267,(VALUES
('January',false,1),('March',false,2),('May',false,3),('June',true,4)
) o(t,c,d);

WITH q52_268 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Anger, Fear, Sadness, Running','Running is an action — the others are all emotions.',1,'Multiple Choice','GL','Three are feelings — one is not.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_268.id,o.t,o.c,o.d FROM q52_268,(VALUES
('Anger',false,1),('Fear',false,2),('Sadness',false,3),('Running',true,4)
) o(t,c,d);

WITH q52_269 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (52,'Which is the odd one out? Centimetre, Kilogram, Metre, Kilometre','Kilogram measures mass — the others all measure length.',2,'Multiple Choice','CEM','Three measure the same type of thing — one does not.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q52_269.id,o.t,o.c,o.d FROM q52_269,(VALUES
('Centimetre',false,1),('Kilogram',true,2),('Metre',false,3),('Kilometre',false,4)
) o(t,c,d);

WITH q53_270 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (53,'Complete the analogy: Hot is to Cold as Day is to ___?','Hot and cold are opposites, so day and night are opposites.',1,'Multiple Choice','GL','Find the opposite relationship.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q53_270.id,o.t,o.c,o.d FROM q53_270,(VALUES
('Sun',false,1),('Night',true,2),('Light',false,3),('Time',false,4)
) o(t,c,d);

WITH q53_271 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (53,'Complete: Doctor is to Hospital as Teacher is to ___?','A doctor works in a hospital; a teacher works in a school.',1,'Multiple Choice','CEM','Where does each professional work?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q53_271.id,o.t,o.c,o.d FROM q53_271,(VALUES
('Office',false,1),('Library',false,2),('School',true,3),('Classroom',false,4)
) o(t,c,d);

WITH q53_272 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (53,'Complete: Puppy is to Dog as Kitten is to ___?','A puppy grows into a dog; a kitten grows into a cat.',1,'Multiple Choice','GL','What does a kitten grow into?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q53_272.id,o.t,o.c,o.d FROM q53_272,(VALUES
('Lion',false,1),('Cat',true,2),('Rabbit',false,3),('Cub',false,4)
) o(t,c,d);

WITH q53_273 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (53,'Complete: Author is to Book as Composer is to ___?','An author writes a book; a composer writes music.',2,'Multiple Choice','CEM','What does a composer create?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q53_273.id,o.t,o.c,o.d FROM q53_273,(VALUES
('Play',false,1),('Painting',false,2),('Music',true,3),('Film',false,4)
) o(t,c,d);

WITH q53_274 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (53,'Complete: Scales is to Weight as Ruler is to ___?','Scales measure weight; a ruler measures length.',2,'Multiple Choice','GL','What does a ruler measure?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q53_274.id,o.t,o.c,o.d FROM q53_274,(VALUES
('Time',false,1),('Temperature',false,2),('Length',true,3),('Volume',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (54,'What position would GIRAFFE come in this alphabetical list? bear, elephant, giraffe, lion, monkey','Bear(1), elephant(2), giraffe(3), lion(4), monkey(5). Giraffe is 3rd.',1,'Numerical','GL','Arrange the words alphabetically and find the position.','Batch 4');

WITH q54_275 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (54,'Which list is in correct alphabetical order?','April, August, December, February — A, A, D, F is alphabetical.',2,'Multiple Choice','CEM','Compare the letters carefully.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q54_275.id,o.t,o.c,o.d FROM q54_275,(VALUES
('August, April, December, February',false,1),('April, August, December, February',true,2),('April, December, August, February',false,3),('February, April, August, December',false,4)
) o(t,c,d);

WITH q54_276 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (54,'Which word comes FIRST alphabetically? castle, cathedral, catch, cat','c-a-t is shortest — comparing cat, catch, castle, cathedral: cat comes first as it has no further letters after t.',2,'Multiple Choice','GL','Compare letters one by one from left to right.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q54_276.id,o.t,o.c,o.d FROM q54_276,(VALUES
('castle',false,1),('cathedral',false,2),('catch',false,3),('cat',true,4)
) o(t,c,d);

WITH q54_277 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (54,'Which word comes LAST alphabetically? trumpet, trombone, triangle, tambourine','t-a (tambourine), t-r-i (triangle), t-r-o (trombone), t-r-u (trumpet). Trumpet comes last.',2,'Multiple Choice','CEM','Compare the third letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q54_277.id,o.t,o.c,o.d FROM q54_277,(VALUES
('trumpet',true,1),('trombone',false,2),('triangle',false,3),('tambourine',false,4)
) o(t,c,d);

WITH q54_278 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (54,'Arrange these words alphabetically: silver, scarlet, sage, salmon','s-a-g (sage), s-a-l (salmon), s-c-a (scarlet), s-i (silver). Order: sage, salmon, scarlet, silver.',3,'Multiple Choice','GL','Compare letter by letter after the first.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q54_278.id,o.t,o.c,o.d FROM q54_278,(VALUES
('sage, salmon, scarlet, silver',true,1),('salmon, sage, scarlet, silver',false,2),('scarlet, silver, sage, salmon',false,3),('silver, scarlet, salmon, sage',false,4)
) o(t,c,d);

WITH q54_279 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (54,'Which word comes second alphabetically? penguin, parrot, peacock, pelican','p-a(rrot), p-e-a(cock), p-e-l(ican), p-e-n(guin). Order: parrot, peacock, pelican, penguin. Peacock is second.',2,'Multiple Choice','CEM','Compare the second letter first, then the third.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q54_279.id,o.t,o.c,o.d FROM q54_279,(VALUES
('parrot',false,1),('peacock',true,2),('pelican',false,3),('penguin',false,4)
) o(t,c,d);

WITH q54_280 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (54,'Which of these comes BEFORE all others alphabetically? umbrella, unique, until, under','u-m(brella), u-n-d(er), u-n-i(que), u-n-t(il). Umbrella comes first.',2,'Multiple Choice','GL','Compare the second letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q54_280.id,o.t,o.c,o.d FROM q54_280,(VALUES
('umbrella',true,1),('unique',false,2),('until',false,3),('under',false,4)
) o(t,c,d);

WITH q55_281 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'Which sentence should come FIRST in a paragraph about making toast?','A topic sentence or first step comes first — putting bread in the toaster is the first action.',1,'Multiple Choice','GL','What is the first step in making toast?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_281.id,o.t,o.c,o.d FROM q55_281,(VALUES
('Spread the butter evenly.',false,1),('Put the bread in the toaster.',true,2),('Wait for the toast to pop up.',false,3),('Place the toast on the plate.',false,4)
) o(t,c,d);

WITH q55_282 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'Which word signals the CONCLUSION of a paragraph?','In conclusion signals the end of a piece of writing.',1,'Multiple Choice','CEM','Which phrase signals an ending?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_282.id,o.t,o.c,o.d FROM q55_282,(VALUES
('Furthermore',false,1),('However',false,2),('In conclusion',true,3),('For example',false,4)
) o(t,c,d);

WITH q55_283 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'Which connective shows that an event happens AFTER another?','Subsequently means after or as a result — it shows time order.',2,'Multiple Choice','GL','Which word shows something happened after something else?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_283.id,o.t,o.c,o.d FROM q55_283,(VALUES
('Previously',false,1),('Subsequently',true,2),('Meanwhile',false,3),('However',false,4)
) o(t,c,d);

WITH q55_284 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'What is the correct order for a newspaper report?','Headline, then introduction (who, what, when, where), then details — this is the inverted pyramid structure.',3,'Multiple Choice','CEM','Newspaper reports lead with the most important information.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_284.id,o.t,o.c,o.d FROM q55_284,(VALUES
('Details first, then headline',false,1),('Headline, introduction, details',true,2),('Introduction, details, headline',false,3),('Details, introduction, headline',false,4)
) o(t,c,d);

WITH q55_285 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'Which connective would you use to ADD a new point?','Furthermore means in addition — it adds a new related point.',2,'Multiple Choice','GL','Which connective adds information?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_285.id,o.t,o.c,o.d FROM q55_285,(VALUES
('However',false,1),('Despite',false,2),('Furthermore',true,3),('Although',false,4)
) o(t,c,d);

WITH q55_286 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'A story should follow this basic structure. Which order is correct?','Introduction, build-up, conflict, resolution, ending is the standard narrative structure.',2,'Multiple Choice','CEM','What is the standard order of a narrative?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_286.id,o.t,o.c,o.d FROM q55_286,(VALUES
('Conflict, introduction, resolution, ending',false,1),('Introduction, build-up, conflict, resolution, ending',true,2),('Ending, introduction, conflict, resolution',false,3),('Resolution, conflict, build-up, introduction',false,4)
) o(t,c,d);

WITH q55_287 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (55,'Which sentence would BEST begin a persuasive essay?','A strong opening statement grabs attention and states a position clearly.',2,'Multiple Choice','GL','A persuasive essay opens with a clear, strong claim.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q55_287.id,o.t,o.c,o.d FROM q55_287,(VALUES
('In conclusion, we must act now.',false,1),('Mobile phones should be banned from schools.',true,2),('There are many views on this topic.',false,3),('Some people think and others disagree.',false,4)
) o(t,c,d);

WITH q56_288 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Choose the BEST adjective to describe a villain: ''The ___ witch cast a dark spell.''','Sinister means evil and threatening — the best adjective for a villain.',2,'Multiple Choice','GL','Which adjective creates the most menacing image?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_288.id,o.t,o.c,o.d FROM q56_288,(VALUES
('happy',false,1),('sinister',true,2),('tired',false,3),('young',false,4)
) o(t,c,d);

WITH q56_289 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Choose the BEST adjective: ''The ___ dragon guarded the treasure.''','Ferocious means fierce and violent — the best adjective for a dangerous dragon.',1,'Multiple Choice','CEM','Which word makes the dragon sound most dangerous?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_289.id,o.t,o.c,o.d FROM q56_289,(VALUES
('tiny',false,1),('purple',false,2),('ferocious',true,3),('quiet',false,4)
) o(t,c,d);

WITH q56_290 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Which adjective would BEST describe a storm at sea?','Tempestuous means very stormy and turbulent.',3,'Multiple Choice','GL','Which word means very stormy?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_290.id,o.t,o.c,o.d FROM q56_290,(VALUES
('gentle',false,1),('tempestuous',true,2),('peaceful',false,3),('warm',false,4)
) o(t,c,d);

WITH q56_291 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Choose the BEST adjective: ''She had a ___ smile that made everyone feel welcome.''','Warm describes a welcoming, friendly smile best.',1,'Multiple Choice','CEM','Which word best describes a smile that welcomes people?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_291.id,o.t,o.c,o.d FROM q56_291,(VALUES
('sharp',false,1),('cold',false,2),('warm',true,3),('narrow',false,4)
) o(t,c,d);

WITH q56_292 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Which adjective best describes an ancient, crumbling castle?','Decrepit means worn out and in disrepair — perfect for a crumbling castle.',3,'Multiple Choice','GL','Which word means old and falling apart?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_292.id,o.t,o.c,o.d FROM q56_292,(VALUES
('sparkling',false,1),('modern',false,2),('decrepit',true,3),('cheerful',false,4)
) o(t,c,d);

WITH q56_293 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Add the BEST adjective: ''The ___ explorer crossed the frozen tundra alone.''','Intrepid means fearlessly adventurous — perfect for an explorer.',2,'Multiple Choice','CEM','Which word describes a fearless, bold explorer?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_293.id,o.t,o.c,o.d FROM q56_293,(VALUES
('lazy',false,1),('intrepid',true,2),('nervous',false,3),('small',false,4)
) o(t,c,d);

WITH q56_294 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (56,'Which adjective creates the MOST vivid image of darkness?','Impenetrable means impossible to get through — the most powerful darkness adjective.',3,'Multiple Choice','GL','Which word makes darkness sound most complete?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q56_294.id,o.t,o.c,o.d FROM q56_294,(VALUES
('bit dark',false,1),('slightly dark',false,2),('quite dark',false,3),('impenetrable darkness',true,4)
) o(t,c,d);

WITH q57_295 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'Which sentence SHOWS loneliness rather than telling it?','Eating alone and avoiding eye contact shows loneliness through action.',2,'Multiple Choice','GL','Show don''t tell means using actions not emotions directly.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_295.id,o.t,o.c,o.d FROM q57_295,(VALUES
('He was very lonely.',false,1),('He sat alone, picking at his food, not meeting anyone''s eye.',true,2),('Loneliness overwhelmed him.',false,3),('He felt lonely at lunch.',false,4)
) o(t,c,d);

WITH q57_296 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'Which sentence SHOWS excitement?','Bouncing up and down and clapping hands are physical signs of excitement.',1,'Multiple Choice','CEM','Show excitement through physical actions.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_296.id,o.t,o.c,o.d FROM q57_296,(VALUES
('She was excited.',false,1),('She bounced up and down, clapping her hands.',true,2),('Excitement filled her.',false,3),('She felt very excited about it.',false,4)
) o(t,c,d);

WITH q57_297 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'Which sentence SHOWS fear without using the word ''fear''?','Cold sweat and scrambling backwards show fear through physical detail.',2,'Multiple Choice','GL','Use physical details to show the emotion.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_297.id,o.t,o.c,o.d FROM q57_297,(VALUES
('She was scared.',false,1),('A cold sweat broke out and she scrambled backwards.',true,2),('Fear gripped her.',false,3),('She felt frightened.',false,4)
) o(t,c,d);

WITH q57_298 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'Which sentence SHOWS sadness?','Staring at the wall and not moving are powerful physical signs of deep sadness.',2,'Multiple Choice','CEM','Show sadness through actions and behaviour.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_298.id,o.t,o.c,o.d FROM q57_298,(VALUES
('He was sad.',false,1),('He sat staring at the wall for an hour, not moving.',true,2),('Sadness hit him hard.',false,3),('He felt very sad that day.',false,4)
) o(t,c,d);

WITH q57_299 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'Which sentence SHOWS boredom?','Counting ceiling tiles and sighing show boredom through specific physical details.',1,'Multiple Choice','GL','Use specific details to show, not tell.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_299.id,o.t,o.c,o.d FROM q57_299,(VALUES
('She was bored in class.',false,1),('She counted the tiles on the ceiling for the third time and sighed.',true,2),('Boredom crept over her.',false,3),('She did not enjoy the lesson.',false,4)
) o(t,c,d);

WITH q57_300 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'What is ''show don''t tell'' in creative writing?','Show don''t tell means using actions and details to convey emotion, not stating it directly.',2,'Multiple Choice','CEM','This is a key technique in descriptive writing.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_300.id,o.t,o.c,o.d FROM q57_300,(VALUES
('Describing the weather in detail',false,1),('Using actions and details to convey emotion rather than stating it',true,2),('Writing longer sentences',false,3),('Using similes and metaphors',false,4)
) o(t,c,d);

WITH q57_301 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (57,'Which sentence SHOWS pride?','Standing tall, chin up, and a satisfied smile physically convey pride.',2,'Multiple Choice','GL','Pride can be shown through posture and expression.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q57_301.id,o.t,o.c,o.d FROM q57_301,(VALUES
('He was proud of himself.',false,1),('He stood tall, chin up, with a satisfied smile on his lips.',true,2),('He felt proud inside.',false,3),('His pride was very obvious.',false,4)
) o(t,c,d);

WITH q58_302 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Which list is in correct alphabetical order?','Brave, calm, daring, eager — B, C, D, E is correct.',1,'Multiple Choice','GL','Check the first letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_302.id,o.t,o.c,o.d FROM q58_302,(VALUES
('calm, brave, daring, eager',false,1),('brave, calm, daring, eager',true,2),('daring, brave, calm, eager',false,3),('eager, daring, calm, brave',false,4)
) o(t,c,d);

WITH q58_303 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Which word comes FIRST alphabetically? phantom, phrase, physical, philosophy','ph-a(ntom) comes before ph-h, ph-i, ph-r — phantom is first.',2,'Multiple Choice','CEM','Compare the third letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_303.id,o.t,o.c,o.d FROM q58_303,(VALUES
('phrase',false,1),('physical',false,2),('philosophy',false,3),('phantom',true,4)
) o(t,c,d);

WITH q58_304 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Which word comes LAST alphabetically? winter, wish, witch, wizard','w-i-n, w-i-s-h, w-i-t-c, w-i-z — comparing the third letter: n, s, t, z. Wizard comes last.',2,'Multiple Choice','GL','Compare the third letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_304.id,o.t,o.c,o.d FROM q58_304,(VALUES
('winter',false,1),('wish',false,2),('witch',false,3),('wizard',true,4)
) o(t,c,d);

WITH q58_305 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Arrange alphabetically: orange, olive, ocean, oak','o-a(k), o-c(ean), o-l(ive), o-r(ange). Order: oak, ocean, olive, orange.',2,'Multiple Choice','CEM','Compare the second letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_305.id,o.t,o.c,o.d FROM q58_305,(VALUES
('olive, orange, ocean, oak',false,1),('oak, ocean, olive, orange',true,2),('ocean, oak, orange, olive',false,3),('orange, olive, oak, ocean',false,4)
) o(t,c,d);

WITH q58_306 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Which word comes SECOND alphabetically? flame, flap, flat, flaw','f-l-a-m, f-l-a-p, f-l-a-t, f-l-a-w — comparing the 4th letter: m, p, t, w. Flap is second.',2,'Multiple Choice','GL','Compare the fourth letter of each word.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_306.id,o.t,o.c,o.d FROM q58_306,(VALUES
('flame',false,1),('flap',true,2),('flat',false,3),('flaw',false,4)
) o(t,c,d);

WITH q58_307 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Which comes first alphabetically? history or historic?','h-i-s-t-o-r-i vs h-i-s-t-o-r-y — comparing the 7th letter: i comes before y. Historic comes first.',3,'Multiple Choice','CEM','Compare letter by letter all the way to the difference.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_307.id,o.t,o.c,o.d FROM q58_307,(VALUES
('history',false,1),('historic',true,2),('They are the same',false,3),('Neither is a word',false,4)
) o(t,c,d);

WITH q58_308 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'Which list is sorted alphabetically?','Ant, ape, arm, art — a-n, a-p, a-r-m, a-r-t is correct.',2,'Multiple Choice','GL','Compare letter by letter from left to right.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_308.id,o.t,o.c,o.d FROM q58_308,(VALUES
('ape, ant, arm, art',false,1),('art, arm, ape, ant',false,2),('ant, ape, arm, art',true,3),('arm, ant, art, ape',false,4)
) o(t,c,d);

WITH q58_309 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (58,'What is the CORRECT position of the word ''blend'' in this list? black, blank, blast, block','b-l-a-c(k), b-l-a-n(k), b-l-a-s(t), b-l-e(nd), b-l-o(ck). Blend comes 4th — after the bl-a words, before block.',3,'Multiple Choice','CEM','Compare the third letter: a or e or o.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q58_309.id,o.t,o.c,o.d FROM q58_309,(VALUES
('1st',false,1),('3rd',false,2),('4th',true,3),('5th',false,4)
) o(t,c,d);

WITH q59_310 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (59,'Which sentence contains a simile?','As cold as ice uses ''as...as'' to make a comparison — it is a simile.',1,'Multiple Choice','GL','A simile uses like or as.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q59_310.id,o.t,o.c,o.d FROM q59_310,(VALUES
('The snow fell silently.',false,1),('Her hands were as cold as ice.',true,2),('Winter arrived that day.',false,3),('Ice covered the ground.',false,4)
) o(t,c,d);

WITH q59_311 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (59,'What is the effect of: ''He moved like a shadow, silent and unseen''?','Comparing movement to a shadow suggests stealth and invisibility.',2,'Multiple Choice','CEM','What qualities does a shadow have?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q59_311.id,o.t,o.c,o.d FROM q59_311,(VALUES
('It shows he was dark',false,1),('It suggests he moved silently and stealthily',true,2),('It shows he was invisible',false,3),('It means he was frightened',false,4)
) o(t,c,d);

WITH q59_312 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (59,'Which word shows a simile is being used?','Like and as are the key words that signal a simile.',1,'Multiple Choice','GL','Which word introduces a simile comparison?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q59_312.id,o.t,o.c,o.d FROM q59_312,(VALUES
('is',false,1),('like',true,2),('the',false,3),('and',false,4)
) o(t,c,d);

WITH q59_313 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (59,'Create a simile: ''The sun was ___ in the summer sky.''','Like a burning coin compares the sun using like — it is a simile.',2,'Multiple Choice','CEM','A simile compares using like or as.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q59_313.id,o.t,o.c,o.d FROM q59_313,(VALUES
('very hot',false,1),('like a burning coin',true,2),('a ball of fire',false,3),('extremely bright',false,4)
) o(t,c,d);

WITH q59_314 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (59,'What is the difference between a simile and a metaphor?','A simile uses like or as; a metaphor says something IS something else directly.',2,'Multiple Choice','GL','Both compare, but one uses like or as.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q59_314.id,o.t,o.c,o.d FROM q59_314,(VALUES
('They are the same thing',false,1),('A simile uses like or as; a metaphor makes a direct comparison',true,2),('A simile is stronger than a metaphor',false,3),('A metaphor uses like or as',false,4)
) o(t,c,d);

WITH q59_315 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (59,'Which sentence uses a simile INCORRECTLY?','She was a lion is a metaphor — it does not use like or as.',2,'Multiple Choice','CEM','Check that the simile actually uses like or as.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q59_315.id,o.t,o.c,o.d FROM q59_315,(VALUES
('He ran like the wind.',false,1),('She was a lion in battle.',true,2),('The water was as clear as glass.',false,3),('He ate like a horse.',false,4)
) o(t,c,d);

WITH q60_316 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'Which sentence contains a metaphor?','The moon is a lantern directly calls the moon a lantern — it is a metaphor.',1,'Multiple Choice','GL','A metaphor says something IS something else.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_316.id,o.t,o.c,o.d FROM q60_316,(VALUES
('The moon is like a lantern.',false,1),('The moon is a lantern in the sky.',true,2),('The moon shone brightly.',false,3),('The moon looked round.',false,4)
) o(t,c,d);

WITH q60_317 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'What does the metaphor ''Time is money'' mean?','This metaphor means time is valuable and should not be wasted.',2,'Multiple Choice','CEM','Think about what money and time have in common.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_317.id,o.t,o.c,o.d FROM q60_317,(VALUES
('Time can be spent at shops',false,1),('Time is valuable and should not be wasted',true,2),('Money takes a long time to earn',false,3),('Rich people have more time',false,4)
) o(t,c,d);

WITH q60_318 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'Which sentence is a metaphor?','Her voice was music is a direct comparison — a metaphor.',1,'Multiple Choice','GL','Metaphors do not use like or as.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_318.id,o.t,o.c,o.d FROM q60_318,(VALUES
('Her voice was like music.',false,1),('Her voice was music to his ears.',true,2),('She had a beautiful voice.',false,3),('Her voice sounded musical.',false,4)
) o(t,c,d);

WITH q60_319 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'Explain: ''The classroom was a zoo today.''','Calling the classroom a zoo suggests it was noisy and out of control.',2,'Multiple Choice','CEM','Think about what a zoo is like.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_319.id,o.t,o.c,o.d FROM q60_319,(VALUES
('Animals were in the classroom',false,1),('The classroom was noisy and chaotic',true,2),('Everyone was at the zoo',false,3),('The teacher liked animals',false,4)
) o(t,c,d);

WITH q60_320 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'Which sentence uses an EXTENDED metaphor?','An extended metaphor develops the same comparison across several sentences.',3,'Multiple Choice','GL','An extended metaphor continues the same comparison.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_320.id,o.t,o.c,o.d FROM q60_320,(VALUES
('Life is short.',false,1),('Life is a journey — we face crossroads, take detours and hopefully reach our destination.',true,2),('She walked slowly.',false,3),('He was tired of life.',false,4)
) o(t,c,d);

WITH q60_321 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'What effect does the metaphor ''He has a heart of stone'' create?','Heart of stone suggests the person is cold, unfeeling and hard-hearted.',2,'Multiple Choice','CEM','Think about the qualities of stone.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_321.id,o.t,o.c,o.d FROM q60_321,(VALUES
('He is very strong',false,1),('He is cold and unfeeling',true,2),('He loves rocks',false,3),('He is very heavy',false,4)
) o(t,c,d);

WITH q60_322 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (60,'Which is NOT a metaphor?','Her eyes sparkled like stars uses like — it is a simile, not a metaphor.',2,'Multiple Choice','GL','One of these uses like or as.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q60_322.id,o.t,o.c,o.d FROM q60_322,(VALUES
('His anger was a fire.',false,1),('The road was a ribbon of silver.',false,2),('Her eyes sparkled like stars.',true,3),('Life is a rollercoaster.',false,4)
) o(t,c,d);

WITH q61_323 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'What figure of speech is used in: ''The stars danced in the night sky''?','Giving stars the human action of dancing is personification.',1,'Multiple Choice','GL','Which figure of speech gives human qualities to non-human things?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_323.id,o.t,o.c,o.d FROM q61_323,(VALUES
('Simile',false,1),('Alliteration',false,2),('Personification',true,3),('Onomatopoeia',false,4)
) o(t,c,d);

WITH q61_324 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'''Peter Piper picked a peck of pickled peppers.'' What technique is used?','Repeated P sounds at the start of words is alliteration.',1,'Multiple Choice','CEM','Which technique repeats the same initial consonant sound?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_324.id,o.t,o.c,o.d FROM q61_324,(VALUES
('Onomatopoeia',false,1),('Alliteration',true,2),('Personification',false,3),('Simile',false,4)
) o(t,c,d);

WITH q61_325 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'What is ONOMATOPOEIA?','Onomatopoeia describes words that sound like the thing they describe — crash, bang, sizzle.',1,'Multiple Choice','GL','These are words whose sound imitates their meaning.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_325.id,o.t,o.c,o.d FROM q61_325,(VALUES
('Words that are spelled the same forwards and backwards',false,1),('Words that sound like the thing they describe',true,2),('Comparing two things using like',false,3),('Giving human qualities to objects',false,4)
) o(t,c,d);

WITH q61_326 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'Which word is an example of onomatopoeia?','Sizzle sounds like the noise of frying — it is onomatopoeia.',1,'Multiple Choice','CEM','Which word sounds like what it describes?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_326.id,o.t,o.c,o.d FROM q61_326,(VALUES
('Large',false,1),('Sizzle',true,2),('Beautiful',false,3),('Angry',false,4)
) o(t,c,d);

WITH q61_327 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'What figure of speech is: ''I have told you a million times!''','Saying a million times when it has not happened is hyperbole — deliberate exaggeration.',2,'Multiple Choice','GL','This figure of speech uses deliberate exaggeration for effect.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_327.id,o.t,o.c,o.d FROM q61_327,(VALUES
('Simile',false,1),('Metaphor',false,2),('Hyperbole',true,3),('Alliteration',false,4)
) o(t,c,d);

WITH q61_328 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'''The wind whispered through the trees.'' What technique is used?','Giving the wind the human ability to whisper is personification.',1,'Multiple Choice','CEM','Can wind really whisper?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_328.id,o.t,o.c,o.d FROM q61_328,(VALUES
('Simile',false,1),('Hyperbole',false,2),('Personification',true,3),('Alliteration',false,4)
) o(t,c,d);

WITH q61_329 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (61,'Which example uses HYPERBOLE?','I am so hungry I could eat a horse is clear deliberate exaggeration.',1,'Multiple Choice','GL','Hyperbole = extreme exaggeration for effect.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q61_329.id,o.t,o.c,o.d FROM q61_329,(VALUES
('She ran quickly.',false,1),('I am so hungry I could eat a horse.',true,2),('The cat sat quietly.',false,3),('He smiled at her.',false,4)
) o(t,c,d);

WITH q62_330 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (62,'Which is a FACT?','The sun is a star is verifiable — it can be proven true.',1,'Multiple Choice','GL','A fact can be proven with evidence.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q62_330.id,o.t,o.c,o.d FROM q62_330,(VALUES
('Summer is the best season.',false,1),('The sun is a star.',true,2),('Swimming is more fun than running.',false,3),('Dogs are better pets than cats.',false,4)
) o(t,c,d);

WITH q62_331 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (62,'Which is an OPINION?','Chocolate is delicious is a personal view — not everyone agrees.',1,'Multiple Choice','CEM','An opinion cannot be proven true or false.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q62_331.id,o.t,o.c,o.d FROM q62_331,(VALUES
('Water boils at 100°C at sea level.',false,1),('Chocolate is the most delicious food.',true,2),('The Amazon is the longest river.',false,3),('Elephants are mammals.',false,4)
) o(t,c,d);

WITH q62_332 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (62,'How can you identify a FACT?','Facts can be checked and verified with evidence.',2,'Multiple Choice','GL','Ask yourself: can this be proven?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q62_332.id,o.t,o.c,o.d FROM q62_332,(VALUES
('Facts use exciting language',false,1),('Facts can be verified with evidence',true,2),('Facts are always interesting',false,3),('Facts are written by experts only',false,4)
) o(t,c,d);

WITH q62_333 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (62,'Which sentence contains a FACT?','Mount Everest is the tallest mountain is verifiable and proven.',1,'Multiple Choice','CEM','Which can be checked with evidence?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q62_333.id,o.t,o.c,o.d FROM q62_333,(VALUES
('Mountains are beautiful.',false,1),('Mount Everest is the tallest mountain on Earth.',true,2),('Climbing is the best sport.',false,3),('Everyone should visit mountains.',false,4)
) o(t,c,d);

WITH q62_334 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (62,'Which source is MOST reliable for facts?','A peer-reviewed scientific journal provides verified, checked facts.',3,'Multiple Choice','GL','Which source is most carefully checked?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q62_334.id,o.t,o.c,o.d FROM q62_334,(VALUES
('A friend''s opinion',false,1),('A peer-reviewed scientific journal',true,2),('A social media post',false,3),('A celebrity interview',false,4)
) o(t,c,d);

WITH q63_335 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (63,'Read: ''She studied hard for six months, so she passed the exam.'' What is the CAUSE?','The cause is studying hard — this led to the effect of passing.',1,'Multiple Choice','GL','The cause is the reason the effect happened.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q63_335.id,o.t,o.c,o.d FROM q63_335,(VALUES
('She passed the exam',false,1),('She studied hard for six months',true,2),('She sat the exam',false,3),('She was a good student',false,4)
) o(t,c,d);

WITH q63_336 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (63,'Read: ''The road was icy, so many drivers crashed.'' What is the EFFECT?','The effect is drivers crashing — the icy road caused this.',1,'Multiple Choice','CEM','The effect is what happened as a result.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q63_336.id,o.t,o.c,o.d FROM q63_336,(VALUES
('The road was icy',false,1),('It was cold weather',false,2),('Many drivers crashed',true,3),('The council did not grit the road',false,4)
) o(t,c,d);

WITH q63_337 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (63,'Which connective word shows CAUSE AND EFFECT?','Therefore is a connective that shows a cause leading to an effect.',2,'Multiple Choice','GL','Which word introduces an effect?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q63_337.id,o.t,o.c,o.d FROM q63_337,(VALUES
('although',false,1),('meanwhile',false,2),('therefore',true,3),('furthermore',false,4)
) o(t,c,d);

WITH q63_338 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (63,'Read: ''Because the match was cancelled, the fans went home disappointed.'' Identify the effect.','The fans going home disappointed is the effect of the cancellation.',1,'Multiple Choice','CEM','The effect comes after because.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q63_338.id,o.t,o.c,o.d FROM q63_338,(VALUES
('The match was cancelled',false,1),('The fans went home disappointed',true,2),('The weather was bad',false,3),('The match was outdoors',false,4)
) o(t,c,d);

WITH q63_339 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (63,'Read: ''Forests are being cut down. As a result, many species are losing their habitat.'' What caused species to lose habitat?','The cause is forests being cut down — this destroyed the habitat.',2,'Multiple Choice','GL','What happened first that led to the loss of habitat?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q63_339.id,o.t,o.c,o.d FROM q63_339,(VALUES
('Species do not adapt',false,1),('Forests are being cut down',true,2),('There are too many animals',false,3),('The weather is changing',false,4)
) o(t,c,d);

WITH q63_340 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (63,'Which sentence clearly shows a CAUSE AND EFFECT relationship?','Since it rained, the match was postponed — since introduces the cause.',2,'Multiple Choice','CEM','Which sentence has a clear cause leading to an effect?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q63_340.id,o.t,o.c,o.d FROM q63_340,(VALUES
('It rained and then it stopped.',false,1),('Since it rained, the match was postponed.',true,2),('The match was on Saturday.',false,3),('It rained heavily all morning.',false,4)
) o(t,c,d);

WITH q64_341 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'Which sentence is a FACT?','The Pacific Ocean is the largest ocean can be verified.',1,'Multiple Choice','GL','Facts can be proven with evidence.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_341.id,o.t,o.c,o.d FROM q64_341,(VALUES
('The ocean is beautiful.',false,1),('The Pacific Ocean is the largest ocean.',true,2),('Swimming in the sea is wonderful.',false,3),('The sea is too cold for swimming.',false,4)
) o(t,c,d);

WITH q64_342 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'Which sentence is an OPINION?','Football is the greatest sport is a personal view.',1,'Multiple Choice','CEM','Opinions express personal views.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_342.id,o.t,o.c,o.d FROM q64_342,(VALUES
('Football has 11 players per team.',false,1),('A football pitch is rectangular.',false,2),('Football is the greatest sport.',true,3),('The World Cup is held every four years.',false,4)
) o(t,c,d);

WITH q64_343 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'What word in ''This is the most boring book ever'' signals an OPINION?','Most boring is a subjective judgment — it signals an opinion.',2,'Multiple Choice','GL','Which word makes this a personal view?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_343.id,o.t,o.c,o.d FROM q64_343,(VALUES
('this',false,1),('book',false,2),('most boring',true,3),('ever',false,4)
) o(t,c,d);

WITH q64_344 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'Which sentence uses a FACT to support an opinion?','Using a verifiable statistic to support a view mixes fact with opinion.',3,'Multiple Choice','CEM','Some texts use facts to support opinions.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_344.id,o.t,o.c,o.d FROM q64_344,(VALUES
('I think recycling is important because I like it.',false,1),('Recycling reduces landfill by 40%, so we must do more.',true,2),('Everyone should recycle in my opinion.',false,3),('Recycling is the best thing to do.',false,4)
) o(t,c,d);

WITH q64_345 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'Is ''Shakespeare is the greatest writer in history'' a fact or opinion?','Greatness is subjective — it is an opinion.',2,'Multiple Choice','GL','Can you prove who the greatest writer is?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_345.id,o.t,o.c,o.d FROM q64_345,(VALUES
('Fact',false,1),('Opinion',true,2),('Both',false,3),('Neither',false,4)
) o(t,c,d);

WITH q64_346 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'Which sentence is a FACT?','Water freezes at 0°C at standard pressure — this is verifiable.',1,'Multiple Choice','CEM','Which can be tested and proven?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_346.id,o.t,o.c,o.d FROM q64_346,(VALUES
('Water tastes best cold.',false,1),('Water freezes at 0°C at standard pressure.',true,2),('Swimming is better than running.',false,3),('Water is the best drink.',false,4)
) o(t,c,d);

WITH q64_347 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'A newspaper states: ''The new road is a disaster for our town.'' Is this fact or opinion?','Calling it a disaster is a judgment — it is an opinion.',2,'Multiple Choice','GL','Is disaster a measurable fact?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_347.id,o.t,o.c,o.d FROM q64_347,(VALUES
('Fact',false,1),('Opinion',true,2),('Both equally',false,3),('It depends on the newspaper',false,4)
) o(t,c,d);

WITH q64_348 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (64,'Which phrase signals that a statement is an OPINION?','In my view clearly signals that this is a personal opinion.',1,'Multiple Choice','CEM','Which phrase shows a personal view?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q64_348.id,o.t,o.c,o.d FROM q64_348,(VALUES
('Research shows that',false,1),('According to scientists',false,2),('In my view',true,3),('Studies have found that',false,4)
) o(t,c,d);


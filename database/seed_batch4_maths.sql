-- ============================================================
-- Batch 4: Maths Questions (subtopics 65-123)
-- Run AFTER:
-- SELECT setval('questions_id_seq', (SELECT MAX(id) FROM questions));
-- SELECT setval('question_options_id_seq', (SELECT MAX(id) FROM question_options));
-- ============================================================

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (65,'What is the value of the digit 3 in 835,200?','3 is in the thousands column. Value = 3,000.',2,'Numerical','GL','Count from the right: units, tens, hundreds, thousands.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (66,'Round 7,845 to the nearest hundred.','The tens digit is 4 (less than 5), so round down: 7,800.',1,'Numerical','GL','Look at the tens digit.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (66,'Round 0.867 to the nearest hundredth.','The thousandths digit is 7 (≥5), round up: 0.87.',3,'Numerical','CEM','Look at the third decimal place.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (66,'A number rounds to 5,000 to the nearest thousand. What is the smallest it could be?','The smallest number that rounds up to 5,000 is 4,500.',3,'Numerical','GL','Think about the boundary value.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (67,'What is 12.4 + 5.73?','12.40 + 5.73 = 18.13.',1,'Numerical','GL','Line up the decimal points.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (67,'What is 9.5 - 3.87?','9.50 - 3.87 = 5.63.',2,'Numerical','GL','Line up decimal points and borrow.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (67,'What is 0.6 × 0.5?','0.6 × 0.5 = 0.30 = 0.3. (6×5=30, two decimal places.)',2,'Numerical','CEM','Multiply as whole numbers then place decimal.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (67,'What is 4.8 ÷ 0.4?','4.8 ÷ 0.4 = 48 ÷ 4 = 12.',3,'Numerical','GL','Multiply both by 10 to remove the decimal.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (67,'Which is larger: 0.45 or 0.405?','0.45 = 0.450 > 0.405. So 0.45 is larger.',2,'Numerical','CEM','Compare digit by digit after the decimal point.','Batch 4');

WITH q68_0 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (68,'How many vertices does a cube have?','A cube has 8 vertices (corners).',1,'Multiple Choice','GL','Count all the corners of a cube.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q68_0.id,o.t,o.c,o.d FROM q68_0,(VALUES
('4',false,1),('6',false,2),('8',true,3),('12',false,4)
) o(t,c,d);

WITH q68_1 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (68,'Which 3D shape has only ONE face?','A sphere has one curved face and no edges or vertices.',2,'Multiple Choice','CEM','Think about the simplest 3D shape.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q68_1.id,o.t,o.c,o.d FROM q68_1,(VALUES
('Cube',false,1),('Cone',false,2),('Cylinder',false,3),('Sphere',true,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (68,'A triangular prism has how many edges?','A triangular prism has 9 edges: 3 on each triangle (6) + 3 connecting.',2,'Numerical','GL','Count: 2 triangular faces + 3 rectangles.','Batch 4');

WITH q68_2 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (68,'Which 3D shape has a circular base and comes to a point?','A cone has a circular base and an apex (point).',1,'Multiple Choice','CEM','Think about an ice cream cone.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q68_2.id,o.t,o.c,o.d FROM q68_2,(VALUES
('Cylinder',false,1),('Pyramid',false,2),('Cone',true,3),('Sphere',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (69,'How many lines of symmetry does a square have?','A square has 4 lines of symmetry: 2 through midpoints of sides, 2 through corners.',2,'Numerical','GL','Think about all the ways to fold a square.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (69,'How many lines of symmetry does an equilateral triangle have?','An equilateral triangle has 3 lines of symmetry.',1,'Numerical','CEM','Each line goes from a vertex to the midpoint of the opposite side.','Batch 4');

WITH q69_3 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (69,'Which letter has exactly ONE line of symmetry?','A has one vertical line of symmetry.',1,'Multiple Choice','GL','Think about folding each letter in half.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q69_3.id,o.t,o.c,o.d FROM q69_3,(VALUES
('S',false,1),('Z',false,2),('A',true,3),('N',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (69,'How many lines of symmetry does a rectangle (not square) have?','A non-square rectangle has 2 lines of symmetry: horizontal and vertical.',2,'Numerical','GL','A rectangle can only be folded in half two ways.','Batch 4');

WITH q69_4 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (69,'Which shape has NO lines of symmetry?','A scalene triangle has no lines of symmetry as all sides are different.',3,'Multiple Choice','CEM','Which shape has all different sides?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q69_4.id,o.t,o.c,o.d FROM q69_4,(VALUES
('Equilateral triangle',false,1),('Rectangle',false,2),('Scalene triangle',true,3),('Regular hexagon',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (69,'How many lines of symmetry does a regular pentagon have?','A regular pentagon has 5 lines of symmetry.',2,'Numerical','GL','A regular polygon has as many lines of symmetry as sides.','Batch 4');

WITH q70_5 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (70,'What is a polygon?','A polygon is a closed 2D shape with straight sides.',1,'Multiple Choice','GL','Think about what all polygons have in common.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q70_5.id,o.t,o.c,o.d FROM q70_5,(VALUES
('Any 3D shape',false,1),('A closed 2D shape with straight sides',true,2),('A shape with curved edges',false,3),('Any flat shape',false,4)
) o(t,c,d);

WITH q70_6 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (70,'What is the name of a polygon with 7 sides?','A heptagon has 7 sides.',2,'Multiple Choice','CEM','Hept = 7.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q70_6.id,o.t,o.c,o.d FROM q70_6,(VALUES
('Hexagon',false,1),('Heptagon',true,2),('Octagon',false,3),('Pentagon',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (70,'What is the sum of interior angles of a hexagon?','(6-2) × 180 = 4 × 180 = 720°.',2,'Numerical','GL','Use the formula (n-2) × 180.','Batch 4');

WITH q70_7 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (70,'Which of these is NOT a polygon?','A circle is not a polygon — it has a curved edge.',1,'Multiple Choice','GL','Polygons must have straight sides.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q70_7.id,o.t,o.c,o.d FROM q70_7,(VALUES
('Triangle',false,1),('Circle',true,2),('Pentagon',false,3),('Hexagon',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (70,'Each interior angle of a regular octagon measures how many degrees?','(8-2) × 180 = 1080 ÷ 8 = 135°.',3,'Numerical','CEM','Find total sum first, then divide by number of sides.','Batch 4');

WITH q70_8 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (70,'A regular polygon has equal sides and equal angles. Which of these is a regular polygon?','An equilateral triangle has equal sides and equal angles.',2,'Multiple Choice','GL','Which shape has all sides and all angles equal?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q70_8.id,o.t,o.c,o.d FROM q70_8,(VALUES
('Scalene triangle',false,1),('Rectangle',false,2),('Equilateral triangle',true,3),('Trapezium',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'Angles on a straight line total how many degrees?','Angles on a straight line always add up to 180°.',1,'Numerical','GL','This is a key rule to memorise.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'If one angle on a straight line is 112°, what is the other?','180 - 112 = 68°.',1,'Numerical','CEM','Angles on a straight line sum to 180°.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'Two angles on a straight line are in ratio 2:3. What is the larger angle?','Total = 180°. Larger = 3/5 × 180 = 108°.',3,'Numerical','GL','Divide 180° in the ratio given.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'Three angles on a straight line are x, 2x and 3x. Find x.','x + 2x + 3x = 180. 6x = 180. x = 30°.',3,'Numerical','CEM','Set up and solve the equation.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'One angle on a line is 35°. The other two angles are equal. Find them.','180 - 35 = 145. 145 ÷ 2 = 72.5°.',2,'Numerical','GL','Subtract the known angle then halve the remainder.','Batch 4');

WITH q71_9 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (71,'Which rule applies to angles on a straight line?','Angles on a straight line sum to 180°.',1,'Multiple Choice','CEM','This is a fundamental angle rule.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q71_9.id,o.t,o.c,o.d FROM q71_9,(VALUES
('They sum to 360°',false,1),('They sum to 90°',false,2),('They sum to 180°',true,3),('They are always equal',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (71,'Angles on a straight line are 5x and 4x. Find the value of x.','5x + 4x = 180. 9x = 180. x = 20.',2,'Numerical','GL','Add the expressions and set equal to 180.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'What is the sum of interior angles of a triangle?','The sum of angles in any triangle is always 180°.',1,'Numerical','GL','This is the most important triangle rule.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'A triangle has angles 50° and 70°. What is the third angle?','180 - 50 - 70 = 60°.',1,'Numerical','CEM','Subtract the two known angles from 180.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'What is the sum of interior angles of a quadrilateral?','A quadrilateral''s interior angles sum to 360°.',1,'Numerical','GL','Use the formula (n-2) × 180.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'A quadrilateral has angles 90°, 85°, 95° and x°. Find x.','360 - 90 - 85 - 95 = 90°.',2,'Numerical','CEM','Subtract the three known angles from 360.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'Each interior angle of a regular triangle (equilateral) measures how many degrees?','180 ÷ 3 = 60°.',1,'Numerical','GL','Divide total sum by number of angles.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'The interior angles of a pentagon sum to 540°. Four of them are 120°, 100°, 90° and 110°. Find the fifth.','540 - 120 - 100 - 90 - 110 = 120°.',2,'Numerical','CEM','Subtract all four known angles from 540.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (72,'Each interior angle of a regular hexagon measures how many degrees?','(6-2) × 180 = 720. 720 ÷ 6 = 120°.',2,'Numerical','GL','Find total sum first, then divide by number of sides.','Batch 4');

WITH q73_10 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (73,'How many sides does a quadrilateral have?','Quadrilateral means four sides.',1,'Multiple Choice','GL','Quad = four.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q73_10.id,o.t,o.c,o.d FROM q73_10,(VALUES
('3',false,1),('4',true,2),('5',false,3),('6',false,4)
) o(t,c,d);

WITH q73_11 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (73,'What is a trapezium?','A trapezium has exactly one pair of parallel sides.',2,'Multiple Choice','CEM','It has one pair of parallel sides.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q73_11.id,o.t,o.c,o.d FROM q73_11,(VALUES
('A shape with four equal sides',false,1),('A shape with one pair of parallel sides',true,2),('A shape with no parallel sides',false,3),('A shape with two pairs of parallel sides',false,4)
) o(t,c,d);

WITH q73_12 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (73,'Which shape has all four sides equal AND four right angles?','A square has four equal sides and four right angles.',1,'Multiple Choice','GL','Which shape is both equilateral and has right angles?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q73_12.id,o.t,o.c,o.d FROM q73_12,(VALUES
('Rectangle',false,1),('Rhombus',false,2),('Square',true,3),('Parallelogram',false,4)
) o(t,c,d);

WITH q73_13 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (73,'What is the difference between a rhombus and a square?','A rhombus has four equal sides but its angles are not necessarily right angles.',2,'Multiple Choice','CEM','Both have equal sides — what is different?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q73_13.id,o.t,o.c,o.d FROM q73_13,(VALUES
('A rhombus has more sides',false,1),('A square has four right angles; a rhombus does not necessarily',true,2),('A rhombus has curved sides',false,3),('A square has more sides',false,4)
) o(t,c,d);

WITH q73_14 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (73,'Which 2D shape has no corners or vertices?','A circle has no corners or straight edges.',1,'Multiple Choice','GL','Which shape is completely round?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q73_14.id,o.t,o.c,o.d FROM q73_14,(VALUES
('Triangle',false,1),('Square',false,2),('Pentagon',false,3),('Circle',true,4)
) o(t,c,d);

WITH q74_15 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (74,'What is a reflex angle?','A reflex angle is greater than 180° and less than 360°.',1,'Multiple Choice','GL','Reflex angles are the ''big'' angles.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q74_15.id,o.t,o.c,o.d FROM q74_15,(VALUES
('Less than 90°',false,1),('Exactly 90°',false,2),('Between 90° and 180°',false,3),('Greater than 180°',true,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (74,'Two angles are vertically opposite. One is 65°. What is the other?','Vertically opposite angles are equal. The other angle is also 65°.',1,'Numerical','CEM','Vertically opposite angles are always equal.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A cube has side length 4 cm. What is its volume?','Volume = 4 × 4 × 4 = 64 cm³.',1,'Numerical','GL','Volume of cube = side³.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A cuboid is 5 cm × 3 cm × 2 cm. What is its volume?','Volume = 5 × 3 × 2 = 30 cm³.',1,'Numerical','CEM','Volume = length × width × height.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A box is 10 cm long, 6 cm wide and 4 cm tall. What is its volume?','Volume = 10 × 6 × 4 = 240 cm³.',2,'Numerical','GL','Volume = l × w × h.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A cuboid has volume 120 cm³. Its length is 10 cm and width is 4 cm. What is the height?','120 = 10 × 4 × h. 120 = 40h. h = 3 cm.',2,'Numerical','CEM','Rearrange: h = volume ÷ (length × width).','Batch 4');

WITH q75_16 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (75,'Which unit is used for volume?','Volume is measured in cubic units such as cm³.',1,'Multiple Choice','GL','Volume is a 3D measurement.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q75_16.id,o.t,o.c,o.d FROM q75_16,(VALUES
('cm',false,1),('cm²',false,2),('cm³',true,3),('cm⁴',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'Two cuboids are stacked. First is 4×3×2 cm, second is 4×3×3 cm. What is the total volume?','24 + 36 = 60 cm³.',2,'Numerical','GL','Calculate each volume then add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (75,'A swimming pool is 25 m long, 10 m wide and 2 m deep. What is its volume in m³?','25 × 10 × 2 = 500 m³.',3,'Numerical','CEM','Volume = l × w × h.','Batch 4');

WITH q76_17 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (76,'What are the coordinates of the origin?','The origin is where the axes cross: (0, 0).',1,'Multiple Choice','GL','The origin is where x and y axes meet.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q76_17.id,o.t,o.c,o.d FROM q76_17,(VALUES
('(1,1)',false,1),('(0,1)',false,2),('(0,0)',true,3),('(1,0)',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (76,'Point A is at (2,3) and point B is at (6,3). What is the distance AB?','Both points have y=3. Distance = 6-2 = 4 units.',2,'Numerical','CEM','Points on the same horizontal line: subtract x values.','Batch 4');

WITH q76_18 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (76,'A point at (-3, 4) is in which quadrant?','Negative x, positive y = second quadrant.',2,'Multiple Choice','GL','Q1:(+,+) Q2:(-,+) Q3:(-,-) Q4:(+,-)','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q76_18.id,o.t,o.c,o.d FROM q76_18,(VALUES
('First',false,1),('Second',true,2),('Third',false,3),('Fourth',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (76,'The midpoint of (2,4) and (6,8) is?','Midpoint = ((2+6)/2, (4+8)/2) = (4, 6).',3,'Numerical','CEM','Midpoint = average of x values, average of y values.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (77,'What is 37 × 24?','37 × 24 = 37 × 20 + 37 × 4 = 740 + 148 = 888.',2,'Numerical','GL','Split: 37 × 20 + 37 × 4.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (77,'A box holds 36 items. How many items are in 45 boxes?','36 × 45 = 36 × 40 + 36 × 5 = 1440 + 180 = 1620.',3,'Numerical','CEM','Split 45 into 40 + 5.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'What is 5,678 + 4,325?','5678 + 4325 = 10,003.',1,'Numerical','GL','Add column by column.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'A school has 342 boys and 389 girls. How many pupils total?','342 + 389 = 731.',1,'Numerical','CEM','Add the two numbers.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'What is 2,999 + 3,001?','2999 + 3001 = 6,000.',1,'Numerical','GL','Round one, adjust the other.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'Three friends collect £4.65, £3.20 and £5.15. How much in total?','4.65 + 3.20 + 5.15 = £13.00.',2,'Numerical','CEM','Add all three amounts.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (78,'What is 456 + 789 + 123?','456 + 789 = 1245. 1245 + 123 = 1368.',2,'Numerical','GL','Add two at a time.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (79,'What is 6,000 - 3,456?','6000 - 3456 = 2,544.',2,'Numerical','GL','Borrow carefully from thousands.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (79,'A cinema has 850 seats. 387 are sold. How many remain?','850 - 387 = 463.',1,'Numerical','CEM','Subtract sold seats from total.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (79,'What is 10,000 - 4,637?','10000 - 4637 = 5,363.',2,'Numerical','GL','Borrow from ten-thousands.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (79,'Sam has £20.00 and spends £7.65. How much change?','20.00 - 7.65 = £12.35.',1,'Numerical','CEM','Subtract the amount spent.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (79,'What is 5,423 - 2,879?','5423 - 2879 = 2,544.',2,'Numerical','GL','Column subtraction with borrowing.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (80,'What is 952 ÷ 8?','952 ÷ 8 = 119.',2,'Numerical','GL','Use short division.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (80,'Share 504 equally among 6. How many each?','504 ÷ 6 = 84.',1,'Numerical','CEM','Divide by 6.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (80,'What is 1,260 ÷ 7?','1260 ÷ 7 = 180.',2,'Numerical','GL','Use the 7 times table to work backwards.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (80,'A rope 9.6 m long is cut into pieces of 0.8 m. How many pieces?','9.6 ÷ 0.8 = 96 ÷ 8 = 12.',3,'Numerical','CEM','Multiply both by 10 to remove the decimal.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (80,'What is 3,600 ÷ 12?','3600 ÷ 12 = 300.',1,'Numerical','GL','Divide by 12.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (81,'Calculate: 5 + 3 × 4','Multiplication first: 3 × 4 = 12. Then 5 + 12 = 17.',1,'Numerical','GL','BODMAS: multiplication before addition.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (81,'Calculate: (8 + 2) × 3 - 5','Brackets first: (8+2)=10. Then 10×3=30. Then 30-5=25.',2,'Numerical','CEM','Work through BODMAS step by step.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (81,'Calculate: 20 - 4 × 3 + 2','Multiplication first: 4×3=12. Then 20-12+2=10.',2,'Numerical','GL','BODMAS: multiplication before add/subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (81,'Calculate: 36 ÷ (3 + 3) × 2','Brackets: 3+3=6. Division: 36÷6=6. Multiply: 6×2=12.',2,'Numerical','CEM','Brackets first, then left to right for ÷ and ×.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (81,'Calculate: 4² + 3 × 5','Indices first: 4²=16. Multiply: 3×5=15. Add: 16+15=31.',3,'Numerical','GL','BODMAS: indices (powers) come before multiply.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (81,'Calculate: 100 ÷ 4 + 6 × 3','Division: 100÷4=25. Multiply: 6×3=18. Add: 25+18=43.',3,'Numerical','CEM','Do ÷ and × before + and -.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (82,'A bar chart shows sales: Mon=20, Tue=35, Wed=15, Thu=40, Fri=30. What is the total?','20+35+15+40+30 = 140.',1,'Numerical','GL','Add all the bar values.','Batch 4');

WITH q82_19 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (82,'In a pie chart representing 360° total, a sector of 90° represents what fraction?','90/360 = 1/4.',1,'Multiple Choice','CEM','Divide sector angle by 360.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q82_19.id,o.t,o.c,o.d FROM q82_19,(VALUES
('1/2',false,1),('1/4',true,2),('1/3',false,3),('1/6',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (82,'A line graph shows temperature: 8am=5°C, 10am=9°C, 12pm=14°C, 2pm=17°C. What is the rise from 8am to 2pm?','17 - 5 = 12°C.',1,'Numerical','GL','Subtract the starting value from the ending value.','Batch 4');

WITH q82_20 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (82,'In a pie chart of 360° total, a sector of 120° shows what percentage?','120/360 × 100 = 33.3%.',2,'Multiple Choice','GL','Divide sector by 360 and multiply by 100.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q82_20.id,o.t,o.c,o.d FROM q82_20,(VALUES
('20%',false,1),('25%',false,2),('33.3%',true,3),('40%',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (82,'A bar chart shows 4 colours: red=12, blue=18, green=9, yellow=15. How many more blue than green?','18 - 9 = 9.',1,'Numerical','CEM','Subtract green from blue.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (82,'In a pictogram where each symbol = 5, a row with 7 symbols represents how many?','7 × 5 = 35.',1,'Numerical','GL','Multiply the number of symbols by the scale.','Batch 4');

WITH q82_21 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (82,'Which type of graph is BEST for showing change over time?','Line graphs are ideal for showing trends and changes over time.',2,'Multiple Choice','CEM','Think about which graph type shows movement over time.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q82_21.id,o.t,o.c,o.d FROM q82_21,(VALUES
('Bar chart',false,1),('Pie chart',false,2),('Line graph',true,3),('Pictogram',false,4)
) o(t,c,d);

WITH q83_22 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (83,'Calculate: 1/6 + 1/6','Same denominator: 1/6 + 1/6 = 2/6 = 1/3.',1,'Multiple Choice','GL','Add numerators, keep denominator.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q83_22.id,o.t,o.c,o.d FROM q83_22,(VALUES
('2/12',false,1),('2/6',false,2),('1/3',true,3),('1/6',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (83,'Calculate: 3/8 + 1/4','Convert: 1/4 = 2/8. Then 3/8 + 2/8 = 5/8.',2,'Numerical','GL','Convert to the same denominator first.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (83,'Calculate: 2/3 + 3/4','LCD = 12. 8/12 + 9/12 = 17/12 = 1 5/12.',3,'Numerical','CEM','Find the lowest common denominator.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (83,'Calculate: 1/2 + 1/3 + 1/6','LCD = 6. 3/6 + 2/6 + 1/6 = 6/6 = 1.',2,'Numerical','GL','Convert all to sixths.','Batch 4');

WITH q84_23 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (84,'Which fraction is equivalent to 2/3?','2/3 × 4/4 = 8/12.',1,'Multiple Choice','GL','Multiply numerator and denominator by the same number.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q84_23.id,o.t,o.c,o.d FROM q84_23,(VALUES
('4/9',false,1),('6/9',true,2),('4/6',false,3),('8/12',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (84,'Fill in the missing number: 3/4 = ?/20','3/4 × 5/5 = 15/20.',1,'Numerical','CEM','What do you multiply 4 by to get 20?','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (84,'Fill in the missing number: ?/6 = 4/12','4/12 = 2/6. Missing number = 2.',1,'Numerical','GL','Simplify 4/12 first.','Batch 4');

WITH q84_24 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (84,'Which of these fractions is NOT equivalent to 1/2?','3/5 is not equivalent to 1/2.',1,'Multiple Choice','CEM','Which cannot be simplified to 1/2?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q84_24.id,o.t,o.c,o.d FROM q84_24,(VALUES
('2/4',false,1),('4/8',false,2),('3/5',true,3),('5/10',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (84,'Write 12/18 in its simplest form.','HCF of 12 and 18 is 6. 12÷6=2, 18÷6=3. Answer: 2/3.',2,'Numerical','GL','Divide both by their HCF.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (84,'Fill in the missing number: 5/8 = 25/?','5 × 5 = 25, so denominator = 8 × 5 = 40.',2,'Numerical','CEM','What do you multiply 5 by to get 25?','Batch 4');

WITH q85_25 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Convert 7/4 to a mixed number.','7 ÷ 4 = 1 remainder 3. So 7/4 = 1 3/4.',1,'Multiple Choice','GL','Divide numerator by denominator.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_25.id,o.t,o.c,o.d FROM q85_25,(VALUES
('1 1/4',false,1),('1 3/4',true,2),('2 1/4',false,3),('1 2/4',false,4)
) o(t,c,d);

WITH q85_26 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Convert 11/3 to a mixed number.','11 ÷ 3 = 3 remainder 2. So 11/3 = 3 2/3.',1,'Multiple Choice','CEM','Divide and find the remainder.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_26.id,o.t,o.c,o.d FROM q85_26,(VALUES
('3 1/3',false,1),('3 2/3',true,2),('4 1/3',false,3),('2 2/3',false,4)
) o(t,c,d);

WITH q85_27 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Convert 2 3/5 to an improper fraction.','2 × 5 + 3 = 13. So 2 3/5 = 13/5.',1,'Multiple Choice','GL','Multiply whole number by denominator, add numerator.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_27.id,o.t,o.c,o.d FROM q85_27,(VALUES
('11/5',false,1),('13/5',true,2),('10/5',false,3),('7/5',false,4)
) o(t,c,d);

WITH q85_28 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Convert 3 1/4 to an improper fraction.','3 × 4 + 1 = 13. So 3 1/4 = 13/4.',1,'Multiple Choice','CEM','Multiply whole number by denominator, add numerator.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_28.id,o.t,o.c,o.d FROM q85_28,(VALUES
('12/4',false,1),('13/4',true,2),('9/4',false,3),('7/4',false,4)
) o(t,c,d);

WITH q85_29 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Which improper fraction equals 2 1/2?','2 × 2 + 1 = 5. So 2 1/2 = 5/2.',1,'Multiple Choice','GL','Multiply whole by denominator and add numerator.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_29.id,o.t,o.c,o.d FROM q85_29,(VALUES
('4/2',false,1),('5/2',true,2),('3/2',false,3),('6/2',false,4)
) o(t,c,d);

WITH q85_30 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Convert 15/4 to a mixed number.','15 ÷ 4 = 3 remainder 3. So 15/4 = 3 3/4.',2,'Multiple Choice','CEM','Divide and find the remainder.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_30.id,o.t,o.c,o.d FROM q85_30,(VALUES
('3 1/4',false,1),('3 2/4',false,2),('3 3/4',true,3),('4 1/4',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (85,'Convert 4 2/7 to an improper fraction.','4 × 7 + 2 = 30. Answer: 30/7.',2,'Numerical','GL','Multiply whole number by denominator, add numerator.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (85,'Convert 19/6 to a mixed number.','19 ÷ 6 = 3 remainder 1. Answer: 3 1/6.',2,'Numerical','CEM','Divide numerator by denominator.','Batch 4');

WITH q85_31 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (85,'Which is larger: 7/3 or 2 1/3?','7/3 = 2 1/3. They are equal.',3,'Multiple Choice','GL','Convert both to the same form to compare.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q85_31.id,o.t,o.c,o.d FROM q85_31,(VALUES
('7/3 is larger',false,1),('2 1/3 is larger',false,2),('They are equal',true,3),('Cannot compare',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'A bag has 24 sweets. Tom eats 1/3. How many does he eat?','1/3 × 24 = 8 sweets.',1,'Numerical','GL','Find one third of 24.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'A class has 30 pupils. 2/5 are girls. How many boys?','Girls = 2/5 × 30 = 12. Boys = 30 - 12 = 18.',2,'Numerical','CEM','Find the number of girls first, then subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'A journey is 120 km. After 3/4 of the journey, how far has been travelled?','3/4 × 120 = 90 km.',1,'Numerical','GL','Find three quarters of 120.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'A recipe needs 3/4 cup of sugar. If you make 1.5 times the recipe, how much sugar?','3/4 × 1.5 = 1.125 = 1 1/8 cups.',3,'Numerical','CEM','Multiply the fraction by 1.5.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'A tank is 5/8 full. It holds 400 litres when full. How many litres is in it?','5/8 × 400 = 250 litres.',2,'Numerical','GL','Find five eighths of 400.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'Jake spends 1/4 of his £40 on lunch and 1/5 on transport. How much does he spend in total?','1/4 × 40 = 10. 1/5 × 40 = 8. Total = £18.',2,'Numerical','CEM','Find each fraction separately then add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (86,'A wall is 3/5 painted. If the wall is 15 m² in total, what area remains to be painted?','Painted = 3/5 × 15 = 9 m². Remaining = 15 - 9 = 6 m².',2,'Numerical','GL','Find the painted area, then subtract from total.','Batch 4');

WITH q87_32 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'A circle is divided into 8 equal parts. 5 are shaded. What fraction is shaded?','5 parts out of 8 total = 5/8.',1,'Multiple Choice','GL','Count shaded parts over total parts.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_32.id,o.t,o.c,o.d FROM q87_32,(VALUES
('3/8',false,1),('5/8',true,2),('5/3',false,3),('8/5',false,4)
) o(t,c,d);

WITH q87_33 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'A bar is divided into 5 equal parts. 2 are shaded. What fraction is NOT shaded?','5 - 2 = 3 unshaded. 3/5 is unshaded.',1,'Multiple Choice','CEM','Count the unshaded parts.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_33.id,o.t,o.c,o.d FROM q87_33,(VALUES
('2/5',false,1),('3/5',true,2),('2/3',false,3),('1/5',false,4)
) o(t,c,d);

WITH q87_34 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'Two fraction bars show 1/2 and 2/4. What is true?','1/2 = 2/4. They are equivalent fractions.',1,'Multiple Choice','GL','Are these fractions equal?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_34.id,o.t,o.c,o.d FROM q87_34,(VALUES
('1/2 is greater',false,1),('2/4 is greater',false,2),('They are equal',true,3),('Cannot compare',false,4)
) o(t,c,d);

WITH q87_35 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (87,'A number line from 0 to 1 has a mark at the midpoint. What fraction does this represent?','The midpoint between 0 and 1 is 1/2.',1,'Multiple Choice','CEM','What is the midpoint of 0 and 1?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q87_35.id,o.t,o.c,o.d FROM q87_35,(VALUES
('1/4',false,1),('1/3',false,2),('1/2',true,3),('2/3',false,4)
) o(t,c,d);

WITH q88_36 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (88,'Calculate: 5/8 - 2/8','Same denominator: 5/8 - 2/8 = 3/8.',1,'Multiple Choice','GL','Subtract numerators, keep denominator.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q88_36.id,o.t,o.c,o.d FROM q88_36,(VALUES
('3/0',false,1),('3/8',true,2),('7/8',false,3),('3/16',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (88,'Calculate: 3/4 - 1/3','LCD = 12. 9/12 - 4/12 = 5/12.',2,'Numerical','GL','Find lowest common denominator first.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (88,'Calculate: 1 - 2/5','1 = 5/5. 5/5 - 2/5 = 3/5.',1,'Numerical','CEM','Convert 1 to a fraction with denominator 5.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (88,'Calculate: 2 1/2 - 1 3/4','Convert: 5/2 - 7/4 = 10/4 - 7/4 = 3/4.',3,'Numerical','GL','Convert to improper fractions first.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (88,'Calculate: 7/8 - 1/4','Convert: 7/8 - 2/8 = 5/8.',1,'Numerical','CEM','Convert 1/4 to eighths.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (88,'Calculate: 5/6 - 1/2','Convert: 5/6 - 3/6 = 2/6 = 1/3.',2,'Numerical','GL','Convert 1/2 to sixths.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (88,'A jug is 3/4 full. After pouring out 1/3, what fraction remains?','3/4 - 1/3. LCD=12. 9/12 - 4/12 = 5/12.',3,'Numerical','CEM','Find the LCD and subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (89,'Convert 4.2 km to metres.','4.2 × 1000 = 4,200 m.',1,'Numerical','GL','Multiply km by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (89,'Convert 850 cm to metres.','850 ÷ 100 = 8.5 m.',1,'Numerical','CEM','Divide cm by 100.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (89,'Convert 3 miles to km. (1 mile ≈ 1.6 km)','3 × 1.6 = 4.8 km.',2,'Numerical','GL','Multiply by 1.6.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (89,'A ribbon is 2.5 m long. How many 25 cm pieces can be cut?','2.5 m = 250 cm. 250 ÷ 25 = 10 pieces.',2,'Numerical','CEM','Convert to cm first, then divide.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (90,'Convert 3.8 kg to grams.','3.8 × 1000 = 3,800 g.',1,'Numerical','GL','Multiply kg by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (90,'Convert 4,500 g to kilograms.','4500 ÷ 1000 = 4.5 kg.',1,'Numerical','CEM','Divide g by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (90,'A parcel weighs 1.25 kg. How many grams is this?','1.25 × 1000 = 1,250 g.',1,'Numerical','GL','Multiply kg by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (90,'8 identical books weigh 2 kg total. How many grams does one book weigh?','2000 g ÷ 8 = 250 g.',2,'Numerical','CEM','Convert to grams, then divide.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'A cuboid fish tank is 50 cm × 30 cm × 20 cm. What is its volume in cm³?','50 × 30 × 20 = 30,000 cm³.',2,'Numerical','GL','Volume = l × w × h.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'A cube has volume 64 cm³. What is the side length?','∛64 = 4 cm.',2,'Numerical','CEM','Cube root of the volume.','Batch 4');

WITH q91_37 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (91,'1 litre = how many cm³?','1 litre = 1,000 cm³.',2,'Multiple Choice','GL','This is a key unit conversion to know.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q91_37.id,o.t,o.c,o.d FROM q91_37,(VALUES
('10 cm³',false,1),('100 cm³',false,2),('1,000 cm³',true,3),('10,000 cm³',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'A tank has volume 2,400 cm³. It is 20 cm long and 12 cm wide. How tall is it?','2400 = 20 × 12 × h = 240h. h = 10 cm.',2,'Numerical','CEM','Divide volume by (length × width).','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'A box is 8 cm × 6 cm × 5 cm. How many 1 cm³ cubes will fit inside?','8 × 6 × 5 = 240 cubes.',1,'Numerical','GL','Volume = l × w × h.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'Two boxes: A is 4×3×2 cm, B is 3×3×3 cm. Which has the greater volume? By how much?','A = 24, B = 27. B is greater by 3 cm³.',2,'Numerical','CEM','Calculate both volumes and compare.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (91,'A container holds 5 litres. How many cm³ is this?','5 × 1000 = 5,000 cm³.',1,'Numerical','GL','1 litre = 1,000 cm³.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'Convert 3.5 litres to millilitres.','3.5 × 1000 = 3,500 ml.',1,'Numerical','GL','Multiply litres by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'Convert 750 ml to litres.','750 ÷ 1000 = 0.75 litres.',1,'Numerical','CEM','Divide ml by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'A bottle holds 330 ml. How many bottles make 1 litre? (Give to 1 decimal place)','1000 ÷ 330 ≈ 3.0 bottles.',3,'Numerical','GL','Divide 1000 ml by 330.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'A recipe needs 250 ml of milk. How many litres is this?','250 ÷ 1000 = 0.25 litres.',1,'Numerical','CEM','Divide ml by 1000.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'A jug holds 2.4 litres. How many 200 ml glasses can be filled?','2.4 × 1000 = 2400 ml. 2400 ÷ 200 = 12 glasses.',2,'Numerical','GL','Convert to ml first, then divide.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'Which is more: 1.5 litres or 1,600 ml?','1.5 litres = 1,500 ml < 1,600 ml. 1,600 ml is more.',2,'Numerical','CEM','Convert to the same unit.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (92,'A tank holds 40 litres. If 12,500 ml is removed, how many litres remain?','40,000 - 12,500 = 27,500 ml = 27.5 litres.',3,'Numerical','GL','Convert everything to ml or litres, then subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (93,'Find the area of a triangle with base 12 cm and height 8 cm.','Area = 1/2 × 12 × 8 = 48 cm².',1,'Numerical','GL','Area of triangle = 1/2 × base × height.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (93,'A rectangle is 11 cm × 6 cm. What is its area?','11 × 6 = 66 cm².',1,'Numerical','CEM','Area = length × width.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (93,'A square has area 49 cm². What is its side length?','√49 = 7 cm.',2,'Numerical','GL','Square root of the area.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (93,'An L-shape: a 10×8 rectangle minus a 4×3 corner cut out. What is the area?','80 - 12 = 68 cm².',2,'Numerical','CEM','Total area minus cut-out.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (93,'A parallelogram has base 9 cm and perpendicular height 5 cm. What is its area?','Area = base × height = 9 × 5 = 45 cm².',3,'Numerical','GL','Area of parallelogram = base × perpendicular height.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (94,'Convert 11:45 pm to 24-hour clock.','11:45 pm + 12 = 23:45.',1,'Numerical','GL','Add 12 for pm times.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (94,'Convert 06:30 in 24-hour to 12-hour time.','06:30 is before noon = 6:30 am.',1,'Numerical','CEM','Hours under 12 are am.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (94,'How many minutes between 13:40 and 14:15?','14:15 - 13:40 = 35 minutes.',1,'Numerical','GL','Count on from 13:40 to 14:15.','Batch 4');

WITH q94_38 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (94,'Which is the same as 20:00?','20:00 - 12 = 8:00 pm.',1,'Multiple Choice','CEM','Subtract 12 from hours above 12.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q94_38.id,o.t,o.c,o.d FROM q94_38,(VALUES
('8:00 am',false,1),('8:00 pm',true,2),('20 minutes past noon',false,3),('8:20 pm',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (94,'A train departs at 08:45 and arrives at 11:20. How long is the journey?','08:45 to 11:20 = 2 hours 35 minutes.',2,'Numerical','GL','Count hours then minutes.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (94,'Convert 3:15 pm to 24-hour clock.','3:15 pm + 12 = 15:15.',1,'Numerical','CEM','Add 12 for pm times.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (95,'A film starts at 7:30 pm and lasts 2 hours 45 minutes. When does it end?','7:30 + 2:45 = 10:15 pm.',1,'Numerical','GL','Add hours and minutes separately.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (95,'A train journey starts at 09:20 and ends at 12:05. How long?','09:20 to 12:05 = 2 hours 45 minutes.',2,'Numerical','CEM','Count hours then minutes.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (95,'A show lasts 1 hour 35 minutes. If it starts at 6:45 pm, when does it end?','6:45 + 1:35 = 8:20 pm.',2,'Numerical','GL','Add time carefully.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (95,'How many minutes in 2 hours and 25 minutes?','2 × 60 + 25 = 145 minutes.',1,'Numerical','CEM','Convert hours to minutes and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (95,'A match lasts 90 minutes. It starts at 3:15 pm. When does it end?','3:15 + 90 minutes = 3:15 + 1:30 = 4:45 pm.',1,'Numerical','GL','Convert 90 minutes to 1 hour 30 minutes.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (95,'A task takes 3 hours 20 minutes. If it starts at 10:50 am, when does it finish?','10:50 + 3:20 = 14:10 = 2:10 pm.',2,'Numerical','CEM','Add hours and minutes, handle overflow.','Batch 4');

WITH q96_39 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (96,'The minute hand points to 3 and the hour hand is between 8 and 9. What time is it?','Minute hand at 3 = 15 minutes past. Hour hand between 8 and 9 = 8:15.',1,'Multiple Choice','GL','Minute hand at 3 = 15 minutes.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q96_39.id,o.t,o.c,o.d FROM q96_39,(VALUES
('3:08',false,1),('8:15',true,2),('9:15',false,3),('8:03',false,4)
) o(t,c,d);

WITH q96_40 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (96,'The clock shows quarter to seven. Which is correct?','Quarter to 7 = 15 minutes before 7 = 6:45.',1,'Multiple Choice','CEM','Quarter to = 15 minutes before the hour.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q96_40.id,o.t,o.c,o.d FROM q96_40,(VALUES
('7:15',false,1),('7:45',false,2),('6:45',true,3),('6:15',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (97,'How many days in a non-leap year?','A non-leap year has 365 days.',1,'Numerical','GL','Standard years have 365 days.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (97,'If 1st September is a Monday, what day is 15th September?','1 Sep = Monday. 15 Sep = 1 + 14 days = 2 weeks later = Monday.',2,'Numerical','CEM','14 days = 2 weeks = same day.','Batch 4');

WITH q97_41 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (97,'Which months have 30 days?','April, June, September and November have 30 days.',2,'Multiple Choice','GL','Use the knuckle method to remember.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q97_41.id,o.t,o.c,o.d FROM q97_41,(VALUES
('January, March, May',false,1),('April, June, September, November',true,2),('February, April, June',false,3),('March, July, October, December',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (97,'How many weeks in a year?','365 ÷ 7 = 52 weeks and 1 day.',2,'Numerical','CEM','Divide days by 7.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (97,'A project starts 10 March and ends 2 April. How many days does it last?','10 March to 31 March = 21 days. 1-2 April = 2 days. Total = 23 days.',3,'Numerical','GL','Count days in each month separately.','Batch 4');

WITH q97_42 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (97,'In a leap year, how many days does February have?','February has 29 days in a leap year.',1,'Multiple Choice','CEM','Leap years add an extra day to February.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q97_42.id,o.t,o.c,o.d FROM q97_42,(VALUES
('27',false,1),('28',false,2),('29',true,3),('30',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (97,'What day of the week is 7 days after a Wednesday?','7 days after Wednesday = Wednesday.',1,'Numerical','GL','7 days = one full week.','Batch 4');

WITH q98_43 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (98,'A digital clock shows 14:30. What is this in 12-hour time?','14:30 - 12 = 2:30 pm.',1,'Multiple Choice','GL','Subtract 12 from hours above 12.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q98_43.id,o.t,o.c,o.d FROM q98_43,(VALUES
('2:30 am',false,1),('2:30 pm',true,2),('14:30 am',false,3),('4:30 pm',false,4)
) o(t,c,d);

WITH q98_44 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (98,'A digital clock shows 07:15. What is this in 12-hour time?','07:15 is before noon = 7:15 am.',1,'Multiple Choice','CEM','Hours below 12 are am.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q98_44.id,o.t,o.c,o.d FROM q98_44,(VALUES
('7:15 pm',false,1),('7:15 am',true,2),('19:15',false,3),('5:15 am',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (98,'A digital clock shows 09:45. What time will it show in 2 hours 30 minutes?','09:45 + 2:30 = 12:15.',1,'Numerical','GL','Add hours and minutes carefully.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (98,'A digital clock shows 23:55. What time will it show in 10 minutes?','23:55 + 10 minutes = 00:05 (midnight rolls over).',3,'Numerical','CEM','The clock rolls over at 00:00.','Batch 4');

WITH q98_45 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (98,'Which digital time shows half past four in the afternoon?','Half past four pm = 4:30 pm = 16:30 in 24-hour.',1,'Multiple Choice','GL','Half past four pm is 16:30 in 24-hour.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q98_45.id,o.t,o.c,o.d FROM q98_45,(VALUES
('04:30',false,1),('16:30',true,2),('14:30',false,3),('17:30',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (98,'A digital clock shows 18:20. How many minutes until 19:00?','19:00 - 18:20 = 40 minutes.',1,'Numerical','CEM','Count on from 18:20 to 19:00.','Batch 4');

WITH q98_46 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (98,'What does 00:00 represent on a digital clock?','00:00 is midnight — the start of a new day.',1,'Multiple Choice','GL','Think about what comes after 23:59.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q98_46.id,o.t,o.c,o.d FROM q98_46,(VALUES
('Noon',false,1),('Midnight',true,2),('1 am',false,3),('End of the day',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (98,'A digital clock shows 11:50 am. What time will it show 20 minutes later?','11:50 am + 20 minutes = 12:10 pm.',2,'Numerical','CEM','Pass through noon carefully.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (98,'How many minutes between 10:15 am and 11:00 am on a digital clock?','11:00 - 10:15 = 45 minutes.',1,'Numerical','GL','Count on from 10:15 to 11:00.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (99,'What is £3.45 + £2.78?','3.45 + 2.78 = £6.23.',1,'Numerical','GL','Add the pounds and pence.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (99,'A book costs £4.99 and a pen costs £1.50. What is the total?','4.99 + 1.50 = £6.49.',1,'Numerical','CEM','Add the two prices.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (99,'Three items cost £2.30, £1.85 and £3.45. What is the total?','2.30 + 1.85 + 3.45 = £7.60.',2,'Numerical','GL','Add all three amounts.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (99,'Maya has £15.00 and earns £7.50 more. How much does she have?','15.00 + 7.50 = £22.50.',1,'Numerical','CEM','Add the two amounts.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (99,'A coat costs £34.99 and shoes cost £27.50. What is the total cost?','34.99 + 27.50 = £62.49.',2,'Numerical','GL','Add the two prices.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (99,'Tom saves £12.75 in January, £8.40 in February and £15.25 in March. How much in total?','12.75 + 8.40 + 15.25 = £36.40.',2,'Numerical','CEM','Add all three amounts.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (100,'A toy costs £8.75. You pay with £10. What change do you receive?','10.00 - 8.75 = £1.25.',1,'Numerical','GL','Subtract the price from the amount paid.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (100,'Jake has £25.00 and spends £13.60. How much is left?','25.00 - 13.60 = £11.40.',1,'Numerical','CEM','Subtract the amount spent.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (100,'A jacket was £65.00 but is reduced by £18.50. What is the sale price?','65.00 - 18.50 = £46.50.',2,'Numerical','GL','Subtract the reduction.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (100,'Sara has £50.00. She buys items costing £12.35 and £9.80. How much is left?','12.35 + 9.80 = 22.15. 50.00 - 22.15 = £27.85.',2,'Numerical','CEM','Add the two costs, then subtract from total.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (100,'A meal costs £24.60 for two people. They split it equally. How much does each pay?','24.60 ÷ 2 = £12.30.',1,'Numerical','GL','Divide the total by 2.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (100,'A budget is £200. After spending £47.50 and £83.25, how much remains?','47.50 + 83.25 = 130.75. 200.00 - 130.75 = £69.25.',2,'Numerical','CEM','Add both costs, then subtract from budget.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (101,'In a pictogram each symbol = 3. A row shows 6 symbols. What value does it represent?','6 × 3 = 18.',1,'Numerical','GL','Multiply symbols by scale value.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (101,'A pictogram has scale: each star = 5. Three rows show 4, 6 and 3 stars. What is the total value?','(4+6+3) × 5 = 13 × 5 = 65.',2,'Numerical','CEM','Total symbols × scale value.','Batch 4');

WITH q101_47 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (101,'A pictogram shows: cats=10, dogs=15, fish=5, birds=8. What fraction of pets are fish?','Fish = 5. Total = 10+15+5+8 = 38. 5/38.',3,'Multiple Choice','GL','Fish ÷ total pets.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q101_47.id,o.t,o.c,o.d FROM q101_47,(VALUES
('1/4',false,1),('5/38',true,2),('1/8',false,3),('5/40',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (101,'In a pictogram where each smiley = 4, a row has 3.5 symbols. What value does this represent?','3.5 × 4 = 14.',2,'Numerical','CEM','Half a symbol = half the scale value.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (102,'A bar chart shows: Mon=8, Tue=12, Wed=6, Thu=10, Fri=14. What is the mean?','(8+12+6+10+14) ÷ 5 = 50 ÷ 5 = 10.',2,'Numerical','GL','Mean = total ÷ number of values.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (102,'In a bar chart, the tallest bar is 45 and the shortest is 12. What is the range?','45 - 12 = 33.',1,'Numerical','CEM','Range = highest - lowest.','Batch 4');

WITH q102_48 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (102,'A bar chart shows sales for 4 shops. Which shop had highest sales? Shop A=230, B=180, C=310, D=275.','Shop C has the highest bar at 310.',1,'Multiple Choice','GL','Find the largest value.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q102_48.id,o.t,o.c,o.d FROM q102_48,(VALUES
('Shop A',false,1),('Shop B',false,2),('Shop C',true,3),('Shop D',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (102,'A bar chart shows 5 values: 24, 36, 18, 42, 30. What is the total?','24+36+18+42+30 = 150.',1,'Numerical','CEM','Add all the bar values.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (103,'A line graph shows a plant grew from 3 cm to 18 cm over 5 weeks. What is the average growth per week?','(18-3) ÷ 5 = 15 ÷ 5 = 3 cm per week.',2,'Numerical','GL','Total growth ÷ number of weeks.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (103,'A line graph shows temperature: 6am=4°C, 9am=8°C, 12pm=14°C, 3pm=16°C, 6pm=11°C. What is the range?','16 - 4 = 12°C.',1,'Numerical','CEM','Range = maximum - minimum.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (103,'Between which two times was the temperature increase greatest? 6am=4, 9am=8, 12pm=14, 3pm=16.','12pm to 3pm: increase of 2. 9am to 12pm: increase of 6. Greatest is 9am to 12pm.',3,'Numerical','GL','Find the steepest section of the graph.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (103,'A line graph shows sales fell from 500 to 320 between January and March. By how much did they fall?','500 - 320 = 180.',1,'Numerical','CEM','Subtract the final value from the starting value.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (103,'A line graph shows a car journey. Distance at 2pm = 80 km, at 4pm = 200 km. What is the average speed?','Distance = 120 km. Time = 2 hours. Speed = 60 km/h.',3,'Numerical','GL','Speed = distance ÷ time.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (104,'A tally chart shows: cats=IIII I, dogs=IIII IIII, fish=III. How many animals total?','Cats=6, dogs=9, fish=3. Total = 18.',1,'Numerical','GL','Count each tally and add together.','Batch 4');

WITH q104_49 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (104,'How is the number 7 shown in a tally chart?','7 is shown as a group of 5 (IIII with a cross) plus 2 more marks.',1,'Multiple Choice','CEM','Groups of 5 make tallies easier to count.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q104_49.id,o.t,o.c,o.d FROM q104_49,(VALUES
('IIIIIII',false,1),('IIII II',true,2),('IIIII II',false,3),('IIII I II',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (104,'A tally shows: red=IIII, blue=IIII III, green=IIII I. What is the most popular colour?','Red=4, blue=8, green=6. Blue is most popular.',1,'Numerical','GL','Count each tally and compare.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (104,'In a class, 12 chose pizza, 8 chose pasta, 5 chose salad. Show the total in a tally. How many marks total?','12 + 8 + 5 = 25 marks total.',1,'Numerical','CEM','Add all the values.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (104,'A tally chart records goals: Mon=III, Tue=IIII I, Wed=IIII, Thu=II, Fri=IIII IIII. What is the mean per day?','Mon=3, Tue=6, Wed=4, Thu=2, Fri=9. Total=24. Mean=24÷5=4.8.',3,'Numerical','GL','Count each tally, find total, divide by 5.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What percentage is equivalent to 1/4?','1/4 × 100 = 25%.',1,'Numerical','GL','Divide numerator by denominator, multiply by 100.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What fraction is equivalent to 40%?','40% = 40/100 = 2/5.',1,'Numerical','CEM','Write as fraction over 100, simplify.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What is 0.35 as a percentage?','0.35 × 100 = 35%.',1,'Numerical','GL','Multiply decimal by 100.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What is 65% as a decimal?','65 ÷ 100 = 0.65.',1,'Numerical','CEM','Divide the percentage by 100.','Batch 4');

WITH q105_50 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (105,'Which is the largest? 3/5, 55%, 0.62','3/5=60%, 55%=55%, 0.62=62%. So 0.62 is largest.',2,'Multiple Choice','GL','Convert all to the same form to compare.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q105_50.id,o.t,o.c,o.d FROM q105_50,(VALUES
('3/5',false,1),('55%',false,2),('0.62',true,3),('They are equal',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What fraction is equivalent to 75%?','75% = 75/100 = 3/4.',1,'Numerical','GL','Write as fraction over 100 and simplify.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (105,'What is 2/5 as a percentage?','2/5 = 0.4 = 40%.',1,'Numerical','CEM','Divide 2 by 5, multiply by 100.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (106,'What is 25% of 160?','25% = 1/4. 160 ÷ 4 = 40.',1,'Numerical','GL','25% = one quarter.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (106,'What is 12% of 250?','10% = 25. 2% = 5. 12% = 30.',2,'Numerical','CEM','Find 10% then 2%.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (106,'A shirt costs £40. VAT of 20% is added. What is the total price?','20% of 40 = 8. Total = £48.',2,'Numerical','GL','Find 20% and add it on.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (106,'What is 35% of 280?','10% = 28. 30% = 84. 5% = 14. 35% = 98.',2,'Numerical','CEM','Break 35% into 30% + 5%.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (107,'A price of £80 is reduced by 10%. What is the new price?','10% of 80 = 8. 80 - 8 = £72.',1,'Numerical','GL','Find 10% and subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (107,'A population of 5,000 decreases by 20%. What is the new population?','20% of 5000 = 1000. 5000 - 1000 = 4,000.',1,'Numerical','CEM','Find 20% and subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (107,'A bicycle costs £250. In a sale it is reduced by 15%. What is the sale price?','15% of 250 = 37.50. 250 - 37.50 = £212.50.',2,'Numerical','GL','Find 15% then subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (107,'House value decreased from £200,000 by 8%. What is the new value?','8% of 200000 = 16000. 200000 - 16000 = £184,000.',2,'Numerical','CEM','Find 8% then subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (107,'A shop reduces all prices by 30%. A coat was £120. What is the new price?','30% of 120 = 36. 120 - 36 = £84.',2,'Numerical','GL','Find 30% then subtract.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (107,'After a 25% decrease, what multiplier do you use?','100% - 25% = 75%. Multiplier = 0.75.',3,'Numerical','CEM','Convert to a decimal multiplier.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'Increase £60 by 20%.','20% of 60 = 12. 60 + 12 = £72.',1,'Numerical','GL','Find 20% and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'A salary of £30,000 increases by 5%. What is the new salary?','5% of 30000 = 1500. 30000 + 1500 = £31,500.',1,'Numerical','CEM','Find 5% and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'A price increases by 15% from £200. What is the new price?','15% of 200 = 30. 200 + 30 = £230.',2,'Numerical','GL','Find 15% and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'After a 10% increase, a value is £330. What was the original?','£330 = 110%. Original = 330 ÷ 1.1 = £300.',3,'Numerical','CEM','Divide by 1.1 to reverse a 10% increase.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'Increase 45 by 40%.','40% of 45 = 18. 45 + 18 = 63.',2,'Numerical','GL','Find 40% and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'A school has 400 pupils. Numbers increase by 12.5%. How many pupils now?','12.5% of 400 = 50. 400 + 50 = 450.',2,'Numerical','CEM','Find 12.5% and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (108,'What decimal multiplier gives a 35% increase?','100% + 35% = 135% = 1.35.',2,'Numerical','GL','Convert percentage increase to a multiplier.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'After a 10% increase, a price is £55. What was the original price?','110% = £55. Original = 55 ÷ 1.1 = £50.',2,'Numerical','GL','Divide by 1.1 to reverse a 10% increase.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'After a 20% reduction, a price is £40. What was the original?','80% = £40. Original = 40 ÷ 0.8 = £50.',2,'Numerical','CEM','Divide by 0.8 to reverse a 20% decrease.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'After a 25% increase, a value is £75. What was the original?','125% = £75. Original = 75 ÷ 1.25 = £60.',3,'Numerical','GL','Divide by 1.25 to reverse a 25% increase.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'After a 50% increase, a price is £90. What was the original?','150% = £90. Original = 90 ÷ 1.5 = £60.',2,'Numerical','CEM','Divide by 1.5 to reverse a 50% increase.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'A shirt costs £36 after a 10% discount. What was the original price?','90% = £36. Original = 36 ÷ 0.9 = £40.',2,'Numerical','GL','Divide by 0.9 to reverse a 10% decrease.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'After a 15% price rise, a coat costs £46. What was the original price?','115% = £46. Original = 46 ÷ 1.15 = £40.',3,'Numerical','CEM','Divide by 1.15 to reverse a 15% increase.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (109,'After a 30% decrease, a value is £140. What was the original?','70% = £140. Original = 140 ÷ 0.7 = £200.',3,'Numerical','GL','Divide by 0.7 to reverse a 30% decrease.','Batch 4');

WITH q110_51 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (110,'Which decimal is largest? 0.3, 0.35, 0.305, 0.31','0.35 = 0.350, which is larger than 0.310 and 0.305.',2,'Multiple Choice','GL','Compare digit by digit after decimal point.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q110_51.id,o.t,o.c,o.d FROM q110_51,(VALUES
('0.3',false,1),('0.35',true,2),('0.305',false,3),('0.31',false,4)
) o(t,c,d);

WITH q110_52 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (110,'Order from smallest to largest: 0.6, 0.06, 0.66, 0.606','0.06 < 0.6 < 0.606 < 0.66.',2,'Multiple Choice','CEM','Compare the digits after the decimal point.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q110_52.id,o.t,o.c,o.d FROM q110_52,(VALUES
('0.6, 0.06, 0.66, 0.606',false,1),('0.06, 0.6, 0.606, 0.66',true,2),('0.06, 0.606, 0.6, 0.66',false,3),('0.66, 0.606, 0.6, 0.06',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (110,'What decimal is exactly halfway between 0.4 and 0.6?','(0.4 + 0.6) ÷ 2 = 0.5.',1,'Numerical','GL','Find the average of the two decimals.','Batch 4');

WITH q110_53 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (110,'Which decimal is closest to 1? 0.85, 0.9, 0.95, 0.89','0.95 is closest to 1.',1,'Multiple Choice','CEM','The largest value is closest to 1.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q110_53.id,o.t,o.c,o.d FROM q110_53,(VALUES
('0.85',false,1),('0.9',false,2),('0.95',true,3),('0.89',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (110,'What is the value of the 5 in 3.158?','The 5 is in the hundredths column. Value = 0.05.',2,'Numerical','GL','Count decimal places from the point.','Batch 4');

WITH q110_54 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (110,'Which list is in descending order (largest first)?','2.5, 2.05, 0.52, 0.25 goes from largest to smallest.',2,'Multiple Choice','GL','Descending means from largest to smallest.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q110_54.id,o.t,o.c,o.d FROM q110_54,(VALUES
('0.25, 0.52, 2.05, 2.5',false,1),('2.5, 2.05, 0.52, 0.25',true,2),('2.05, 2.5, 0.52, 0.25',false,3),('0.52, 0.25, 2.5, 2.05',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (111,'Find the next term: 5, 9, 13, 17, ___','Difference is +4. Next term = 17 + 4 = 21.',1,'Numerical','GL','Find the common difference.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (111,'Find the 8th term of the sequence: 3, 7, 11, 15,...','First term=3, difference=4. 8th term = 3 + 7×4 = 31.',2,'Numerical','CEM','Use: first term + (n-1) × difference.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (111,'What is the next term? 2, 6, 18, 54, ___','Each term multiplies by 3. Next = 54 × 3 = 162.',2,'Numerical','GL','Find the common ratio.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (111,'A sequence has the rule ''multiply by 2 and add 1''. If the first term is 3, what is the 4th term?','3 → 7 → 15 → 31. 4th term = 31.',3,'Numerical','CEM','Apply the rule three times.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (112,'What is 9²?','9 × 9 = 81.',1,'Numerical','GL','Multiply 9 by itself.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (112,'What is the square root of 196?','√196 = 14 because 14 × 14 = 196.',2,'Numerical','CEM','What number multiplied by itself gives 196?','Batch 4');

WITH q112_55 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (112,'Which of these is NOT a square number?','24 is not a perfect square. 25=5², 36=6², 49=7².',2,'Multiple Choice','GL','Check which cannot be written as n².','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q112_55.id,o.t,o.c,o.d FROM q112_55,(VALUES
('25',false,1),('24',true,2),('36',false,3),('49',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (112,'What is 15²?','15 × 15 = 225.',2,'Numerical','GL','Multiply 15 by itself.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (112,'List all square numbers between 50 and 100.','64 (8²) and 81 (9²) are between 50 and 100.',2,'Numerical','CEM','Check 7², 8², 9², 10²...','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A triangle has base 14 cm and height 6 cm. What is its area?','Area = 1/2 × 14 × 6 = 42 cm².',1,'Numerical','GL','Area = 1/2 × base × height.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A triangle has area 30 cm² and base 10 cm. What is the height?','30 = 1/2 × 10 × h. h = 6 cm.',2,'Numerical','CEM','Rearrange: h = 2 × area ÷ base.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A right-angled triangle has legs 7 cm and 9 cm. What is the area?','Area = 1/2 × 7 × 9 = 31.5 cm².',1,'Numerical','GL','The two legs are the base and height.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A triangle has base 20 cm and area 70 cm². What is the height?','70 = 1/2 × 20 × h = 10h. h = 7 cm.',2,'Numerical','CEM','Rearrange: h = 2 × area ÷ base.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'A triangle has height 8 cm and area 44 cm². What is the base?','44 = 1/2 × b × 8 = 4b. b = 11 cm.',2,'Numerical','GL','Rearrange: b = 2 × area ÷ height.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (113,'Two identical triangles form a rectangle 12 cm × 5 cm. What is the area of one triangle?','Rectangle area = 60. Triangle = 60 ÷ 2 = 30 cm².',2,'Numerical','CEM','A triangle is half a rectangle.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'An L-shape: a 10×8 rectangle with a 4×3 rectangle removed. What is the area?','80 - 12 = 68 cm².',1,'Numerical','GL','Total area minus removed area.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'A shape is made of a 6×4 rectangle and a triangle with base 6 and height 3. What is the total area?','Rectangle = 24. Triangle = 9. Total = 33 cm².',2,'Numerical','CEM','Calculate each part and add.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'A compound shape has area 120 cm². One rectangle part has area 80 cm². What is the remaining part?','120 - 80 = 40 cm².',1,'Numerical','GL','Subtract the known part from total.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'A T-shape: top bar is 12×3 cm, vertical bar is 4×6 cm. What is the total area?','36 + 24 = 60 cm².',2,'Numerical','CEM','Add both rectangles.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'A cross shape is made from two rectangles: 10×2 and 2×10. They overlap in a 2×2 square. What is the total area?','20 + 20 - 4 = 36 cm².',3,'Numerical','GL','Add both rectangles, subtract the overlap.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (114,'A step shape has three 4×2 rectangles. What is the total area?','3 × 8 = 24 cm².',1,'Numerical','CEM','Multiply area of one step by 3.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A rectangle is 13 cm × 7 cm. What is its area?','13 × 7 = 91 cm².',1,'Numerical','GL','Area = length × width.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A rectangle has area 84 cm² and length 12 cm. What is the width?','84 ÷ 12 = 7 cm.',1,'Numerical','CEM','Width = area ÷ length.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A room is 4.5 m × 3.2 m. What is its area?','4.5 × 3.2 = 14.4 m².',2,'Numerical','GL','Multiply the dimensions.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A rectangle has perimeter 30 cm and length 9 cm. What is the area?','Perimeter = 2(l+w). 30 = 2(9+w). w = 6. Area = 54 cm².',2,'Numerical','CEM','Find the width from the perimeter first.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'How many square tiles of side 20 cm are needed to cover a floor 2 m × 1.6 m?','Floor = 200×160 = 32,000 cm². Tile = 400 cm². 32000÷400 = 80 tiles.',3,'Numerical','GL','Convert to same units, then divide.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A rectangle has length twice its width. Its perimeter is 36 cm. What is the area?','2w + 2(2w) = 36. 6w = 36. w = 6, l = 12. Area = 72 cm².',3,'Numerical','CEM','Set up equation from the perimeter.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (115,'A rectangle has area 45 cm². If the length is 9 cm, what is the width?','45 ÷ 9 = 5 cm.',1,'Numerical','GL','Width = area ÷ length.','Batch 4');

WITH q116_56 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (116,'Simplify the ratio 30:45.','HCF(30,45)=15. 30:45 = 2:3.',1,'Multiple Choice','GL','Divide both by HCF.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q116_56.id,o.t,o.c,o.d FROM q116_56,(VALUES
('3:2',false,1),('2:3',true,2),('6:9',false,3),('10:15',false,4)
) o(t,c,d);

WITH q116_57 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (116,'Simplify 48:36.','HCF(48,36)=12. 48:36 = 4:3.',2,'Multiple Choice','CEM','Find HCF and divide both.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q116_57.id,o.t,o.c,o.d FROM q116_57,(VALUES
('4:3',true,1),('3:4',false,2),('12:9',false,3),('8:6',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (116,'Write the ratio 1.5 : 2 in whole number form.','Multiply both by 2: 3:4.',2,'Numerical','GL','Multiply by 2 to remove the decimal.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'Divide £240 in the ratio 3:5.','Total parts = 8. Each part = 30. Shares: £90 and £150.',2,'Numerical','GL','Find value of one part then multiply.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'Mix red and blue paint in ratio 2:3. If you use 8 litres of red, how much blue?','2 parts = 8 litres. 1 part = 4 litres. Blue = 3 × 4 = 12 litres.',2,'Numerical','CEM','Find value of one part from the known quantity.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'In a class the ratio of boys to girls is 3:4. There are 21 boys. How many girls?','3 parts = 21. 1 part = 7. Girls = 4 × 7 = 28.',2,'Numerical','GL','Find value of one part.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'Two numbers are in ratio 5:2 and add up to 35. What is the larger number?','Total parts = 7. Each part = 5. Larger = 5 × 5 = 25.',2,'Numerical','CEM','Find value of one part then multiply.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'A map scale is 1:50,000. A distance of 3 cm on the map represents how many km in real life?','3 × 50,000 = 150,000 cm = 1.5 km.',3,'Numerical','GL','Multiply map distance by scale, then convert.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (117,'Concrete needs cement, sand and gravel in ratio 1:2:4. For 14 kg of sand, how much gravel?','Sand = 2 parts = 14 kg. 1 part = 7 kg. Gravel = 4 × 7 = 28 kg.',2,'Numerical','CEM','Find value of one part from sand.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'Share 56 sweets between two children in ratio 3:5.','Total parts=8. Each part=7. Shares: 21 and 35.',1,'Numerical','GL','Find value of one part.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'Three friends share £120 in ratio 1:2:3. How much does each receive?','Total parts=6. Each part=£20. Shares: £20, £40, £60.',2,'Numerical','CEM','Find value of one part then multiply.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'A prize of £500 is shared in ratio 2:3. What is the larger share?','Total parts=5. Each=£100. Larger=3×100=£300.',2,'Numerical','GL','Find value of one part, multiply by 3.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'40 students split into groups in ratio 3:5. How many in each group?','Total parts=8. Each part=5. Groups: 15 and 25.',1,'Numerical','CEM','Find value of one part.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'A bag of 60 marbles: red to blue ratio is 2:3. How many blue marbles?','Total parts=5. Each=12. Blue=3×12=36.',1,'Numerical','GL','Find value of one part.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (118,'Money is shared in ratio 4:1. The larger share is £80. What is the smaller share?','4 parts=£80. 1 part=£20.',2,'Numerical','CEM','Find value of one part from larger share.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (119,'List all factors of 24.','1, 2, 3, 4, 6, 8, 12, 24.',1,'Numerical','GL','Factors come in pairs.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (119,'What is the HCF of 18 and 30?','Factors of 18: 1,2,3,6,9,18. Factors of 30: 1,2,3,5,6,10,15,30. HCF=6.',2,'Numerical','CEM','List factors of each and find the largest common one.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (119,'How many factors does 36 have?','Factors: 1,2,3,4,6,9,12,18,36. That is 9 factors.',2,'Numerical','GL','List all factor pairs.','Batch 4');

WITH q119_58 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (119,'Which number has exactly 2 factors?','A prime number has exactly 2 factors: 1 and itself. 17 is prime.',2,'Multiple Choice','CEM','A number with exactly 2 factors is prime.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q119_58.id,o.t,o.c,o.d FROM q119_58,(VALUES
('9',false,1),('12',false,2),('17',true,3),('15',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (119,'What is the HCF of 48 and 36?','Factors of 48: 1,2,3,4,6,8,12,16,24,48. Factors of 36: 1,2,3,4,6,9,12,18,36. HCF=12.',2,'Numerical','GL','List factors and find the largest shared one.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (119,'What is the HCF of 25 and 40?','Factors of 25: 1,5,25. Factors of 40: 1,2,4,5,8,10,20,40. HCF=5.',1,'Numerical','CEM','Find the largest factor they share.','Batch 4');

WITH q119_59 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (119,'A number has factors 1, 2, 4, 5, 10, 20. What is the number?','All numbers listed are factors of 20.',2,'Multiple Choice','GL','Find the largest factor — that is the number.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q119_59.id,o.t,o.c,o.d FROM q119_59,(VALUES
('10',false,1),('20',true,2),('40',false,3),('25',false,4)
) o(t,c,d);

WITH q120_60 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (120,'Which of these is NOT a prime number?','21 = 3 × 7, so it is not prime.',1,'Multiple Choice','GL','A prime has exactly two factors: 1 and itself.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q120_60.id,o.t,o.c,o.d FROM q120_60,(VALUES
('17',false,1),('19',false,2),('21',true,3),('23',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (120,'List all prime numbers less than 20.','2, 3, 5, 7, 11, 13, 17, 19.',1,'Numerical','CEM','Test each number: does it divide by anything other than 1 and itself?','Batch 4');

WITH q120_61 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (120,'Why is 1 NOT a prime number?','A prime must have exactly 2 factors. 1 has only one factor: itself.',2,'Multiple Choice','GL','How many factors does 1 have?','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q120_61.id,o.t,o.c,o.d FROM q120_61,(VALUES
('It is too small',false,1),('It has only one factor, not two',true,2),('It is even',false,3),('It cannot be divided',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (120,'What is the smallest prime number?','2 is the smallest prime number.',1,'Numerical','GL','It is also the only even prime.','Batch 4');

WITH q120_62 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (120,'Write 30 as a product of its prime factors.','30 = 2 × 3 × 5.',2,'Multiple Choice','CEM','Use a factor tree.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q120_62.id,o.t,o.c,o.d FROM q120_62,(VALUES
('2 × 15',false,1),('5 × 6',false,2),('2 × 3 × 5',true,3),('3 × 10',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (120,'How many prime numbers are between 10 and 30?','11, 13, 17, 19, 23, 29 — there are 6 prime numbers.',2,'Numerical','GL','Test each odd number between 10 and 30.','Batch 4');

WITH q120_63 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (120,'Which of these is a prime number?','41 is prime — it cannot be divided by 2, 3, 5 or 7.',3,'Multiple Choice','CEM','Test divisibility by small primes.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q120_63.id,o.t,o.c,o.d FROM q120_63,(VALUES
('39',false,1),('40',false,2),('41',true,3),('42',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (121,'What is the LCM of 4 and 6?','Multiples of 4: 4,8,12... Multiples of 6: 6,12... LCM=12.',1,'Numerical','GL','List multiples of each and find the smallest common one.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (121,'What is the LCM of 5 and 8?','Multiples of 5: 5,10,15,20,25,30,35,40... LCM=40.',2,'Numerical','CEM','List multiples of each.','Batch 4');

WITH q121_64 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (121,'Which number is a multiple of both 3 and 8?','A multiple of both must be a multiple of 24. 24 qualifies.',2,'Multiple Choice','GL','Find the LCM of 3 and 8.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q121_64.id,o.t,o.c,o.d FROM q121_64,(VALUES
('16',false,1),('21',false,2),('24',true,3),('27',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (121,'List the first 5 multiples of 7.','7, 14, 21, 28, 35.',1,'Numerical','CEM','Multiply 7 by 1, 2, 3, 4, 5.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (121,'What is the LCM of 6 and 9?','Multiples of 6: 6,12,18... Multiples of 9: 9,18... LCM=18.',2,'Numerical','GL','Find the smallest number in both lists.','Batch 4');

WITH q121_65 AS (INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference)
VALUES (121,'A lighthouse flashes every 6 seconds. Another flashes every 9 seconds. When do they flash together? (Starting from 0)','LCM(6,9)=18. They flash together every 18 seconds.',2,'Multiple Choice','CEM','Find the LCM of 6 and 9.','Batch 4') RETURNING id)
INSERT INTO question_options(question_id,option_text,is_correct,display_order)
SELECT q121_65.id,o.t,o.c,o.d FROM q121_65,(VALUES
('12 seconds',false,1),('18 seconds',true,2),('15 seconds',false,3),('54 seconds',false,4)
) o(t,c,d);

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (122,'Solve: 5x - 3 = 22','5x = 25. x = 5.',2,'Numerical','GL','Add 3 to both sides, then divide by 5.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (122,'Solve: 3(x + 4) = 21','3x + 12 = 21. 3x = 9. x = 3.',2,'Numerical','CEM','Expand the bracket first.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (122,'Solve: x/4 + 3 = 7','x/4 = 4. x = 16.',2,'Numerical','GL','Subtract 3, then multiply by 4.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A rectangle is 15 cm × 6 cm. What is its perimeter?','2 × (15 + 6) = 2 × 21 = 42 cm.',1,'Numerical','GL','Perimeter = 2(length + width).','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A rectangle has perimeter 44 cm and width 8 cm. What is the length?','44 = 2(l + 8). 22 = l + 8. l = 14 cm.',2,'Numerical','CEM','Use: perimeter = 2(l+w) and rearrange.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A square has perimeter 36 cm. What is the side length?','36 ÷ 4 = 9 cm.',1,'Numerical','GL','A square has 4 equal sides.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A rectangle has length 3 times its width. Its perimeter is 48 cm. Find the width.','2(3w + w) = 48. 8w = 48. w = 6 cm.',3,'Numerical','CEM','Set up equation and solve.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A football pitch is 100 m × 64 m. What is its perimeter?','2 × (100 + 64) = 2 × 164 = 328 m.',1,'Numerical','GL','Perimeter = 2(l+w).','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A path goes around a rectangular garden 12 m × 8 m. How long is the path?','2 × (12 + 8) = 40 m.',1,'Numerical','CEM','The path is the perimeter.','Batch 4');

INSERT INTO questions (subtopic_id,question_text,explanation,difficulty_level,ui_type,exam_board,hint,source_reference) VALUES (123,'A rectangle has area 56 cm² and width 7 cm. What is its perimeter?','Length = 56 ÷ 7 = 8 cm. Perimeter = 2(8+7) = 30 cm.',2,'Numerical','GL','Find length from area, then calculate perimeter.','Batch 4');


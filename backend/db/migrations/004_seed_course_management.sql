-- Demo seed for course management features (safe to re-run with ON CONFLICT where possible)

INSERT INTO announcements (title, content, priority, target_role, expires_at)
SELECT 'Welcome to 11+ Prep', 'Your dashboard now includes assignments, videos, and announcements. Check the bell icon for updates.', 'M', 'all', NOW() + INTERVAL '90 days'
WHERE NOT EXISTS (SELECT 1 FROM announcements WHERE title = 'Welcome to 11+ Prep');

INSERT INTO announcements (title, content, priority, target_role, expires_at)
SELECT 'Weekly practice reminder', 'Complete at least one practice session in each subject this week.', 'H', 'student', NOW() + INTERVAL '14 days'
WHERE NOT EXISTS (SELECT 1 FROM announcements WHERE title = 'Weekly practice reminder');

INSERT INTO announcements (title, content, priority, target_role, expires_at)
SELECT 'Parent PIN security', 'Remember to set a PIN for each child profile from the parent dashboard.', 'L', 'parent', NOW() + INTERVAL '60 days'
WHERE NOT EXISTS (SELECT 1 FROM announcements WHERE title = 'Parent PIN security');

-- Assignments per subject (Week 25 sample)
INSERT INTO assignments (subject_id, title, deadline)
SELECT s.id, 'Week 25', NOW() + INTERVAL '7 days'
FROM subjects s
WHERE NOT EXISTS (
  SELECT 1 FROM assignments a WHERE a.subject_id = s.id AND a.title = 'Week 25'
);

-- Tasks for English Week 25 (subject id 1 typically)
INSERT INTO assignment_tasks (assignment_id, task_order, name, task_type, is_optional, is_locked, estimated_minutes, topic_id, subtopic_id, session_template)
SELECT a.id, 1, 'Reading handout', 'handout', FALSE, FALSE, 15, t.id, NULL, NULL
FROM assignments a
JOIN subjects s ON s.id = a.subject_id AND s.name = 'English'
JOIN topics t ON t.subject_id = s.id
WHERE a.title = 'Week 25'
  AND NOT EXISTS (SELECT 1 FROM assignment_tasks at WHERE at.assignment_id = a.id AND at.task_order = 1)
LIMIT 1;

INSERT INTO assignment_tasks (assignment_id, task_order, name, task_type, is_optional, is_locked, estimated_minutes, topic_id, subtopic_id, session_template)
SELECT a.id, 2, 'Comprehension drill', 'homework', FALSE, TRUE, 20, t.id, st.id,
  jsonb_build_object('subjectId', s.id, 'topicId', t.id, 'subtopicId', st.id, 'totalQuestions', 10, 'mode', 'topic_drill')
FROM assignments a
JOIN subjects s ON s.id = a.subject_id AND s.name = 'English'
JOIN topics t ON t.subject_id = s.id
JOIN subtopics st ON st.topic_id = t.id
WHERE a.title = 'Week 25'
  AND NOT EXISTS (SELECT 1 FROM assignment_tasks at WHERE at.assignment_id = a.id AND at.task_order = 2)
LIMIT 1;

-- Sample videos (placeholder URLs — replace with real hosted URLs)
INSERT INTO videos (title, video_type, subject_id, topic_id, duration_seconds, video_url)
SELECT 'Introduction to comprehension', 'Topic', s.id, t.id, 480, 'https://www.w3schools.com/html/mov_bbb.mp4'
FROM subjects s
JOIN topics t ON t.subject_id = s.id
WHERE s.name = 'English'
  AND NOT EXISTS (SELECT 1 FROM videos v WHERE v.title = 'Introduction to comprehension')
LIMIT 1;

INSERT INTO videos (title, video_type, subject_id, topic_id, duration_seconds, video_url)
SELECT 'Fractions basics', 'Topic', s.id, t.id, 600, 'https://www.w3schools.com/html/mov_bbb.mp4'
FROM subjects s
JOIN topics t ON t.subject_id = s.id
WHERE s.name IN ('Mathematics', 'Maths')
  AND NOT EXISTS (SELECT 1 FROM videos v WHERE v.title = 'Fractions basics')
LIMIT 1;

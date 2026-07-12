-- Course videos library
CREATE TABLE IF NOT EXISTS videos (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  video_type VARCHAR(50) NOT NULL DEFAULT 'Topic',
  subject_id INTEGER REFERENCES subjects(id) ON DELETE SET NULL,
  topic_id INTEGER REFERENCES topics(id) ON DELETE SET NULL,
  subtopic_id INTEGER REFERENCES subtopics(id) ON DELETE SET NULL,
  video_url VARCHAR(500) NOT NULL,
  duration_seconds INTEGER
);

CREATE TABLE IF NOT EXISTS video_views (
  id SERIAL PRIMARY KEY,
  student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  video_id INTEGER NOT NULL REFERENCES videos(id) ON DELETE CASCADE,
  last_viewed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  view_count INTEGER NOT NULL DEFAULT 1,
  UNIQUE (student_id, video_id)
);

CREATE INDEX IF NOT EXISTS idx_videos_subject ON videos(subject_id);
CREATE INDEX IF NOT EXISTS idx_video_views_student ON video_views(student_id);

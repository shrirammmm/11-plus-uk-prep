-- Assignments / homework tasks
CREATE TABLE IF NOT EXISTS assignments (
  id SERIAL PRIMARY KEY,
  subject_id INTEGER NOT NULL REFERENCES subjects(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  deadline TIMESTAMPTZ NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS assignment_tasks (
  id SERIAL PRIMARY KEY,
  assignment_id INTEGER NOT NULL REFERENCES assignments(id) ON DELETE CASCADE,
  task_order INTEGER NOT NULL,
  name VARCHAR(255) NOT NULL,
  task_type VARCHAR(20) NOT NULL CHECK (task_type IN ('handout', 'homework', 'other')),
  is_optional BOOLEAN NOT NULL DEFAULT FALSE,
  is_locked BOOLEAN NOT NULL DEFAULT FALSE,
  estimated_minutes INTEGER,
  topic_id INTEGER REFERENCES topics(id) ON DELETE SET NULL,
  subtopic_id INTEGER REFERENCES subtopics(id) ON DELETE SET NULL,
  session_template JSONB
);

CREATE TABLE IF NOT EXISTS student_assignment_progress (
  id SERIAL PRIMARY KEY,
  student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  task_id INTEGER NOT NULL REFERENCES assignment_tasks(id) ON DELETE CASCADE,
  completed BOOLEAN NOT NULL DEFAULT FALSE,
  time_taken_seconds INTEGER,
  completed_at TIMESTAMPTZ,
  session_id INTEGER REFERENCES practice_sessions(id) ON DELETE SET NULL,
  UNIQUE (student_id, task_id)
);

CREATE INDEX IF NOT EXISTS idx_assignments_subject ON assignments(subject_id);
CREATE INDEX IF NOT EXISTS idx_assignment_tasks_assignment ON assignment_tasks(assignment_id, task_order);

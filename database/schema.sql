-- ============================================================
-- 11+ Exam Prep SaaS Platform — PostgreSQL Schema
-- Run with: psql -U <user> -d <dbname> -f schema.sql
-- ============================================================

-- ============================================================
-- A. Content Engine
-- ============================================================

CREATE TABLE IF NOT EXISTS subjects (
  id   SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS topics (
  id         SERIAL PRIMARY KEY,
  subject_id INTEGER NOT NULL REFERENCES subjects(id) ON DELETE CASCADE,
  name       VARCHAR(200) NOT NULL
);

CREATE TABLE IF NOT EXISTS subtopics (
  id       SERIAL PRIMARY KEY,
  topic_id INTEGER NOT NULL REFERENCES topics(id) ON DELETE CASCADE,
  name     VARCHAR(200) NOT NULL
);

CREATE TABLE IF NOT EXISTS questions (
  id               SERIAL PRIMARY KEY,
  subtopic_id      INTEGER NOT NULL REFERENCES subtopics(id) ON DELETE CASCADE,
  question_text    TEXT NOT NULL,
  explanation      TEXT,
  difficulty_level SMALLINT NOT NULL CHECK (difficulty_level BETWEEN 1 AND 5),
  ui_type          VARCHAR(30) NOT NULL CHECK (ui_type IN ('Multiple Choice', 'Text Input', 'Numerical')),
  image_description TEXT,
  is_active        BOOLEAN NOT NULL DEFAULT TRUE,
  exam_board       VARCHAR(10) CHECK (exam_board IN ('GL', 'CEM', 'ISEB', 'Other')),
  source_reference VARCHAR(255),
  hint             TEXT,
  created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- One row per option; no flattened JSON arrays
CREATE TABLE IF NOT EXISTS question_options (
  id            SERIAL PRIMARY KEY,
  question_id   INTEGER NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
  option_text   TEXT NOT NULL,
  is_correct    BOOLEAN NOT NULL DEFAULT FALSE,
  display_order SMALLINT NOT NULL DEFAULT 0
);

-- ============================================================
-- B. Parent / Child & Revenue System
-- ============================================================

CREATE TABLE IF NOT EXISTS parents (
  id                 SERIAL PRIMARY KEY,
  email              VARCHAR(255) NOT NULL UNIQUE,
  password_hash      VARCHAR(255) NOT NULL,
  role               VARCHAR(10)  NOT NULL DEFAULT 'parent' CHECK (role IN ('parent', 'admin')),
  stripe_customer_id VARCHAR(255),
  created_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS students (
  id               SERIAL PRIMARY KEY,
  parent_id        INTEGER NOT NULL REFERENCES parents(id) ON DELETE CASCADE,
  first_name       VARCHAR(100) NOT NULL,
  target_exam_year SMALLINT,
  pin_hash         VARCHAR(255),          -- bcrypt hash of 4-digit PIN set by parent
  pin_set_at       TIMESTAMPTZ,           -- audit: when was the PIN last updated
  created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS plans (
  id           SERIAL PRIMARY KEY,
  name         VARCHAR(50)    NOT NULL UNIQUE,   -- 'Free', 'Premium'
  price        NUMERIC(10, 2) NOT NULL DEFAULT 0,
  access_level SMALLINT       NOT NULL DEFAULT 1  -- 1 = Free, 2 = Premium
);

CREATE TABLE IF NOT EXISTS user_subscriptions (
  id                    SERIAL PRIMARY KEY,
  parent_id             INTEGER NOT NULL REFERENCES parents(id) ON DELETE CASCADE,
  plan_id               INTEGER NOT NULL REFERENCES plans(id),
  stripe_subscription_id VARCHAR(255),
  start_date            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  end_date              TIMESTAMPTZ,
  is_active             BOOLEAN NOT NULL DEFAULT FALSE,
  created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS payments (
  id             SERIAL PRIMARY KEY,
  parent_id      INTEGER NOT NULL REFERENCES parents(id) ON DELETE CASCADE,
  amount         NUMERIC(10, 2) NOT NULL,
  transaction_id VARCHAR(255)   NOT NULL,
  status         VARCHAR(30)    NOT NULL CHECK (status IN ('pending', 'succeeded', 'failed', 'refunded')),
  created_at     TIMESTAMPTZ    NOT NULL DEFAULT NOW()
);

-- ============================================================
-- C. Practice & Analytics Engine
-- ============================================================

CREATE TABLE IF NOT EXISTS practice_sessions (
  id                  SERIAL PRIMARY KEY,
  student_id          INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  subject_id          INTEGER NOT NULL REFERENCES subjects(id),
  mode                VARCHAR(30) NOT NULL DEFAULT 'practice' CHECK (mode IN ('practice', 'mock', 'topic_drill')),
  status              VARCHAR(20) NOT NULL DEFAULT 'in_progress' CHECK (status IN ('in_progress', 'completed', 'abandoned')),
  total_questions     SMALLINT    NOT NULL,
  correct_count       SMALLINT    NOT NULL DEFAULT 0,
  score_percentage    NUMERIC(5,2),
  time_limit_seconds  INTEGER     NOT NULL,          -- strict countdown value
  started_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  completed_at        TIMESTAMPTZ
);

-- Freezes question order for a session (prevents shuffling mid-test)
CREATE TABLE IF NOT EXISTS session_questions (
  id           SERIAL PRIMARY KEY,
  session_id   INTEGER NOT NULL REFERENCES practice_sessions(id) ON DELETE CASCADE,
  question_id  INTEGER NOT NULL REFERENCES questions(id),
  order_number SMALLINT NOT NULL,
  UNIQUE (session_id, order_number)
);

-- Real-time answer logging — safe against browser crashes
CREATE TABLE IF NOT EXISTS user_answers (
  id                 SERIAL PRIMARY KEY,
  session_id         INTEGER NOT NULL REFERENCES practice_sessions(id) ON DELETE CASCADE,
  question_id        INTEGER NOT NULL REFERENCES questions(id),
  selected_answer_id INTEGER REFERENCES question_options(id),  -- NULL for text input
  text_answer        TEXT,                                      -- for Text Input / Numerical
  is_correct         BOOLEAN,
  time_taken_seconds SMALLINT,
  answered_at        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (session_id, question_id)   -- one answer per question per session
);

-- Aggregated per-topic stats per student (updated after each session)
CREATE TABLE IF NOT EXISTS student_topic_stats (
  id                 SERIAL PRIMARY KEY,
  student_id         INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  topic_id           INTEGER NOT NULL REFERENCES topics(id),
  total_attempted    INTEGER NOT NULL DEFAULT 0,
  total_correct      INTEGER NOT NULL DEFAULT 0,
  accuracy_percentage NUMERIC(5,2) GENERATED ALWAYS AS (
    CASE WHEN total_attempted = 0 THEN 0
         ELSE ROUND((total_correct::NUMERIC / total_attempted) * 100, 2)
    END
  ) STORED,
  last_updated       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (student_id, topic_id)
);

-- ============================================================
-- Performance Indexes
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_questions_subtopic_active   ON questions(subtopic_id, is_active);
CREATE INDEX IF NOT EXISTS idx_questions_exam_board        ON questions(exam_board);
CREATE INDEX IF NOT EXISTS idx_session_questions_session   ON session_questions(session_id);
CREATE INDEX IF NOT EXISTS idx_user_answers_session        ON user_answers(session_id, question_id);
CREATE INDEX IF NOT EXISTS idx_student_topic_stats_student ON student_topic_stats(student_id, topic_id);
CREATE INDEX IF NOT EXISTS idx_practice_sessions_student   ON practice_sessions(student_id, status);
CREATE INDEX IF NOT EXISTS idx_students_parent             ON students(parent_id);
CREATE INDEX IF NOT EXISTS idx_user_subscriptions_parent   ON user_subscriptions(parent_id, is_active);

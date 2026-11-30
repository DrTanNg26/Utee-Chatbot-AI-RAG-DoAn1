-- ============================================================
-- 01_create_tables.sql - Tao cac bang du lieu cho UTee Chatbot
-- Database: SQLite | Do an 1 - Phan 4
-- Schema khop voi dac ta Phan 4 (file spec)
-- ============================================================
PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;
PRAGMA encoding = 'UTF-8';

-- ============================================================
-- Bang 1: users - Tai khoan dang nhap
-- Spec: user_id, username, password_hash, role, full_name,
--       is_active, created_at
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    user_id       TEXT PRIMARY KEY,
    username      TEXT NOT NULL UNIQUE,       -- Ma SV hoac ten dang nhap admin
    password_hash TEXT NOT NULL,              -- Bcrypt hash
    role          TEXT NOT NULL DEFAULT 'student'
                      CHECK (role IN ('student', 'admin')),
    full_name     TEXT NOT NULL,              -- Ho ten day du
    is_active     INTEGER NOT NULL DEFAULT 1, -- 1=active, 0=inactive
    created_at    TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 2: students - Ho so sinh vien chi tiet (1-1 voi users)
-- Spec: student_id, user_id, major_name, class_name, cohort,
--       total_credits_earned, current_gpa
-- ============================================================
CREATE TABLE IF NOT EXISTS students (
    student_id           TEXT PRIMARY KEY,
    user_id              TEXT NOT NULL UNIQUE
                             REFERENCES users(user_id) ON DELETE CASCADE,
    major_name           TEXT NOT NULL,       -- Ten nganh (vd: Cong nghe thong tin)
    class_name           TEXT,                -- Lop sinh hoat (vd: 72DCHT21)
    cohort               TEXT,                -- Khoa hoc (vd: K72)
    total_credits_earned INTEGER DEFAULT 0,   -- Tong tin chi tich luy
    current_gpa          REAL DEFAULT 0.0,    -- Diem trung binh tich luy (thang 4)
    created_at           TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    updated_at           TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 3: courses - Danh muc hoc phan
-- Spec: course_id, course_name, credits, prerequisite_course_id
-- ============================================================
CREATE TABLE IF NOT EXISTS courses (
    course_id              TEXT PRIMARY KEY,
    course_name            TEXT NOT NULL,     -- Ten hoc phan
    credits                INTEGER NOT NULL,  -- So tin chi
    prerequisite_course_id TEXT               -- Ma hoc phan tien quyet
                               REFERENCES courses(course_id) ON DELETE SET NULL,
    course_type            TEXT NOT NULL DEFAULT 'required'
                               CHECK (course_type IN ('required', 'elective', 'general')),
    faculty                TEXT,              -- Khoa phu trach
    created_at             TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 4: enrollments - Ket qua hoc tap / Bang diem
-- Spec: id, user_id, course_id, semester,
--       grade_score (thang 10), grade_letter, is_passed
-- ============================================================
CREATE TABLE IF NOT EXISTS enrollments (
    id           TEXT PRIMARY KEY,
    user_id      TEXT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    course_id    TEXT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    semester     TEXT NOT NULL,               -- Ky hoc (vd: 2023_2, 2026_1)
    grade_score  REAL,                        -- Diem so thang 10
    grade_letter TEXT,                        -- Diem chu (A, B, C, D, F)
    is_passed    INTEGER NOT NULL DEFAULT 0,  -- 1=dat, 0=truot/chua co
    created_at   TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    updated_at   TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    UNIQUE(user_id, course_id, semester)
);

-- ============================================================
-- Bang 5: timetable - Thoi khoa bieu tuan
-- Spec: id, user_id, course_id, day_of_week,
--       start_period, end_period, room, lecturer_name
-- ============================================================
CREATE TABLE IF NOT EXISTS timetable (
    id            TEXT PRIMARY KEY,
    user_id       TEXT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    course_id     TEXT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    semester      TEXT NOT NULL,
    day_of_week   TEXT NOT NULL
                      CHECK (day_of_week IN ('Mon','Tue','Wed','Thu','Fri','Sat','Sun')),
    start_period  INTEGER NOT NULL,           -- Tiet bat dau (1-12)
    end_period    INTEGER NOT NULL,           -- Tiet ket thuc (1-12)
    room          TEXT,                       -- Phong hoc (vd: 302-A1)
    lecturer_name TEXT,                       -- Ten giang vien
    week_start    TEXT,                       -- YYYY-MM-DD
    week_end      TEXT,                       -- YYYY-MM-DD
    created_at    TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 6: exams - Lich thi hoc ky
-- Spec: id, user_id, course_id, exam_date, exam_time,
--       room, exam_format
-- ============================================================
CREATE TABLE IF NOT EXISTS exams (
    id           TEXT PRIMARY KEY,
    user_id      TEXT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    course_id    TEXT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    semester     TEXT NOT NULL,
    exam_date    TEXT,                        -- YYYY-MM-DD
    exam_time    TEXT,                        -- HH:MM
    room         TEXT,                        -- Phong thi
    exam_format  TEXT NOT NULL DEFAULT 'Tu luan'
                     CHECK (exam_format IN ('Tu luan','Trac nghiem','Van dap','Thuc hanh')),
    exam_type    TEXT NOT NULL DEFAULT 'final'
                     CHECK (exam_type IN ('midterm','final','makeup')),
    duration_minutes INTEGER,
    notes        TEXT,
    created_at   TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 7: documents - Kho tai lieu RAG
-- Spec: id, file_name, file_path, source_url,
--       effective_date, uploaded_at
-- ============================================================
CREATE TABLE IF NOT EXISTS documents (
    id             TEXT PRIMARY KEY,
    file_name      TEXT NOT NULL,             -- Ten file (vd: quy_che_dao_tao.pdf)
    title          TEXT NOT NULL,             -- Tieu de tai lieu
    file_path      TEXT,                      -- Duong dan file local
    source_url     TEXT,                      -- URL nguon
    document_type  TEXT NOT NULL DEFAULT 'other'
                       CHECK (document_type IN (
                           'regulation','handbook','curriculum',
                           'form','announcement','other'
                       )),
    effective_date TEXT,                      -- Ngay hieu luc (YYYY-MM-DD)
    is_active      INTEGER NOT NULL DEFAULT 1,
    uploaded_at    TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    updated_at     TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 8: document_chunks - Doan van ban cho RAG Vector Search
-- Spec: chunk_id, doc_id, chunk_text, chunk_index,
--       embedding (vector 768), metadata (JSON)
-- ============================================================
CREATE TABLE IF NOT EXISTS document_chunks (
    chunk_id    TEXT PRIMARY KEY,
    doc_id      TEXT NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
    chunk_index INTEGER NOT NULL,             -- Thu tu doan trong tai lieu
    chunk_text  TEXT NOT NULL,                -- Noi dung doan van ban
    embedding   TEXT,                         -- JSON array: [0.12, -0.34, ...] 768 chieu
    token_count INTEGER,
    metadata    TEXT,                         -- JSON: {"page":1,"section":"Dieu 1",...}
    created_at  TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    UNIQUE(doc_id, chunk_index)
);

-- ============================================================
-- Bang 9: conversations - Phien hoi thoai chatbot
-- Spec: id, user_id (or null neu khach), title, created_at
-- ============================================================
CREATE TABLE IF NOT EXISTS conversations (
    id         TEXT PRIMARY KEY,
    user_id    TEXT REFERENCES users(user_id) ON DELETE SET NULL, -- NULL = khach vang lai
    title      TEXT DEFAULT 'Cuoc tro chuyen moi',
    is_active  INTEGER NOT NULL DEFAULT 1,
    created_at TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    updated_at TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- ============================================================
-- Bang 10: messages - Tin nhan trong hoi thoai
-- Spec: id, conversation_id, sender_role (user|assistant),
--       content, sources (JSON trich dan), created_at
-- ============================================================
CREATE TABLE IF NOT EXISTS messages (
    id              TEXT PRIMARY KEY,
    conversation_id TEXT NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
    sender_role     TEXT NOT NULL CHECK (sender_role IN ('user','assistant','system')),
    content         TEXT NOT NULL,            -- Noi dung tin nhan
    sources         TEXT,                     -- JSON: [{"chunk_id":"...","score":0.9}]
    created_at      TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

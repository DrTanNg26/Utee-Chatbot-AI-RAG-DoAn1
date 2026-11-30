-- ============================================================
-- 02_create_indexes.sql - Indexes toi uu truy van
-- Database: SQLite | Khop voi schema 01_create_tables.sql
-- ============================================================
PRAGMA foreign_keys = ON;

-- users
CREATE INDEX IF NOT EXISTS idx_users_username  ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_role      ON users(role);
CREATE INDEX IF NOT EXISTS idx_users_active    ON users(is_active);

-- students
CREATE INDEX IF NOT EXISTS idx_students_user_id ON students(user_id);
CREATE INDEX IF NOT EXISTS idx_students_cohort  ON students(cohort);
CREATE INDEX IF NOT EXISTS idx_students_class   ON students(class_name);
CREATE INDEX IF NOT EXISTS idx_students_gpa     ON students(current_gpa);

-- courses
CREATE INDEX IF NOT EXISTS idx_courses_type    ON courses(course_type);
CREATE INDEX IF NOT EXISTS idx_courses_faculty ON courses(faculty);
CREATE INDEX IF NOT EXISTS idx_courses_prereq  ON courses(prerequisite_course_id);

-- enrollments
CREATE INDEX IF NOT EXISTS idx_enr_user     ON enrollments(user_id);
CREATE INDEX IF NOT EXISTS idx_enr_course   ON enrollments(course_id);
CREATE INDEX IF NOT EXISTS idx_enr_semester ON enrollments(semester);
CREATE INDEX IF NOT EXISTS idx_enr_passed   ON enrollments(is_passed);
CREATE INDEX IF NOT EXISTS idx_enr_grade    ON enrollments(grade_letter);

-- timetable
CREATE INDEX IF NOT EXISTS idx_tkb_user     ON timetable(user_id);
CREATE INDEX IF NOT EXISTS idx_tkb_course   ON timetable(course_id);
CREATE INDEX IF NOT EXISTS idx_tkb_semester ON timetable(semester);
CREATE INDEX IF NOT EXISTS idx_tkb_day      ON timetable(day_of_week);

-- exams
CREATE INDEX IF NOT EXISTS idx_exam_user    ON exams(user_id);
CREATE INDEX IF NOT EXISTS idx_exam_course  ON exams(course_id);
CREATE INDEX IF NOT EXISTS idx_exam_date    ON exams(exam_date);
CREATE INDEX IF NOT EXISTS idx_exam_type    ON exams(exam_type);

-- documents
CREATE INDEX IF NOT EXISTS idx_doc_type     ON documents(document_type);
CREATE INDEX IF NOT EXISTS idx_doc_active   ON documents(is_active);
CREATE INDEX IF NOT EXISTS idx_doc_date     ON documents(effective_date);

-- document_chunks
CREATE INDEX IF NOT EXISTS idx_chunk_doc    ON document_chunks(doc_id);
CREATE INDEX IF NOT EXISTS idx_chunk_idx    ON document_chunks(chunk_index);
-- Note: SQLite khong co HNSW index. Vector search dung numpy cosine similarity trong Python.

-- conversations
CREATE INDEX IF NOT EXISTS idx_conv_user    ON conversations(user_id);
CREATE INDEX IF NOT EXISTS idx_conv_active  ON conversations(is_active);

-- messages
CREATE INDEX IF NOT EXISTS idx_msg_conv     ON messages(conversation_id);
CREATE INDEX IF NOT EXISTS idx_msg_role     ON messages(sender_role);
CREATE INDEX IF NOT EXISTS idx_msg_created  ON messages(created_at);

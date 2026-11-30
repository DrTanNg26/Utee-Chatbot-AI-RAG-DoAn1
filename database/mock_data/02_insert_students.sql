-- ============================================================
-- 02_insert_students.sql - Ho so 3 sinh vien
-- Schema: student_id, user_id, major_name, class_name, cohort,
--         total_credits_earned, current_gpa
-- ============================================================
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO students (
    student_id, user_id, major_name, class_name, cohort,
    total_credits_earned, current_gpa
) VALUES
-- SV Gioi: 70 TC, GPA 3.4
('stu-0001', 'usr-0002', 'Cong nghe thong tin', '72DCHT21', 'K72', 70, 3.40),
-- SV No mon: No Toan A2 + LT C++
('stu-0002', 'usr-0003', 'Cong nghe thong tin', '72DCHT21', 'K72', 68, 2.65),
-- SV Nam 1: Chua co diem
('stu-0003', 'usr-0004', 'Cong nghe thong tin', '74DCHT23', 'K74',  0, 0.00);

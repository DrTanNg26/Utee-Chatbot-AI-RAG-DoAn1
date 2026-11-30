-- ============================================================
-- 06_insert_exams.sql - Lich thi T12/2026 (8 ban ghi)
-- Schema: id, user_id, course_id, semester,
--         exam_date, exam_time, room, exam_format, exam_type
-- ============================================================
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO exams (
    id, user_id, course_id, semester,
    exam_date, exam_time, room, exam_format, exam_type, duration_minutes, notes
) VALUES
-- SV A: 3 mon cuoi ky (final)
('exm-a01','usr-0002','IT204','2026_1','2026-12-10','07:30','F101','Tu luan',    'final', 90, NULL),
('exm-a02','usr-0002','IT205','2026_1','2026-12-12','07:30','F201','Trac nghiem','final', 60, NULL),
('exm-a03','usr-0002','IT206','2026_1','2026-12-15','13:30','F101','Tu luan',    'final', 90, NULL),

-- SV B: 3 mon cuoi ky + 2 mon thi lai (makeup)
('exm-b01','usr-0003','IT204','2026_1','2026-12-10','13:30','F102','Tu luan',    'final',  90, NULL),
('exm-b02','usr-0003','IT302','2026_1','2026-12-13','07:30','F201','Thuc hanh',  'final',  90, NULL),
('exm-b03','usr-0003','EN101','2026_1','2026-12-16','07:30','F102','Van dap',    'final',  45, NULL),
-- Thi lai mon Toan cao cap A2
('exm-b04','usr-0003','MA102','2026_1','2026-12-20','07:30','F201','Tu luan',    'makeup', 90, 'Thi lai lan 1 - Mon Toan cao cap A2'),
-- Thi lai mon Lap trinh C++
('exm-b05','usr-0003','IT103','2026_1','2026-12-22','13:30','LAB1','Thuc hanh',  'makeup', 90, 'Thi lai lan 1 - Mon Lap trinh huong doi tuong C++');

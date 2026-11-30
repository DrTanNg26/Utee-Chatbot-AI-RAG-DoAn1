-- ============================================================
-- 05_insert_timetable.sql - TKB 15 dong, ky 2026_1
-- Schema: id, user_id, course_id, semester, day_of_week,
--         start_period, end_period, room, lecturer_name
-- ============================================================
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO timetable (
    id, user_id, course_id, semester,
    day_of_week, start_period, end_period,
    room, lecturer_name, week_start, week_end
) VALUES
-- SV A (usr-0002): 5 mon dang hoc ky 2026_1
('tkb-a01','usr-0002','IT204','2026_1','Mon', 1, 3,'P201','TS. Nguyen Minh Tri',  '2026-09-07','2026-12-26'),
('tkb-a02','usr-0002','IT205','2026_1','Tue', 4, 6,'P301','TS. Le Thi Hoa',       '2026-09-07','2026-12-26'),
('tkb-a03','usr-0002','IT206','2026_1','Wed', 1, 3,'P302','PGS. Tran Van Nam',    '2026-09-07','2026-12-26'),
('tkb-a04','usr-0002','IT207','2026_1','Thu', 4, 6,'LAB1','ThS. Pham Thi Lan',   '2026-09-07','2026-12-26'),
('tkb-a05','usr-0002','IT301','2026_1','Fri', 7, 9,'LAB2','ThS. Hoang Van Duc',  '2026-09-07','2026-12-26'),

-- SV B (usr-0003): 5 mon (co 2 mon hoc lai: MA102 + IT103)
('tkb-b01','usr-0003','MA102','2026_1','Mon', 4, 6,'P101','TS. Nguyen Thi Mai',   '2026-09-07','2026-12-26'),
('tkb-b02','usr-0003','IT103','2026_1','Tue', 7, 9,'LAB1','ThS. Pham Van Khanh', '2026-09-07','2026-12-26'),
('tkb-b03','usr-0003','IT204','2026_1','Wed', 4, 6,'P201','TS. Nguyen Minh Tri',  '2026-09-07','2026-12-26'),
('tkb-b04','usr-0003','IT302','2026_1','Thu', 1, 3,'LAB2','ThS. Vu Thi Thanh',   '2026-09-07','2026-12-26'),
('tkb-b05','usr-0003','EN101','2026_1','Fri', 4, 6,'P302','ThS. Nguyen Van Long', '2026-09-07','2026-12-26'),

-- SV C (usr-0004): 5 mon dai cuong nam 1
('tkb-c01','usr-0004','GE101','2026_1','Mon', 7, 9,'P102','TS. Tran Thi Bich',   '2026-09-07','2026-12-26'),
('tkb-c02','usr-0004','MA101','2026_1','Tue', 1, 3,'P201','TS. Le Van Hung',      '2026-09-07','2026-12-26'),
('tkb-c03','usr-0004','PH101','2026_1','Wed', 7, 9,'P301','TS. Nguyen Thi Thu',   '2026-09-07','2026-12-26'),
('tkb-c04','usr-0004','IT101','2026_1','Thu', 7, 9,'LAB1','ThS. Pham Minh Tuan', '2026-09-07','2026-12-26'),
('tkb-c05','usr-0004','IT102','2026_1','Sat', 1, 3,'LAB2','ThS. Hoang Thi Nga',  '2026-09-07','2026-12-26');

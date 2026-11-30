-- ============================================================
-- 01_insert_users.sql - 4 tai khoan demo
-- Schema: user_id, username, password_hash, role, full_name, is_active
-- ============================================================
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO users (user_id, username, password_hash, role, full_name, is_active) VALUES
('usr-0001', 'admin_demo', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/p1yWpWfIe', 'admin',   'Admin UTT',       1),
('usr-0002', '21010001',   '$2b$12$KIXzU0Y0i4V3K1rNqhLnHOxCECFlPQrJ.Hq7K6Tl8GKvYJ.JiXpAC', 'student', 'Nguyen Van A',    1),
('usr-0003', '21010002',   '$2b$12$KIXzU0Y0i4V3K1rNqhLnHOxCECFlPQrJ.Hq7K6Tl8GKvYJ.JiXpAC', 'student', 'Tran Thi B',      1),
('usr-0004', '23010003',   '$2b$12$KIXzU0Y0i4V3K1rNqhLnHOxCECFlPQrJ.Hq7K6Tl8GKvYJ.JiXpAC', 'student', 'Le Van C',        1);
-- Mat khau goc: admin_demo='admin123', con lai='sinhvien123'

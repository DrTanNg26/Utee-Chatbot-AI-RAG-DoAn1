-- ============================================================
-- 03_insert_courses.sql - 43 mon hoc CNTT-UTT
-- Schema: course_id, course_name, credits, prerequisite_course_id,
--         course_type, faculty
-- ============================================================
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO courses (course_id, course_name, credits, prerequisite_course_id, course_type, faculty) VALUES
-- === DAI CUONG (10 mon) ===
('GE101','Triet hoc Mac-Lenin',                3, NULL, 'general',  'Khoa Ly luan Chinh tri'),
('GE102','Kinh te chinh tri Mac-Lenin',         2, NULL, 'general',  'Khoa Ly luan Chinh tri'),
('GE103','Chu nghia xa hoi khoa hoc',           2, NULL, 'general',  'Khoa Ly luan Chinh tri'),
('GE104','Lich su Dang Cong san Viet Nam',      2, NULL, 'general',  'Khoa Ly luan Chinh tri'),
('GE105','Tu tuong Ho Chi Minh',                2, NULL, 'general',  'Khoa Ly luan Chinh tri'),
('GE201','Giao duc the chat 1',                 1, NULL, 'general',  'Khoa Giao duc The chat'),
('GE202','Giao duc the chat 2',                 1,'GE201','general', 'Khoa Giao duc The chat'),
('GE301','Giao duc quoc phong',                 3, NULL, 'general',  'Trung tam GDQP'),
('MA101','Toan cao cap A1',                     4, NULL, 'general',  'Khoa Khoa hoc Co ban'),
('MA102','Toan cao cap A2',                     4,'MA101','general', 'Khoa Khoa hoc Co ban'),

-- === CO SO NGANH (23 mon) ===
('MA201','Giai tich',                           3,'MA102','required','Khoa Khoa hoc Co ban'),
('MA202','Dai so tuyen tinh',                   3,'MA101','required','Khoa Khoa hoc Co ban'),
('MA203','Xac suat thong ke',                   3,'MA102','required','Khoa Khoa hoc Co ban'),
('MA204','Toan roi rac',                        3,'MA101','required','Khoa Khoa hoc Co ban'),
('PH101','Vat ly 1',                            3, NULL, 'required', 'Khoa Khoa hoc Co ban'),
('PH102','Vat ly 2',                            3,'PH101','required','Khoa Khoa hoc Co ban'),
('IT101','Nhap mon Cong nghe thong tin',         3, NULL, 'required', 'Khoa Cong nghe thong tin'),
('IT102','Lap trinh co ban (C)',                 3,'IT101','required','Khoa Cong nghe thong tin'),
('IT103','Lap trinh huong doi tuong (C++)',       3,'IT102','required','Khoa Cong nghe thong tin'),
('IT104','Cau truc du lieu va giai thuat',       3,'IT102','required','Khoa Cong nghe thong tin'),
('IT105','Kien truc may tinh',                   3,'IT101','required','Khoa Cong nghe thong tin'),
('IT106','He dieu hanh',                         3,'IT105','required','Khoa Cong nghe thong tin'),
('IT107','Mang may tinh',                        3,'IT105','required','Khoa Cong nghe thong tin'),
('IT201','Co so du lieu',                        3,'IT102','required','Khoa Cong nghe thong tin'),
('IT202','Lap trinh web co ban',                 3,'IT102','required','Khoa Cong nghe thong tin'),
('IT203','Cong nghe phan mem',                   3,'IT201','required','Khoa Cong nghe thong tin'),
('IT204','Tri tue nhan tao',                     3,'MA204','required','Khoa Cong nghe thong tin'),
('IT205','Hoc may (Machine Learning)',           3,'IT204','required','Khoa Cong nghe thong tin'),
('IT206','Xu ly ngon ngu tu nhien (NLP)',        3,'IT205','required','Khoa Cong nghe thong tin'),
('IT207','Thi giac may tinh (Computer Vision)',  3,'IT205','required','Khoa Cong nghe thong tin'),
('IT208','An toan thong tin',                    3,'IT107','required','Khoa Cong nghe thong tin'),
('IT209','Do an tot nghiep',                    10,'IT203','required','Khoa Cong nghe thong tin'),
('IT210','Thuc tap chuyen nganh',                5,'IT203','required','Khoa Cong nghe thong tin'),

-- === TU CHON (10 mon) ===
('IT301','Lap trinh Python',                     3,'IT102','elective','Khoa Cong nghe thong tin'),
('IT302','Phat trien ung dung di dong',          3,'IT202','elective','Khoa Cong nghe thong tin'),
('IT303','Dien toan dam may (Cloud)',            3,'IT107','elective','Khoa Cong nghe thong tin'),
('IT304','Kiem thu phan mem',                    3,'IT203','elective','Khoa Cong nghe thong tin'),
('IT305','Lap trinh Java nang cao',              3,'IT102','elective','Khoa Cong nghe thong tin'),
('IT306','Xu ly du lieu lon (Big Data)',         3,'IT201','elective','Khoa Cong nghe thong tin'),
('IT307','Deep Learning',                        3,'IT205','elective','Khoa Cong nghe thong tin'),
('IT308','Phat trien game',                      3,'IT102','elective','Khoa Cong nghe thong tin'),
('IT309','Blockchain va ung dung',               3,'IT208','elective','Khoa Cong nghe thong tin'),
('EN101','Tieng Anh chuyen nganh CNTT',          3, NULL, 'elective','Khoa Ngoai ngu');

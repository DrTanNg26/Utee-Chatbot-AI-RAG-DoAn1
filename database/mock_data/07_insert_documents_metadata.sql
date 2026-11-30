-- ============================================================
-- 07_insert_documents_metadata.sql - 26 tai lieu UTT
-- Schema: id, file_name, title, file_path, source_url,
--         document_type, effective_date, is_active, uploaded_at
-- ============================================================
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO documents (id, file_name, title, file_path, document_type, effective_date, is_active) VALUES
-- QUY CHE / QUY DINH (8 tai lieu)
('doc-01','quy_che_dao_tao.pdf',           'Quy che dao tao dai hoc he chinh quy theo tin chi',           'RAG/data/raw/quy_che_dao_tao.pdf',           'regulation','2021-09-01',1),
('doc-02','quy_che_sinh_vien.pdf',         'Quy che sinh vien dai hoc, cao dang chinh quy',               'RAG/data/raw/quy_che_sinh_vien.pdf',         'regulation','2021-09-01',1),
('doc-03','quy_dinh_khen_thuong.pdf',      'Quy dinh ve khen thuong va ky luat sinh vien',                'RAG/data/raw/quy_dinh_khen_thuong.pdf',      'regulation','2022-01-01',1),
('doc-04','quy_dinh_hoc_phi.pdf',         'Quy dinh hoc phi va mien giam hoc phi',                       'RAG/data/raw/quy_dinh_hoc_phi.pdf',         'regulation','2026-09-01',1),
('doc-05','quy_dinh_bang_tot_nghiep.pdf', 'Quy dinh cap phat bang tot nghiep',                            'RAG/data/raw/quy_dinh_bang_tot_nghiep.pdf', 'regulation','2023-01-01',1),
('doc-06','quy_dinh_dang_ky_mon.pdf',     'Quy dinh ve dang ky mon hoc',                                  'RAG/data/raw/quy_dinh_dang_ky_mon.pdf',     'regulation','2024-02-01',1),
('doc-07','quy_dinh_lich_thi.pdf',        'Quy dinh ve lich thi va to chuc thi',                          'RAG/data/raw/quy_dinh_lich_thi.pdf',        'regulation','2024-02-01',1),
('doc-08','quy_dinh_xet_tot_nghiep.pdf',  'Quy dinh xet tot nghiep',                                      'RAG/data/raw/quy_dinh_xet_tot_nghiep.pdf',  'regulation','2023-06-01',1),
-- CHUONG TRINH DAO TAO (5 tai lieu)
('doc-09','ctdt_cntt_2021.pdf',           'Chuong trinh dao tao nganh CNTT - He 2021',                   'RAG/data/raw/ctdt_cntt_2021.pdf',            'curriculum','2021-09-01',1),
('doc-10','de_cuong_co_so_nganh.pdf',     'De cuong chi tiet mon hoc co so nganh CNTT',                   'RAG/data/raw/de_cuong_co_so_nganh.pdf',      'curriculum','2021-09-01',1),
('doc-11','de_cuong_chuyen_nganh.pdf',    'De cuong chi tiet mon hoc chuyen nganh CNTT',                  'RAG/data/raw/de_cuong_chuyen_nganh.pdf',     'curriculum','2022-09-01',1),
('doc-12','ke_hoach_giang_day.xlsx',      'Ke hoach giang day toan khoa K72-K74',                         'RAG/data/raw/ke_hoach_giang_day.xlsx',       'curriculum','2023-09-01',1),
('doc-13','bang_quy_doi_diem.pdf',        'Bang diem chuan quy doi he 10 va he 4',                        'RAG/data/raw/bang_quy_doi_diem.pdf',         'curriculum','2021-09-01',1),
-- SO TAY / HUONG DAN (5 tai lieu)
('doc-14','so_tay_sv_2026_2027.pdf',      'So tay sinh vien nam hoc 2026-2027',                           'RAG/data/raw/so_tay_sv_2026_2027.pdf',       'handbook',  '2026-09-01',1),
('doc-15','huong_dan_cong_thong_tin.pdf', 'Huong dan su dung cong thong tin sinh vien',                   'RAG/data/raw/huong_dan_cong_thong_tin.pdf',  'handbook',  '2024-01-01',1),
('doc-16','huong_dan_lms.pdf',            'Huong dan su dung he thong quan ly hoc tap (LMS)',              'RAG/data/raw/huong_dan_lms.pdf',             'handbook',  '2024-01-01',1),
('doc-17','quy_trinh_giay_to.pdf',        'Quy trinh xin cap cac loai giay to, xac nhan',                 'RAG/data/raw/quy_trinh_giay_to.pdf',         'handbook',  '2024-06-01',1),
('doc-18','thong_tin_ky_tuc_xa.pdf',      'Thong tin ve ky tuc xa va dich vu noi tru',                    'RAG/data/raw/thong_tin_ky_tuc_xa.pdf',       'handbook',  '2026-09-01',1),
-- MAU DON (4 tai lieu)
('doc-19','don_xin_hoc_lai.docx',         'Mau don xin hoc lai, thi lai',                                 'RAG/data/raw/don_xin_hoc_lai.docx',          'form',      NULL,         1),
('doc-20','don_bao_luu.docx',             'Mau don xin bao luu ket qua hoc tap',                          'RAG/data/raw/don_bao_luu.docx',              'form',      NULL,         1),
('doc-21','don_chuyen_nganh.docx',        'Mau don xin chuyen nganh / chuyen truong',                     'RAG/data/raw/don_chuyen_nganh.docx',         'form',      NULL,         1),
('doc-22','don_mien_giam_hoc_phi.docx',   'Mau don xin mien giam hoc phi',                                'RAG/data/raw/don_mien_giam_hoc_phi.docx',    'form',      NULL,         1),
-- THONG BAO (4 tai lieu)
('doc-23','lich_thi_2026_1.pdf',          'Thong bao lich thi chinh thuc ky 1 nam hoc 2026-2027',         'RAG/data/raw/lich_thi_2026_1.pdf',           'announcement','2026-10-15',1),
('doc-24','ke_hoach_thuc_tap_2026.pdf',   'Thong bao ke hoach thuc tap chuyen nganh 2026',                'RAG/data/raw/ke_hoach_thuc_tap_2026.pdf',    'announcement','2026-08-01',1),
('doc-25','thong_bao_hoc_bong.pdf',       'Thong bao tuyen sinh hoc bong 2026-2027',                      'RAG/data/raw/thong_bao_hoc_bong.pdf',        'announcement','2026-09-15',1),
('doc-26','lich_nghi_le_2026_2027.pdf',   'Thong bao lich nghi le, Tet va su kien nam hoc 2026-2027',     'RAG/data/raw/lich_nghi_le_2026_2027.pdf',    'announcement','2026-09-01',1);

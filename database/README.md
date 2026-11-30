# 🗄️ Database - Hệ thống CSDL UTee Chatbot AI

**Đồ án 1 - Phần 4: Đặc tả Cơ sở Dữ liệu & Bộ Dữ liệu Giả lập**
**Database:** SQLite (file-based, không cần cài server)

---

## 📋 Tổng quan

| Mục | Giá trị |
|---|---|
| **Database engine** | SQLite 3 (built-in Python) |
| **File DB** | `database/instance/utee.db` *(hoặc `C:\Users\Admin\AppData\Local\Temp\utee_sqlite\utee.db` nếu đường dẫn có tiếng Việt)* |
| **Số bảng** | 10 bảng |
| **Vector search** | Embedding lưu dạng JSON TEXT (768 chiều), tìm kiếm qua numpy trong Python |
| **Kết nối backend** | `sqlite:///database/instance/utee.db` (SQLAlchemy) |

---

## ⚙️ Yêu cầu

| Phần mềm | Phiên bản | Ghi chú |
|---|---|---|
| **Python** | 3.8+ | Đã có sẵn — module `sqlite3` là built-in |
| **DBeaver Community** | Mới nhất | Xem/sửa dữ liệu trực quan (hỗ trợ SQLite) |

> **Không cần cài thêm bất kỳ thứ gì!** SQLite được tích hợp sẵn trong Python.

---

## 🚀 Khởi động nhanh

### Mở Command Prompt tại thư mục gốc dự án:

```bat
cd "D:\Đồ Án 1\Utee-Chatbot-AI-RAG-DoAn1"
```

### Tạo schema + nạp dữ liệu mẫu (1 lệnh duy nhất):

```bat
python database\init_db.py --seed
```

Hoặc dùng script `.bat`:

```bat
database\scripts\run_all.bat
```

### Kết quả sau khi chạy:

```
==========================================
  UTee Chatbot AI - Khoi tao CSDL SQLite
  DB path: database\instance\utee.db
==========================================

[1/2] Tao schema (bang + index)...
  [OK] 01_create_tables.sql
  [OK] 02_create_indexes.sql

[2/2] Nap du lieu mau (mock data)...
  [OK] 01_insert_users.sql
  [OK] 02_insert_students.sql
  [OK] 03_insert_courses.sql
  [OK] 04_insert_enrollments.sql
  [OK] 05_insert_timetable.sql
  [OK] 06_insert_exams.sql
  [OK] 07_insert_documents_metadata.sql

=============================================
Bang                      So ban ghi
=============================================
  users                            4
  students                         3
  courses                         43
  enrollments                     50
  timetable                       15
  exams                            8
  documents                       26
  document_chunks                  0
  conversations                    0
  messages                         0
=============================================
```

---

## 🔌 Kết nối CSDL

### Connection String cho Backend Python

```python
# SQLAlchemy (sync):
DATABASE_URL = "sqlite:///database/instance/utee.db"

# SQLAlchemy (async - aiosqlite):
DATABASE_URL = "sqlite+aiosqlite:///database/instance/utee.db"

# sqlite3 built-in:
import sqlite3
conn = sqlite3.connect("database/instance/utee.db")
conn.execute("PRAGMA foreign_keys = ON")
```

### Kết nối DBeaver

1. Mở DBeaver → **New Database Connection**
2. Chọn **SQLite**
3. **Path:** Trỏ đến file `D:\Đồ Án 1\Utee-Chatbot-AI-RAG-DoAn1\database\instance\utee.db`
4. Nhấn **Test Connection** → **Finish**

---

## 🛠️ Các lệnh hữu ích

```bat
REM Chỉ tạo schema (không có dữ liệu)
python database\init_db.py

REM Tạo schema + nạp mock data
python database\init_db.py --seed

REM Xóa sạch + tạo lại + nạp mock data
python database\init_db.py --reset

REM Hoặc dùng .bat scripts:
database\scripts\run_all.bat
database\scripts\reset_database.bat
```

```python
# Kiểm tra nhanh trong Python:
import sqlite3
conn = sqlite3.connect("database/instance/utee.db")
for row in conn.execute("SELECT name FROM sqlite_master WHERE type='table'"):
    count = conn.execute(f"SELECT COUNT(*) FROM {row[0]}").fetchone()[0]
    print(f"{row[0]}: {count} ban ghi")
```

---

## 👥 Tài khoản Demo

| Tài khoản | Username | Mật khẩu | Kịch bản |
|---|---|---|---|
| **Sinh viên Giỏi** (Nguyễn Văn A) | `21010001` | `sinhvien123` | 70TC, GPA 3.4, không nợ môn |
| **Sinh viên Nợ môn** (Trần Thị B) | `21010002` | `sinhvien123` | Nợ 2 môn: Toán A2 & LT C++ (điểm F) |
| **Sinh viên Năm 1** (Lê Văn C) | `23010003` | `sinhvien123` | Chưa có điểm, chỉ có TKB |
| **Quản trị viên** | `admin_demo` | `admin123` | Quản trị toàn hệ thống |

> **Lưu ý:** `password_hash` trong DB là bcrypt hash. Backend cần dùng `bcrypt.checkpw()` để xác thực.

---

## 📁 Cấu trúc Thư mục

```
database/
├── schema/                        # SQL tạo cấu trúc CSDL
│   ├── 01_create_tables.sql       # Tạo 10 bảng (SQLite syntax)
│   └── 02_create_indexes.sql      # Tạo indexes tối ưu
│
├── mock_data/                     # SQL nạp dữ liệu mẫu
│   ├── 01_insert_users.sql        # 4 tài khoản demo
│   ├── 02_insert_students.sql     # Hồ sơ 3 sinh viên
│   ├── 03_insert_courses.sql      # 43 môn học CNTT-UTT
│   ├── 04_insert_enrollments.sql  # 50 bản ghi điểm
│   ├── 05_insert_timetable.sql    # TKB kỳ 2026_1 (15 dòng)
│   ├── 06_insert_exams.sql        # Lịch thi T12/2026 (8 bản ghi)
│   └── 07_insert_documents_metadata.sql  # Metadata 26 văn bản UTT
│
├── scripts/                       # Script tiện ích
│   ├── run_all.bat                # Tạo schema + seed (Windows)
│   └── reset_database.bat        # Xóa và dựng lại từ đầu
│
├── instance/                      # Thư mục chứa file DB (tự tạo)
│   └── utee.db                   # File SQLite (tự tạo khi chạy init)
│
├── init_db.py                    # Script Python khởi tạo DB ← CHẠY CÁI NÀY
├── README.md                     # File này
└── data_dictionary.md            # Từ điển dữ liệu chi tiết
```

---

## 🔄 Vector Search cho RAG Pipeline

SQLite không có HNSW index như pgvector. Thay thế bằng:

```python
import sqlite3
import json
import numpy as np

def cosine_similarity(a, b):
    return np.dot(a, b) / (np.linalg.norm(a) * np.linalg.norm(b))

def search_similar_chunks(query_embedding: list, top_k: int = 5):
    conn = sqlite3.connect("database/instance/utee.db")
    rows = conn.execute(
        "SELECT id, content, embedding FROM document_chunks WHERE embedding IS NOT NULL"
    ).fetchall()
    
    results = []
    for chunk_id, content, emb_json in rows:
        emb = np.array(json.loads(emb_json))
        sim = cosine_similarity(np.array(query_embedding), emb)
        results.append((sim, chunk_id, content))
    
    results.sort(reverse=True)
    return results[:top_k]
```

> **Hiệu năng:** Với ~1000-5000 chunks, numpy cosine search đủ nhanh cho demo.  
> Nếu cần tốc độ cao hơn: dùng [FAISS](https://github.com/facebookresearch/faiss) hoặc [sqlite-vec](https://github.com/asg017/sqlite-vec).

---

## ⚠️ Lưu ý Quan trọng

- File `database/instance/utee.db` đã được thêm vào `.gitignore` (không push DB lên git)
- Tất cả dữ liệu là **giả lập** phục vụ demo, không phải dữ liệu thật UTT
- Mật khẩu demo chỉ dùng cho dev/demo, **không dùng production**
- Bảng `document_chunks.embedding` sẽ là `NULL` cho đến khi RAG pipeline xử lý
- Script có tính **idempotent** — dùng `INSERT OR IGNORE`, chạy nhiều lần không lỗi

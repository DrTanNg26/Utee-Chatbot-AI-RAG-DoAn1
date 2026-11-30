"""
init_db.py - Khoi tao co so du lieu SQLite cho UTee Chatbot AI
Dung module sqlite3 built-in cua Python (khong can cai them gi)

Cach dung:
    python database/init_db.py              # Chi tao schema
    python database/init_db.py --seed       # Tao schema + nap mock data
    python database/init_db.py --reset      # Xoa sach + tao lai + nap mock data
"""

import sqlite3
import sys
import os
from pathlib import Path

# ============================================================
# CAU HINH
# ============================================================
# Thu muc goc cua script nay
BASE_DIR = Path(__file__).parent

# File SQLite se duoc tao tai day
# Neu duong dan co tieng Viet, dung duong dan ASCII thay the
_DEFAULT_DB = BASE_DIR / "instance" / "utee.db"
try:
    # Thu voi duong dan goc
    _DEFAULT_DB.parent.mkdir(parents=True, exist_ok=True)
    _test = sqlite3.connect(str(_DEFAULT_DB))
    _test.close()
    DB_PATH = _DEFAULT_DB
except Exception:
    # Fallback: luu o thu muc Temp (ASCII path)
    import tempfile
    _fallback = Path(tempfile.gettempdir()) / "utee_sqlite" / "utee.db"
    _fallback.parent.mkdir(parents=True, exist_ok=True)
    DB_PATH = _fallback
    print(f"[!] Khong the tao DB tai duong dan tieng Viet.")
    print(f"    Su dung fallback path: {DB_PATH}")

# Thu muc chua cac file SQL
SCHEMA_DIR  = BASE_DIR / "schema"
MOCK_DIR    = BASE_DIR / "mock_data"

# Thu tu chay cac file SQL
SCHEMA_FILES = [
    "01_create_tables.sql",
    "02_create_indexes.sql",
]

MOCK_DATA_FILES = [
    "01_insert_users.sql",
    "02_insert_students.sql",
    "03_insert_courses.sql",
    "04_insert_enrollments.sql",
    "05_insert_timetable.sql",
    "06_insert_exams.sql",
    "07_insert_documents_metadata.sql",
]


# ============================================================
# HAM TIEN ICH
# ============================================================
def get_connection() -> sqlite3.Connection:
    """Ket noi toi SQLite database, bat foreign keys."""
    conn = sqlite3.connect(str(DB_PATH))
    conn.execute("PRAGMA foreign_keys = ON")
    conn.execute("PRAGMA journal_mode = WAL")
    conn.execute("PRAGMA encoding = 'UTF-8'")
    return conn


def run_sql_file(conn: sqlite3.Connection, sql_path: Path) -> None:
    """Doc va chay mot file SQL."""
    if not sql_path.exists():
        print(f"  [!] Khong tim thay file: {sql_path}")
        return
    sql = sql_path.read_text(encoding="utf-8")
    conn.executescript(sql)
    print(f"  [OK] {sql_path.name}")


def run_schema(conn: sqlite3.Connection) -> None:
    """Tao cac bang va index."""
    print("\n[1/2] Tao schema (bang + index)...")
    for fname in SCHEMA_FILES:
        run_sql_file(conn, SCHEMA_DIR / fname)


def run_seed(conn: sqlite3.Connection) -> None:
    """Nap du lieu mau (mock data)."""
    print("\n[2/2] Nap du lieu mau (mock data)...")
    for fname in MOCK_DATA_FILES:
        run_sql_file(conn, MOCK_DIR / fname)


def reset_db(conn: sqlite3.Connection) -> None:
    """Xoa toan bo bang va tao lai tu dau."""
    print("\n[!] Xoa toan bo du lieu cu...")
    tables = [
        "messages", "conversations", "document_chunks", "documents",
        "exams", "timetable", "enrollments", "courses", "students", "users"
    ]
    for t in tables:
        conn.execute(f"DROP TABLE IF EXISTS {t}")
    conn.commit()
    print("  [OK] Da xoa tat ca bang")


def print_summary(conn: sqlite3.Connection) -> None:
    """In so ban ghi trong tung bang."""
    tables = [
        "users", "students", "courses", "enrollments",
        "timetable", "exams", "documents", "document_chunks",
        "conversations", "messages"
    ]
    print("\n" + "=" * 45)
    print(f"{'Bang':<25} {'So ban ghi':>12}")
    print("=" * 45)
    cur = conn.cursor()
    for t in tables:
        try:
            cur.execute(f"SELECT COUNT(*) FROM {t}")
            count = cur.fetchone()[0]
            print(f"  {t:<23} {count:>12,}")
        except Exception:
            print(f"  {t:<23} {'(chua co)':>12}")
    print("=" * 45)


# ============================================================
# MAIN
# ============================================================
def main():
    args = sys.argv[1:]
    do_seed  = "--seed"  in args
    do_reset = "--reset" in args

    print("=" * 50)
    print("  UTee Chatbot AI - Khoi tao CSDL SQLite")
    print(f"  DB path: {DB_PATH}")
    print("=" * 50)

    # Xac nhan neu reset
    if do_reset:
        confirm = input("\n[!] CANH BAO: Se xoa TOAN BO du lieu!\n    Nhap 'RESET' de xac nhan: ")
        if confirm.strip().upper() != "RESET":
            print("Da huy. Khong co gi thay doi.")
            sys.exit(0)

    conn = get_connection()
    try:
        if do_reset:
            reset_db(conn)

        run_schema(conn)
        conn.commit()

        if do_seed or do_reset:
            run_seed(conn)
            conn.commit()

        print_summary(conn)
        print("\n[HOAN THANH] CSDL SQLite da san sang!")
        print(f"  File DB: {DB_PATH.resolve()}")

    except Exception as e:
        conn.rollback()
        print(f"\n[LOI] {e}")
        sys.exit(1)
    finally:
        conn.close()


if __name__ == "__main__":
    main()

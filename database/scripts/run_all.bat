@echo off
chcp 65001 >nul
REM ============================================================
REM run_all.bat - Khoi tao toan bo CSDL SQLite
REM Tao schema + nap mock data
REM ============================================================
REM Yeu cau: Python 3.8+ da cai dat
REM Cach dung: Mo Command Prompt tai thu muc goc du an
REM             Goi: database\scripts\run_all.bat
REM ============================================================

echo.
echo ========================================
echo   UTee - Khoi tao CSDL SQLite
echo ========================================
echo.

REM Tim Python
where python >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [LOI] Khong tim thay Python. Hay cai Python 3.8+ va thu lai.
    pause
    exit /b 1
)

echo Dang chay: python database/init_db.py --seed
echo.
python database\init_db.py --seed

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [LOI] Khoi tao that bai!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   HOAN THANH!
echo   File DB: database\instance\utee.db
echo ========================================
pause

@echo off
chcp 65001 >nul
REM ============================================================
REM reset_database.bat - Xoa va dung lai toan bo CSDL SQLite
REM CANH BAO: Lenh nay se XOA TOAN BO DU LIEU!
REM ============================================================

echo.
echo ========================================
echo   CANH BAO: RESET TOAN BO CSDL UTee
echo ========================================
echo.
echo   Se XOA TOAN BO bang va du lieu!
echo   Nhan CTRL+C de huy, hoac...
set /p CONFIRM=   Nhap "RESET" de xac nhan: 

if /i NOT "%CONFIRM%"=="RESET" (
    echo. & echo Da huy lenh reset.
    exit /b 0
)

echo.
python database\init_db.py --reset --seed

if %ERRORLEVEL% NEQ 0 (
    echo [LOI] Reset that bai!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   RESET HOAN THANH - CSDL sach se!
echo ========================================
pause

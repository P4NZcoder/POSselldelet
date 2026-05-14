@echo off
echo ============================================
echo  ปังปอนด์ POS — iPad Deploy Script
echo ============================================
echo.

REM ── หา IP ของเครื่อง ──────────────────────
echo [1/4] กำลังหา IP ของเครื่อง...
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr "IPv4"') do (
  set IP=%%a
  goto :found
)
:found
set IP=%IP: =%
echo    IP ของเครื่องนี้: %IP%
echo.

REM ── สร้าง .env.local ──────────────────────
echo [2/4] สร้าง .env.local...
echo VITE_API_URL=http://%IP%:3001/api > "pos-frontend\.env.local"
echo    เขียนแล้ว: VITE_API_URL=http://%IP%:3001/api
echo.

REM ── Build Frontend ─────────────────────────
echo [3/4] Build frontend สำหรับ Production...
cd pos-frontend
call npm run build
cd ..
echo    Build เสร็จแล้ว!
echo.

REM ── แสดง URL สำหรับ iPad ──────────────────
echo [4/4] พร้อมใช้งาน!
echo.
echo    เปิด Backend (Terminal 1):
echo      cd print-server ^&^& node server.js
echo.
echo    เปิด Frontend (Terminal 2):
echo      cd pos-frontend ^&^& npm run preview
echo.
echo    เปิดบน iPad (Safari):
echo      http://%IP%:4173
echo.
echo    กด Share → Add to Home Screen เพื่อใช้เป็น App!
echo ============================================
pause

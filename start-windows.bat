@echo off
setlocal
cd /d "%~dp0"
title SEO Dashboard - Launcher
if not exist ".venv\Scripts\python.exe" (
  echo [ERROR] Setup not completed. Run setup-windows.bat first.
  pause
  exit /b 1
)
if not exist "node_modules\next\dist\bin\next" (
  echo [ERROR] Frontend dependencies missing. Run setup-windows.bat first.
  pause
  exit /b 1
)
echo Opening backend and frontend in two terminal windows...
start "GSC Backend - localhost 5001" cmd /k "cd /d ""%~dp0"" && "".venv\Scripts\python.exe"" backend_api.py"
start "GSC Frontend - localhost 3000" cmd /k "cd /d ""%~dp0"" && npm run dev"
echo.
echo When both terminals are running, open: http://localhost:3000
echo Backend check: http://localhost:5001/api/status
echo Keep both terminal windows open while using the dashboard.
pause

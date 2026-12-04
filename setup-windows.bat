@echo off
setlocal
cd /d "%~dp0"
title SEO Dashboard - Windows Setup
echo =============================================
echo SEO Dashboard - Windows initial setup
echo =============================================
where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js not found. Install Node.js LTS and reopen this file.
  goto :failed
)
where npm >nul 2>nul
if errorlevel 1 (
  echo [ERROR] npm not found. Reinstall Node.js LTS.
  goto :failed
)
where py >nul 2>nul
if not errorlevel 1 (
  py -3.11 -c "import sys; print(sys.version)" >nul 2>nul
  if not errorlevel 1 (
    set "PYTHON=py -3.11"
    goto :python_ready
  )
)
where python >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Python not found. Install Python 3.11 and enable PATH.
  goto :failed
)
set "PYTHON=python"
:python_ready
echo [1/3] Creating Python virtual environment...
if not exist ".venv\Scripts\python.exe" (
  %PYTHON% -m venv .venv
  if errorlevel 1 goto :failed
)
echo [2/3] Installing backend dependencies...
".venv\Scripts\python.exe" -m pip install -r backend_requirements.txt
if errorlevel 1 goto :failed
echo [3/3] Installing frontend dependencies...
call npm install
if errorlevel 1 goto :failed
echo.
echo [OK] Dependencies installed.
echo Next: double-click start-windows.bat
echo Google API credentials and OpenAI keys must stay on this computer.
pause
exit /b 0
:failed
echo.
echo [FAILED] Setup did not complete. Please copy the error text above.
pause
exit /b 1

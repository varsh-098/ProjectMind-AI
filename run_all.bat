@echo off
echo ========================================================
echo  Launching ProjectMind AI (Nemotron + Backend + Frontend)
echo ========================================================
cd /d "%~dp0"

echo [1/3] Starting Local Nemotron LLM on http://127.0.0.1:8082 ...
start "ProjectMind AI - Nemotron (Port 8082)" "%~dp0run_local_nemotron.bat"

timeout /t 2 /nobreak >nul

echo [2/3] Starting FastAPI Backend on http://127.0.0.1:8081 ...
start "ProjectMind AI - Backend (Port 8081)" "%~dp0run_backend.bat"

timeout /t 2 /nobreak >nul

echo [3/3] Starting Vite Frontend on http://127.0.0.1:5173 ...
start "ProjectMind AI - Frontend (Port 5173)" "%~dp0run_frontend.bat"

echo.
echo ========================================================
echo  All 3 services started!
echo  Open your web browser at: http://127.0.0.1:5173
echo ========================================================
echo.
pause

@echo off
cd /d "%~dp0"
echo ===================================================
echo Running Course Enrollment Portal Tests (pytest)
echo ===================================================
call .\.venv\Scripts\pytest.exe course_enrollment_portal\test_portal.py -v
pause


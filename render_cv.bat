@echo off
REM Render the CVs with render_cv.ps1, which finds R when it is not on the PATH
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0render_cv.ps1"

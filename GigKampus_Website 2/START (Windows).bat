@echo off
title GigKampus local server
cd /d "%~dp0"
echo Starting GigKampus at http://localhost:8080  (close this window to stop)
where python >nul 2>nul && (start "" http://localhost:8080 & python -m http.server 8080 & goto :eof)
where py >nul 2>nul && (start "" http://localhost:8080 & py -m http.server 8080 & goto :eof)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"

@echo off
rem Serve the Welsh localiser at http://localhost:8123/
cd /d "%~dp0"
start http://localhost:8123/
python -m http.server 8123

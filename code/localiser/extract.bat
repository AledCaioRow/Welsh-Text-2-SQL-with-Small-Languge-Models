@echo off
rem Rebuild all work packages (39 databases; aan_1 needs per-column rules, built separately)
cd /d "%~dp0"
python wl_extract.py %*
pause

@echo off
rem Rebuilds every dissertation figure from the banked result files.
rem Double-click this file. Each fig_*.py script reads only banked data,
rem so the output is identical every time unless the data changed.
cd /d "%~dp0"
echo Rebuilding figures...
for %%f in (fig_*.py) do (
    echo   %%f
    python "%%f"
    if errorlevel 1 echo     FAILED: %%f
)
echo.
echo Done. PNG and PDF files are in this folder.
pause

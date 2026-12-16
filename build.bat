@echo off
fasm.exe main.asm main.exe
if errorlevel 1 (
    echo Build error!
    pause
    exit /b
)
echo === RUN PROGRAM ===
main.exe
echo Exit code: %errorlevel%
pause
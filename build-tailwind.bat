@echo off
echo =====================================
echo 🚀 Building Tailwind CSS for your project...
echo =====================================

REM Go to the current directory
cd /d %~dp0

REM Run Tailwind build (check local .bin or global install)
if exist node_modules\.bin\tailwindcss (
    node_modules\.bin\tailwindcss -i ./input.css -o ./output.css --watch
) else (
    tailwindcss -i ./input.css -o ./output.css --watch
)

pause

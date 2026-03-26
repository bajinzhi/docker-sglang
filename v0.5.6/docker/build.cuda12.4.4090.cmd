@echo off
setlocal

where docker >nul 2>nul
if errorlevel 1 (
    echo docker command not found. Please install Docker Desktop or Docker Engine first.
    exit /b 1
)

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "PROJECT_ROOT=%%~fI"

if not defined IMAGE_TAG set "IMAGE_TAG=sglang:0.5.6-cu124-4090"

docker build %* -f "%SCRIPT_DIR%Dockerfile.cuda12.4.4090" -t "%IMAGE_TAG%" "%PROJECT_ROOT%"
exit /b %errorlevel%

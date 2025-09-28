@echo off
echo Starting MyMusicStaff Test Automation...

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

REM Check if npm is available
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: npm is not available
    pause
    exit /b 1
)

REM Install dependencies if node_modules doesn't exist
if not exist "node_modules" (
    echo Installing dependencies...
    npm install
    if %errorlevel% neq 0 (
        echo Error: Failed to install dependencies
        pause
        exit /b 1
    )
)

REM Check if .env file exists
if not exist ".env" (
    echo Warning: .env file not found
    echo Please copy env.example to .env and configure your credentials
    echo.
)

REM Run tests
echo Running tests...
npm test

if %errorlevel% equ 0 (
    echo.
    echo ✅ All tests completed successfully!
) else (
    echo.
    echo ❌ Some tests failed. Check the output above for details.
)

echo.
echo Press any key to exit...
pause >nul

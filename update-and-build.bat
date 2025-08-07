@echo off
echo Updating dependencies to latest versions...

REM Remove node_modules and package-lock to ensure clean install
if exist "node_modules" (
    echo Removing existing node_modules...
    rmdir /s /q node_modules
)

if exist "package-lock.json" (
    echo Removing existing package-lock.json...
    del package-lock.json
)

echo Installing dependencies...
npm install

echo Building project...
npm run build

if %errorlevel% equ 0 (
    echo.
    echo ✅ Build successful! 
    echo.
    echo Next steps:
    echo 1. Test with: npm run inspect
    echo 2. Configure in Claude Desktop config file
    echo.
) else (
    echo.
    echo ❌ Build failed. Check the error messages above.
    echo.
)

pause

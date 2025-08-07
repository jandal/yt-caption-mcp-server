@echo off
echo 🔄 Force Restarting YouTube Caption MCP Server...
echo.

echo Step 1: Killing any existing Claude processes...
taskkill /F /IM "Claude.exe" 2>nul
taskkill /F /IM "node.exe" 2>nul
echo Waiting for processes to terminate...
timeout /t 5 /nobreak > nul

echo.
echo Step 2: Rebuilding server...
cd "H:\Documents\Obsidian\METJM\MCPs\youtube-caption-mcp"
call npm run build

if %errorlevel% neq 0 (
    echo ❌ Build failed!
    pause
    exit /b 1
)

echo.
echo Step 3: Clearing any temp files...
if exist "temp" rmdir /s /q temp 2>nul
if exist "C:\Users\mart\AppData\Local\AnthropicClaude\app-0.12.55\temp" (
    del /q "C:\Users\mart\AppData\Local\AnthropicClaude\app-0.12.55\temp\*.vtt" 2>nul
)

echo.
echo ✅ Server restart preparation complete!
echo.
echo NEXT STEPS:
echo 1. Make sure Claude Desktop is completely closed
echo 2. Wait 10 seconds
echo 3. Start Claude Desktop fresh
echo 4. Try your new YouTube URL
echo.
echo If still having issues, check your Claude Desktop config:
echo Location: %%APPDATA%%\Claude\claude_desktop_config.json
echo.
pause
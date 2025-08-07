@echo off
echo 🔄 Rebuilding YouTube Caption MCP Server...

cd "H:\Documents\Obsidian\METJM\MCPs\youtube-caption-mcp"

echo Compiling TypeScript...
call npm run build

if %errorlevel% equ 0 (
    echo.
    echo ✅ Build completed successfully!
    echo.
    echo The server now includes:
    echo - Artifact creation support
    echo - Better file location (H:\Documents\YouTube-Captions)
    echo - Full content in response for Claude to process
    echo.
    echo Ready to process YouTube videos with artifacts!
) else (
    echo.
    echo ❌ Build failed. Check errors above.
)

echo.
pause

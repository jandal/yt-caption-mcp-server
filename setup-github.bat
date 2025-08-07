@echo off
echo 🚀 GitHub Setup for YouTube Caption MCP Server
echo ================================================
echo.

REM Check if we're in the right directory
if not exist "package.json" (
    echo ❌ Error: Run this script from the youtube-caption-mcp directory
    pause
    exit /b 1
)

echo 📋 Pre-flight checklist:
echo.

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git is not installed. Please install Git first.
    echo Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo ✅ Git is installed

REM Check if we have a .git directory
if not exist ".git" (
    echo 🔧 Initializing Git repository...
    git init
    echo ✅ Git repository initialized
) else (
    echo ✅ Git repository exists
)

REM Build the project
echo 🔨 Building project...
call npm run build

if %errorlevel% neq 0 (
    echo ❌ Build failed. Please fix build errors first.
    pause
    exit /b 1
)

echo ✅ Build successful

REM Add files to git
echo 📦 Adding files to Git...
git add .
git add .gitignore
git add .github/

REM Commit changes if there are any
git diff --staged --quiet
if %errorlevel% neq 0 (
    echo 💾 Committing changes...
    git commit -m "Initial commit: YouTube Caption MCP Server

- Complete MCP server implementation
- TypeScript with Node.js 18+ support  
- yt-dlp integration for caption download
- VTT cleaning and text extraction
- Intelligent summarisation
- Health monitoring and error handling
- Production-ready deployment configuration"
    echo ✅ Changes committed
) else (
    echo ℹ️  No changes to commit
)

echo.
echo 🎯 Next Steps:
echo 1. Create a new repository on GitHub:
echo    - Go to https://github.com/new
echo    - Name: youtube-caption-mcp-server
echo    - Description: MCP server for downloading, cleaning, and summarising YouTube captions
echo    - Make it Public (recommended for MCP servers)
echo.
echo 2. Update package.json with your GitHub username:
echo    - Replace [your-username] with your actual GitHub username
echo.
echo 3. Add the GitHub remote and push:
echo    git remote add origin https://github.com/[your-username]/youtube-caption-mcp-server.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 4. Optional: Add to MCP Registry
echo    - Submit to https://github.com/modelcontextprotocol/servers
echo    - Follow their contribution guidelines
echo.
echo ✨ Your MCP server will then be available for others to use!
echo.
pause

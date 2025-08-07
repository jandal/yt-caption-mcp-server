#!/bin/bash

# GitHub Setup Script for YouTube Caption MCP Server
# This script helps you push your MCP server to GitHub

echo "🚀 GitHub Setup for YouTube Caption MCP Server"
echo "================================================"
echo

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Error: Run this script from the youtube-caption-mcp directory"
    exit 1
fi

echo "📋 Pre-flight checklist:"
echo

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    exit 1
fi

echo "✅ Git is installed"

# Check if we have a .git directory
if [ ! -d ".git" ]; then
    echo "🔧 Initializing Git repository..."
    git init
    echo "✅ Git repository initialized"
else
    echo "✅ Git repository exists"
fi

# Build the project
echo "🔨 Building project..."
npm run build

if [ $? -eq 0 ]; then
    echo "✅ Build successful"
else
    echo "❌ Build failed. Please fix build errors first."
    exit 1
fi

# Add files to git
echo "📦 Adding files to Git..."
git add .
git add .gitignore
git add .github/

# Check if there are changes to commit
if git diff --staged --quiet; then
    echo "ℹ️  No changes to commit"
else
    echo "💾 Committing changes..."
    git commit -m "Initial commit: YouTube Caption MCP Server

- Complete MCP server implementation
- TypeScript with Node.js 18+ support
- yt-dlp integration for caption download
- VTT cleaning and text extraction
- Intelligent summarisation
- Health monitoring and error handling
- Production-ready deployment configuration"
    echo "✅ Changes committed"
fi

echo
echo "🎯 Next Steps:"
echo "1. Create a new repository on GitHub:"
echo "   - Go to https://github.com/new"
echo "   - Name: youtube-caption-mcp-server"
echo "   - Description: MCP server for downloading, cleaning, and summarising YouTube captions"
echo "   - Make it Public (recommended for MCP servers)"
echo
echo "2. Update package.json with your GitHub username:"
echo "   - Replace [your-username] with your actual GitHub username"
echo
echo "3. Add the GitHub remote and push:"
echo "   git remote add origin https://github.com/[your-username]/youtube-caption-mcp-server.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo
echo "4. Optional: Add to MCP Registry"
echo "   - Submit to https://github.com/modelcontextprotocol/servers"
echo "   - Follow their contribution guidelines"
echo
echo "✨ Your MCP server will then be available for others to use!"

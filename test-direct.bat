@echo off
echo 🧪 Testing MCP Server Directly...
echo.

cd "H:\Documents\Obsidian\METJM\MCPs\youtube-caption-mcp"

echo Testing server with Inspector...
call npx @modelcontextprotocol/inspector build/index.js

echo.
echo This should open a web interface where you can test tools directly
echo and see if the server is responding to new URLs correctly.
echo.
pause
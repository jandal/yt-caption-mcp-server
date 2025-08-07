#!/bin/bash

# Update dependencies and build script
echo "Updating dependencies to latest versions..."

# Remove node_modules and package-lock to ensure clean install
if [ -d "node_modules" ]; then
    rm -rf node_modules
fi

if [ -f "package-lock.json" ]; then
    rm package-lock.json
fi

# Install dependencies
echo "Installing dependencies..."
npm install

echo "Building project..."
npm run build

echo "Done! If build successful, you can test with:"
echo "npm run inspect"

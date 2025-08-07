#!/usr/bin/env node

import { spawn } from 'child_process';
import { promises as fs } from 'fs';
import { dirname, join } from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

console.log('🔄 Building YouTube Caption MCP Server...\n');

// Build the project
const buildProcess = spawn('npm', ['run', 'build'], {
  cwd: __dirname,
  stdio: 'inherit',
  shell: true
});

buildProcess.on('close', (code) => {
  if (code === 0) {
    console.log('\n✅ Build completed successfully!');
    console.log('\nNext steps:');
    console.log('1. Test with: npm run inspect'); 
    console.log('2. Configure in Claude Desktop');
    console.log('3. Process YouTube videos with artifacts support!');
  } else {
    console.log('\n❌ Build failed with exit code:', code);
    console.log('Please check the error messages above.');
  }
});

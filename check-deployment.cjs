#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Checking deployment readiness...\n');

let allChecks = true;

// Check 1: Environment file exists
if (fs.existsSync('.env')) {
  console.log('✅ .env file found');

  const envContent = fs.readFileSync('.env', 'utf8');
  if (envContent.includes('VITE_SUPABASE_URL')) {
    console.log('✅ Supabase URL configured');
  } else {
    console.log('❌ Missing VITE_SUPABASE_URL in .env');
    allChecks = false;
  }

  if (envContent.includes('VITE_SUPABASE_ANON_KEY')) {
    console.log('✅ Supabase Anon Key configured');
  } else {
    console.log('❌ Missing VITE_SUPABASE_ANON_KEY in .env');
    allChecks = false;
  }
} else {
  console.log('❌ .env file not found');
  allChecks = false;
}

// Check 2: Backend requirements
if (fs.existsSync('backend/requirements.txt')) {
  console.log('✅ Backend requirements.txt exists');
  const reqs = fs.readFileSync('backend/requirements.txt', 'utf8');
  if (reqs.includes('supabase')) {
    console.log('✅ Supabase dependency found');
  } else {
    console.log('❌ Supabase not in requirements.txt');
    allChecks = false;
  }
} else {
  console.log('❌ Backend requirements.txt not found');
  allChecks = false;
}

// Check 3: Vercel config
if (fs.existsSync('vercel.json')) {
  console.log('✅ vercel.json configuration exists');
  const vercelConfig = JSON.parse(fs.readFileSync('vercel.json', 'utf8'));
  if (vercelConfig.builds && vercelConfig.routes) {
    console.log('✅ Vercel build and route configuration valid');
  } else {
    console.log('❌ Invalid vercel.json configuration');
    allChecks = false;
  }
} else {
  console.log('❌ vercel.json not found');
  allChecks = false;
}

// Check 4: Frontend build
if (fs.existsSync('package.json')) {
  console.log('✅ package.json exists');
  const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
  if (pkg.scripts && pkg.scripts.build) {
    console.log('✅ Build script configured');
  } else {
    console.log('❌ No build script in package.json');
    allChecks = false;
  }
} else {
  console.log('❌ package.json not found');
  allChecks = false;
}

// Check 5: Config file
if (fs.existsSync('src/config.js')) {
  console.log('✅ Frontend API configuration exists');
} else {
  console.log('❌ src/config.js not found');
  allChecks = false;
}

// Final verdict
console.log('\n' + '='.repeat(50));
if (allChecks) {
  console.log('✅ All checks passed! Ready to deploy to Vercel');
  console.log('\nNext steps:');
  console.log('1. Push your code to GitHub');
  console.log('2. Import repository in Vercel');
  console.log('3. Add environment variables in Vercel dashboard');
  console.log('4. Deploy!');
} else {
  console.log('❌ Some checks failed. Please fix issues before deploying.');
  process.exit(1);
}

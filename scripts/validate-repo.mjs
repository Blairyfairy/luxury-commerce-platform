import fs from 'node:fs';
const required = ['README.md','.gitignore','.github/workflows/ci.yml','apps/storefront/package.json','catalog/products.json','infrastructure/terraform/main.tf'];
const missing = required.filter((file) => !fs.existsSync(file));
if (missing.length) { console.error('Missing required files:', missing); process.exit(1); }
JSON.parse(fs.readFileSync('catalog/products.json','utf8'));
console.log('Repository validation passed.');

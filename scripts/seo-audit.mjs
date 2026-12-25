import fs from 'node:fs';
const files = [
  'apps/storefront/src/pages/index.astro',
  'apps/storefront/src/layouts/BaseLayout.astro'
];
const source = files.map((file) => fs.readFileSync(file, 'utf8')).join('\n');
const checks = ['<title>', 'description=', 'canonical', '<h1>'];
const missing = checks.filter((value) => !source.includes(value));
if (missing.length) { console.error('SEO checks failed:', missing); process.exit(1); }
console.log('Basic SEO source audit passed.');

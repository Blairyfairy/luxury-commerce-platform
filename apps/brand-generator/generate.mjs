import fs from 'node:fs';
import path from 'node:path';
const args = process.argv.slice(2);
const slug = args[args.indexOf('--brand') + 1] || process.env.BRAND || 'maison-aurelia';
const output = path.resolve('brands', slug, 'generated');
fs.mkdirSync(output, { recursive: true });
const draft = {
  brand: slug,
  status: 'draft-requires-human-review',
  generatedAt: new Date().toISOString(),
  homepage: {
    eyebrow: 'Independent luxury, thoughtfully selected',
    headline: 'Objects of lasting presence',
    description: 'A considered collection shaped by material, silhouette, and craft.'
  },
  seo: {
    title: 'Curated Luxury Objects and Accessories',
    description: 'Discover a considered collection selected for enduring design and material quality.'
  }
};
fs.writeFileSync(path.join(output, 'brand-draft.json'), JSON.stringify(draft, null, 2) + '\n');
console.log(`Created reviewable draft: ${path.join(output, 'brand-draft.json')}`);

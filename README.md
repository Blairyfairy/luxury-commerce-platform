# Luxury Commerce Platform

A lightweight, AI-assisted static-commerce starter for deploying independently branded luxury storefronts from one shared catalog.

## Architecture

- Astro generates crawlable static HTML.
- Brand manifests control design, voice, domains, metadata, and product selection.
- AI output is generated as reviewable drafts and is never published automatically.
- Amazon S3 stores each static build.
- CloudFront provides HTTPS, caching, and edge delivery.
- Route 53 and ACM support custom domains.
- Terraform provisions the AWS foundation.
- GitHub Actions validates and builds every change.

## Start locally

```bash
cp .env.example .env
npm install --prefix apps/storefront
npm run dev
```

Open the local URL printed by Astro.

## Build a brand

```bash
BRAND=maison-aurelia npm run build
```

## Generate an AI-assisted brand draft

```bash
npm run brand:generate -- --brand maison-aurelia
```

The generator writes reviewable content to `brands/<slug>/generated/`. Review it before copying approved content into the brand manifest or storefront.

## Validate

```bash
npm run validate
npm run seo:audit
```

## Deploy

1. Configure Terraform in `infrastructure/terraform`.
2. Add GitHub repository variables and AWS authentication.
3. Run the deployment workflow or execute `scripts/deploy-brand.sh` locally.

See `docs/DEPLOYMENT.md` and `docs/BRANDING.md`.

#!/usr/bin/env bash
set -euo pipefail
BRAND="${1:-${BRAND:-maison-aurelia}}"
BUCKET="${BUCKET_NAME:?Set BUCKET_NAME}"
DIST="${CLOUDFRONT_DISTRIBUTION_ID:-}"
export BRAND
npm install --prefix apps/storefront
npm run build
aws s3 sync apps/storefront/dist/ "s3://${BUCKET}/" --delete
if [[ -n "$DIST" ]]; then aws cloudfront create-invalidation --distribution-id "$DIST" --paths '/*'; fi

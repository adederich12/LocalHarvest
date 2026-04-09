#!/usr/bin/env bash
set -e

ENVIRONMENT=${1:-"localharvest-prod"}

echo "==> Building front-end assets..."
npm run build

echo "==> Deploying to Elastic Beanstalk environment: $ENVIRONMENT"
eb deploy "$ENVIRONMENT"

echo "==> Done."

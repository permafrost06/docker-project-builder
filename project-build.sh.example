#!/bin/bash
set -euo pipefail

echo ">>> Installing PHP deps ..."
composer install --no-dev --optimize-autoloader

echo ">>> Installing JS deps ..."
pnpm install

echo ">>> Running export ..."
pnpm run export


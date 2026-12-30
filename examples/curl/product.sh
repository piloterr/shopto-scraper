#!/usr/bin/env bash
# ShopTo Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/shopto/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.shopto.net/en/ndo10019509-the-legend-of-zelda-ocarina-of-time-sw-p1206537/

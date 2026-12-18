#!/usr/bin/env bash
# Hemnet Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/hemnet/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.hemnet.se/bostad/radhus-3rum-skanors-vangar-vellinge-kommun-basunallen-27-21705205

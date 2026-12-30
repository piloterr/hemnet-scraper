#!/usr/bin/env bash
# Hemnet Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/hemnet/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.hemnet.se/bostad/villa-14rum-limhamn-malmo-kommun-gamla-gatan-6-21774468

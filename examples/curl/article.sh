#!/usr/bin/env bash
# Boursorama Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/boursorama/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.boursorama.com/actualite-economique/actualites/budget-le-senat-s-oppose-frontalement-au-gouvernement-sur-le-photovoltaique-84751d19109d7aec7830ef34820cff8f

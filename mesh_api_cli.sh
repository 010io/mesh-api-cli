#!/usr/bin/env bash
set -euo pipefail
API_DB="apis.json"
usage(){ echo "Usage: $0 {search <kw>|test <url>}"; exit 1; }
search_api(){ local q="${1:-}"; [ -n "$q" ] || usage; jq -r --arg q "$q" '.[] | select(.name | test($q; "i")) | "\(.name) - \(.url)"' "$API_DB"; }
test_api(){ local url="${1:-}"; [ -n "$url" ] || usage; local start=$(date +%s%3N); local code=$(curl -s -o /dev/null -w "%{http_code}" "$url"); local end=$(date +%s%3N); printf "HTTP %s за %dms\n" "$code" $((end-start)); }
case "${1:-}" in search) search_api "${2:-}";; test) test_api "${2:-}";; *) usage;; esac

!/usr/bin/env bash
# Usage: ./smoke_test.sh <base_url>
set -e
BASE_URL=${1:-http://localhost:3000}

echo "Running smoke tests against $BASE_URL"

# Check health
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" $BASE_URL/health || true)
if [ "$HTTP_CODE" != "200" ]; then
  echo "Healthcheck failed with code $HTTP_CODE"
  exit 1
fi

# Check greet endpoint
BODY=$(curl -s $BASE_URL/api/greet || true)
if [[ $BODY != *"Hello from version"* ]]; then
   echo "Greet endpoint returned unexpected body: $BODY"
   exit 1
fi

echo "Smoke tests passed"



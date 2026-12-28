#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ $(git branch --show-current) != main ]]; then
  echo "Switch to main before deploying." >&2
  exit 1
fi
git pull --ff-only origin main

# Starting the postgres profile alone can leave the API on SQLite.
if ! docker compose --profile postgres config --environment | awk '
  /^DATABASE_TYPE=postgres$/ { pg=1 }
  /^DATABASE_HOST=postgres$/ { host=1 }
  /^DATABASE_PORT=5432$/ { port=1 }
  /^DATABASE_USERNAME=[^[:space:]]/ { user=1 }
  /^DATABASE_PASSWORD=[^[:space:]]/ { password=1 }
  END { exit !(pg && host && port && user && password) }
'; then
  echo "Check .env for DATABASE_TYPE=postgres, DATABASE_HOST=postgres, DATABASE_PORT=5432, DATABASE_USERNAME and DATABASE_PASSWORD." >&2
  exit 1
fi

docker compose --profile postgres up -d --build --wait
docker compose --profile postgres ps

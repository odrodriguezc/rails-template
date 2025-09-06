#!/usr/bin/env bash
set -euo pipefail

cd /app

# If no app yet, drop into bash (do NOT auto-create)
if [ ! -f "Gemfile" ]; then
  echo "No Gemfile found. Starting bash. Create your Rails app manually (e.g.:"
  echo "  rails new . --database=postgresql "
fi

# Existing app: install deps, prep DB, run CMD
bundle install

if [ -f "package.json" ]; then
  yarn install --frozen-lockfile || yarn install
fi

echo "Preparing database..."
bundle exec rails db:prepare

exec "$@"

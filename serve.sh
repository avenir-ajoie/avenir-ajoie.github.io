#!/usr/bin/env bash
# Start a local preview of the site on http://localhost:4000
# The page reloads by itself when a file changes (restart after editing _config.yml).
#
# Usage: ./serve.sh [extra jekyll options]
#   e.g. ./serve.sh --port 4001
#        ./serve.sh --host 0.0.0.0   (to view it from another device on the network)
set -euo pipefail
cd "$(dirname "$0")"

# Debian/Ubuntu name it "bundle3.3" etc., elsewhere it is plain "bundle".
BUNDLE=""
for cmd in bundle $(compgen -c bundle | grep -E '^bundle[0-9.]+$' | sort -rV); do
  if command -v "$cmd" >/dev/null 2>&1; then BUNDLE="$cmd"; break; fi
done
if [ -z "$BUNDLE" ]; then
  echo "Bundler is missing. Install Ruby and Bundler first, for example:" >&2
  echo "  sudo apt install ruby-full build-essential zlib1g-dev" >&2
  exit 1
fi

# Keep the gems inside the project (vendor/bundle, ignored by git): no sudo needed.
export BUNDLE_PATH=vendor/bundle

if ! "$BUNDLE" check >/dev/null 2>&1; then
  echo "Installing the site's gems (first run only, this takes a few minutes)..."
  "$BUNDLE" install
fi

exec "$BUNDLE" exec jekyll serve --livereload "$@"

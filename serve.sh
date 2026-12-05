#!/usr/bin/env bash
# Start a local preview of the site on http://localhost:4000, also reachable
# from other devices on the local network (the script prints the address).
# The page reloads by itself when a file changes (restart after editing _config.yml).
#
# Usage: ./serve.sh [extra jekyll options]
#   e.g. ./serve.sh --port 4001
#        ./serve.sh --host 127.0.0.1 (this computer only, not the local network)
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

# Listen on the local network too, unless a --host was given.
HOST_ARGS=(--host 0.0.0.0)
PORT=4000
args=("$@")
for i in "${!args[@]}"; do
  case "${args[$i]}" in
    -H|--host|--host=*) HOST_ARGS=() ;;
    -P|--port) PORT="${args[$((i+1))]:-$PORT}" ;;
    --port=*) PORT="${args[$i]#--port=}" ;;
  esac
done
if [ ${#HOST_ARGS[@]} -gt 0 ]; then
  echo
  echo "  On this computer:        http://localhost:$PORT"
  # The address of the connection to the outside (not Docker/VM bridges).
  ip=$(ip -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p' \
       || true)
  [ -n "$ip" ] || ip=$(ipconfig getifaddr en0 2>/dev/null || true)
  [ -n "$ip" ] && echo "  From the local network:  http://$ip:$PORT"
  echo
fi

exec "$BUNDLE" exec jekyll serve --livereload "${HOST_ARGS[@]}" "$@"

#!/usr/bin/env sh
set -e

if command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1; then
  exec python3 -m http.server 5500
elif command -v python >/dev/null 2>&1 && python --version >/dev/null 2>&1; then
  exec python -m http.server 5500
else
  exec npx serve -l 5500
fi

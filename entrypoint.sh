#!/bin/sh
set -eu
# Secrets come from platform environment variables only.
# Nothing secret is baked into the image or the Git repo.
if [ -z "${UUID:-}" ] || [ -z "${WS_PATH:-}" ]; then
  echo "UUID and WS_PATH environment variables are required" >&2
  exit 1
fi
PORT="${PORT:-3000}"
sed -e "s/__PORT__/${PORT}/" \
    -e "s/__UUID__/${UUID}/" \
    -e "s/__WS_PATH__/${WS_PATH}/" \
    /usr/local/etc/xray/config.json.template > /tmp/config.json
exec /usr/local/bin/xray run -c /tmp/config.json

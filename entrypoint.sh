#!/bin/bash
set -e

# cloudflared: outbound-only connector, no public port needed.
if [ -n "${TUNNEL_TOKEN:-}" ]; then
  cloudflared tunnel run &
else
  echo "entrypoint: TUNNEL_TOKEN is empty; cloudflared not started" >&2
fi

# magpie web serves the browser UI and the gateway /v1 routes on the same port.
exec /magpie web --addr 0.0.0.0:3430 --no-open

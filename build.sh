#!/bin/bash

# Installiere xcaddy, falls noch nicht installiert
if ! command -v xcaddy &> /dev/null; then
  go install github.com/caddyserver/xcaddy/cmd/xcaddy@latest
fi

# Baue das Caddy-Binary mit dem caddy-l4 Plugin
xcaddy build --with github.com/mholt/caddy-l4

# Baue das Docker-Image
podman build -t custom-caddy-l4 .

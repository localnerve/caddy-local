#!/bin/sh

# reload after Caddyfile changes
docker compose exec -w /etc/caddy caddy caddy reload
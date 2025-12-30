#!/bin/sh

docker run --rm -v $(pwd)/conf/Caddyfile:/etc/caddy/Caddyfile serfriz/caddy-duckdns:latest caddy fmt --overwrite /etc/caddy/Caddyfile 
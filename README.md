# Caddy-local

> My reverse proxy for local testing with SSL using duckdns DNS-01 challenge

## Summary
This container creates a local reverse proxy with SSL to locally hosted services using Let's Encrypt certificates. It uses a [special build of caddy](https://hub.docker.com/r/serfriz/caddy-duckdns) that uses the duckdns module. This is a replacement for nginx-proxy-manager that performs better/reliably under parallel load.

Duckdns allows you to name non-public local names that can be resolved for SSL certificate issuance using the DNS-01 challenge protocol. This is achieved by providing the Duckdns token (token is available on the first page of duckdns after login, kept in .env file locally, not checked in). The token is referenced from the environment in the conf/Caddyfile.

## Docs
* [Full documentation site](https://caddyserver.com/docs/)
* [Caddy official image page](https://hub.docker.com/_/caddy)
* [Caddy duckdns image page](https://hub.docker.com/r/serfriz/caddy-duckdns)

## Conf Directory
This directory holds the [Caddyfile](https://caddyserver.com/docs/caddyfile) and is mapped to the container /etc/caddy directory in the compose file at startup.

## Data
The caddy data and config mounts are docker named mounts that exist in docker separately from the container or image and survive container and image updates. The data directory contains all the certs and private keys. It should not be purged. It can also be extracted using `extract.sh` to the local data directory for deeper persistence requirements.

## Caddyfile Changes
Changes to the Caddyfile require the `reload.sh` script to be run. It could also require the `fmt.sh` command to be run.
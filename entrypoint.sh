#!/bin/sh
set -e

: "${UPSTREAM_URL:?UPSTREAM_URL env var is required (e.g. http://1.1.1.1:80)}"
: "${PROXY_HOST:?PROXY_HOST env var is required (e.g. example.com)}"

envsubst '${UPSTREAM_URL} ${PROXY_HOST}' \
    < /etc/nginx/templates/nginx.conf.template \
    > /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'

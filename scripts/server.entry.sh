#!/usr/bin/env sh

set -eu

: "${CLIENTS_JSON:?required}"
: "${DOMAIN_NAME:?required}"
: "${PRIVATE_KEY:?required}"
: "${SHORT_ID:?required}"
: "${XHTTP_PATH:?required}"

umask 077
envsubst '${CLIENTS_JSON} ${DOMAIN_NAME} ${PRIVATE_KEY} ${SHORT_ID} ${XHTTP_PATH}' \
	< /etc/xray/server.json.template > /etc/xray/server.json

exec xray run -config /etc/xray/server.json

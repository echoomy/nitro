#!/usr/bin/env sh

set -eu

: "${DOMAIN_NAME:?required}"
: "${DOMAIN_EMAIL:?required}"
: "${YANDEX_CLOUD_FOLDER_ID:?required}"
: "${YANDEX_CLOUD_IAM_TOKEN:?required}"

while :; do
	if ./lego run \
		--path /var/lib/lego/ \
		--server "${ACME_SERVER:-letsencrypt}" \
		--dns yandexcloud \
		--email "$DOMAIN_EMAIL" \
		--domains "$DOMAIN_NAME" \
		--accept-tos; then
		echo '[lego] Certificate check succeeded!' >&2
		sleep 43200
	else
		echo '[lego] Certificate check failed!' >&2
		sleep 60
	fi
done

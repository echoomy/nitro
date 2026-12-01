FROM ghcr.io/xtls/xray-core:26.11.9 AS xray

FROM alpine:3.24.4 AS build-base

COPY --from=xray /usr/local/bin/xray /usr/local/bin/xray

RUN apk add --no-cache gettext-envsubst

ENTRYPOINT ["/entry.sh"]

FROM build-base AS start-server

COPY ./templates/server.json.template /etc/xray/server.json.template

COPY --chmod=0755 ./scripts/server.entry.sh /entry.sh

FROM build-base AS start-client

COPY ./templates/client.json.template /etc/xray/client.json.template

COPY --chmod=0755 ./scripts/client.entry.sh /entry.sh

FROM nginx:1.31.1 AS start-decoy

COPY ./templates/decoy.conf.template /etc/nginx/templates/default.conf.template

FROM goacme/lego:v5.2.1 AS start-manager

COPY --chmod=0755 ./scripts/manager.entry.sh /entry.sh

ENTRYPOINT ["/entry.sh"]

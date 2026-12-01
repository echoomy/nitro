# Nitro

This repository contains Docker configuration for an Xray server and client. The client configuration is not yet implemented.

## Installation

Copy the example environment file and fill in the values in `.env`:

```sh
cp .env.example .env
```

| Variable | Description |
| --- | --- |
| `CLIENTS_JSON` | JSON array of VLESS clients, for example `'[{"id":"<client-uuid>"}]'`. Generate a separate UUID for each client with `xray uuid`. |
| `DOMAIN_NAME` | Domain hosted in Yandex Cloud DNS. Point its A record to your server. |
| `DOMAIN_EMAIL` | Contact email for your ACME account. |
| `PRIVATE_KEY` | REALITY private key generated with `xray x25519`. |
| `SHORT_ID` | Shared REALITY short ID. Generate it with `openssl rand -hex 8`. |
| `XHTTP_PATH` | XHTTP path that clients must also configure. |
| `ACME_SERVER` | Optional ACME server. Defaults to Let's Encrypt production. |
| `YANDEX_CLOUD_FOLDER_ID` | ID of the Yandex Cloud folder containing the DNS zone. |
| `YANDEX_CLOUD_IAM_TOKEN` | [Lego-compatible credential](https://go-acme.github.io/lego/dns/yandexcloud/) for a service account with permission to manage the DNS zone. |

Build and start the server stack:

```sh
docker compose up -d --build
```

Lego obtains the initial certificate via DNS-01 and renews it automatically.

Do not commit `.env` or reuse the example client UUIDs.

## Credits

Made by Egor Chumichev. Welcome to Leonida!

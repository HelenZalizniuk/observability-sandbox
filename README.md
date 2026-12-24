# observability-sandbox

Minimal Go 1.25 HTTP service used as a sandbox for an observability stack.

The current phase is a stdlib-only server with version and health endpoints, JSON structured logs, and graceful shutdown. Later phases will add Prometheus, OpenTelemetry, Fluent Bit, Loki, Grafana, and synthetic load testing.

## Run locally

```bash
make run
```

Optional environment variables:

| Variable | Default | Description |
|---|---|---|
| `PORT` | `8080` | Listen port |
| `APP_VERSION` | `1.0.0` | Version string returned by `/` and `/version` |

## Endpoints

- `GET /` and `GET /version` — `200` plain text `Version: <APP_VERSION>`
- `GET /healthz` — `200` plain text `ok`

## Make targets

```bash
make test
make build
make docker-build
```

---
name: clickstack-instrument
description: Use when asked to add OpenTelemetry logs, traces and metrics to a project and send them to a managed ClickStack endpoint over OTLP/HTTP.
---
# Instrument a project for managed ClickStack
1. Detect the stack. Configuration comes from env vars only. Never hardcode, invent or print the endpoint or key. Use a gitignored .env locally.
2. Python: hyperdx-opentelemetry, HYPERDX_API_KEY="Bearer <key>", OTEL_EXPORTER_OTLP_ENDPOINT, OTEL_EXPORTER_OTLP_PROTOCOL=http/protobuf, OTEL_SERVICE_NAME, start with opentelemetry-instrument. With uvicorn use one worker and no reload. If importing LoggingHandler fails, pin opentelemetry-sdk, api and exporter to 1.41.1.
3. Node.js 22.15+: @clickhouse/clickstack-node. Browser: @clickhouse/clickstack-browser behind a same-origin proxy that adds the authorization header.
4. Verify with SELECT counts on otel.otel_logs, otel_traces and otel_metrics_*. Report what was confirmed and what was not.

#!/usr/bin/env bash
set -a; . "$HOME/hillstreet/.env"; set +a
export OTEL_EXPORTER_OTLP_ENDPOINT="$CLICKSTACK_OTLP_ENDPOINT"
export OTEL_EXPORTER_OTLP_PROTOCOL=http/protobuf
export HYPERDX_API_KEY="Bearer $CLICKSTACK_API_KEY"
export OTEL_SERVICE_NAME=fsmarketing
export OTEL_RESOURCE_ATTRIBUTES=deployment.environment=development
export OTEL_LOG_LEVEL=warning
export OTEL_PYTHON_LOG_AUTO_INSTRUMENTATION=false
export DATA_DIR="${DATA_DIR:-/tmp/fsmarketing-data}"
cd "$HOME/hillstreet/fsmarketing" || exit 1
. .venv/bin/activate
exec opentelemetry-instrument uvicorn main:app --host 127.0.0.1 --port ${APP_PORT:-8080}

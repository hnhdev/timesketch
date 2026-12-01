#!/bin/bash
# MARIMO_ALLOW_ORIGINS: public origin(s) behind the reverse proxy, e.g. https://timesketch.example.com
MARIMO_ORIGIN_ARGS=()
if [ -n "$MARIMO_ALLOW_ORIGINS" ]; then
  for origin in ${MARIMO_ALLOW_ORIGINS//,/ }; do
    MARIMO_ORIGIN_ARGS+=(--allow-origins "$origin")
  done
fi
marimo edit --headless --no-token --host 0.0.0.0 --port 8081 --base-url /marimo "${MARIMO_ORIGIN_ARGS[@]}" /home/jovyan/work-marimo &
exec jupyter-lab "$@"

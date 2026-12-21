#!/usr/bin/env bash
set -euo pipefail

: "${MANIFESTBRO_DIR:?Defina MANIFESTBRO_DIR apontando para o checkout do ManifestBro}"
: "${LOCAL_PORT:=50000}"

cd "$MANIFESTBRO_DIR/webroot"
echo "Hospedando ManifestBro somente na rede local, porta $LOCAL_PORT."
echo "Interrompa com Ctrl-C ao terminar."
exec python3 -m http.server "$LOCAL_PORT" --bind 0.0.0.0

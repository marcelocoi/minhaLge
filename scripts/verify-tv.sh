#!/usr/bin/env bash
set -euo pipefail

: "${TV_IP:?Defina TV_IP com o endereço local da TV}"

echo "== Rede =="
ping -c 2 -W 2 "$TV_IP" >/dev/null && echo "ping: OK"

echo "== Telnet root/Homebrew =="
printf 'id\n[ -d /var/lib/webosbrew ] && echo HBC_PRESENT\n' \
  | timeout 8 nc "$TV_IP" 23

echo "== Glasshouse =="
curl --fail --silent --show-error --connect-timeout 5 \
  -o /dev/null -w 'HTTP %{http_code}\n' "http://$TV_IP:8080/"

echo "Verificação concluída. Este script não altera a TV."

#!/usr/bin/env bash
set -euo pipefail

: "${TV_IP:?Defina TV_IP com o endereço local da TV}"
: "${HC_VERSION:=0.3.0}"

hc_url="https://github.com/webosbrew/home-chooser/releases/download/v${HC_VERSION}/org.webosbrew.homechooser_${HC_VERSION}_arm.ipk"

remote_script=$(cat <<EOF
cd /media/internal/downloads
curl -L --fail --silent --show-error --max-time 120 -o homechooser.ipk "$hc_url"
luna-send -i -w 60000 luna://com.webos.appInstallService/dev/install '{"id":"org.webosbrew.homechooser","ipkUrl":"/media/internal/downloads/homechooser.ipk","subscribe":true}'
rm -f homechooser.ipk
EOF
)

printf '%s\n' "$remote_script" | timeout 140 nc "$TV_IP" 23
echo "Home Chooser ${HC_VERSION} instalado. Abra-o na TV para escolher o launcher."

#!/usr/bin/env bash
set -euo pipefail

: "${TV_IP:?Defina TV_IP com o endereço local da TV}"
: "${HOME_GREETING:=Bem vindo a TV de Marcelocoi}"

# Transmit the user-provided text as data, not as shell/Python source.
HOME_GREETING_B64=$(printf '%s' "$HOME_GREETING" | base64 | tr -d '\n')

ACTION="${1:-apply}"

if [ "$ACTION" = "--revert" ]; then
  remote_revert=$(cat <<'EOF'
ASSETS_DIR="/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets"
rm -f /var/lib/webosbrew/init.d/10-home-pt
if mount | grep -q "$ASSETS_DIR"; then
  umount "$ASSETS_DIR" || true
fi
rm -rf /tmp/weboshome-merged
pkill -f "com.webos.app.home" || true
sleep 2
luna-send -n 1 luna://com.webos.applicationManager/launch '{"id":"com.webos.app.home"}' >/dev/null 2>&1 || true
EOF
)
  printf '%s\n' "$remote_revert" | timeout 30 nc "$TV_IP" 23
  echo "Overlay removido e Home original reiniciado."
  exit 0
fi

remote_apply=$(cat <<EOF
set -e
ASSETS_DIR="/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets"
L10N_ORIG="/mnt/lg/wee/ui_l10n/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n"
CUSTOM_DIR="/var/lib/webosbrew/custom"
HOOK_PATH="/var/lib/webosbrew/init.d/10-home-pt"
HOME_GREETING_B64="$HOME_GREETING_B64"

[ -d /var/lib/webosbrew ] || { echo "ERRO: /var/lib/webosbrew nao encontrado"; exit 1; }
mkdir -p "\$CUSTOM_DIR" /var/lib/webosbrew/init.d

L10N_ORIG="\$L10N_ORIG" CUSTOM_DIR="\$CUSTOM_DIR" \
HOME_GREETING_B64="$HOME_GREETING_B64" python3 - <<'PYEOF'
import json
import base64
import os

greeting = base64.b64decode(os.environ["HOME_GREETING_B64"]).decode("utf-8")
l10n_orig = os.environ["L10N_ORIG"]
custom_dir = os.environ["CUSTOM_DIR"]
for name, src in [
    ("tv-home-pt.json", os.path.join(l10n_orig, "pt.json")),
    ("tv-home-pt_PT.json", os.path.join(l10n_orig, "pt_PT.json")),
]:
    with open(src, "r", encoding="utf-8") as f:
        data = json.load(f)
    data["Start a new experience with webOS."] = greeting
    with open(os.path.join(custom_dir, name), "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent="\t")
PYEOF

cat <<'HOOKEOF' > "\$HOOK_PATH"
#!/bin/sh
ASSETS_DIR="/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets"
L10N_ORIG="/mnt/lg/wee/ui_l10n/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n"
CUSTOM_DIR="/var/lib/webosbrew/custom"
MERGED="/tmp/weboshome-merged"

sleep 75

if mount | grep -q "\$ASSETS_DIR"; then
  umount "\$ASSETS_DIR" || true
fi

rm -rf "\$MERGED"
cp -R --no-dereference "\$ASSETS_DIR" "\$MERGED"
rm -f "\$MERGED/i18n"
mkdir -p "\$MERGED/i18n"
cp -R "\$L10N_ORIG/"* "\$MERGED/i18n/"
cp "\$CUSTOM_DIR/tv-home-pt.json" "\$MERGED/i18n/pt.json"
cp "\$CUSTOM_DIR/tv-home-pt_PT.json" "\$MERGED/i18n/pt_PT.json"

mount --bind "\$MERGED" "\$ASSETS_DIR"

pkill -f "com.webos.app.home" || true
sleep 2
luna-send -n 1 luna://com.webos.applicationManager/launch '{"id":"com.webos.app.home"}' >/dev/null 2>&1 || true
HOOKEOF

chmod +x "\$HOOK_PATH"
"\$HOOK_PATH"
EOF
)

printf '%s\n' "$remote_apply" | timeout 45 nc "$TV_IP" 23
echo "Overlay persistente aplicado em /var/lib/webosbrew/init.d/10-home-pt."

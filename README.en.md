<div align="center">

![minhaLge — Sanitized guide for LG webOS](assets/banner.en.svg)

<p>
  <a href="https://github.com/marcelocoi/minhaLge/actions/workflows/ci.yml">
    <img src="https://github.com/marcelocoi/minhaLge/actions/workflows/ci.yml/badge.svg" alt="Quality & Privacy CI">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-31d7ff.svg?style=flat" alt="License: MIT">
  </a>
  <img src="https://img.shields.io/badge/Platform-LG%20webOS-0d253d.svg?style=flat" alt="Platform: LG webOS">
  <img src="https://img.shields.io/badge/Scripts-Bash-1f6feb.svg?style=flat" alt="Scripts: Bash">
  <img src="https://img.shields.io/badge/Data-100%25%20Sanitized-2ea043.svg?style=flat" alt="100% Sanitized">
</p>

<p>
  <a href="README.md">🇧🇷 Português</a> •
  <strong>🇺🇸 English</strong>
</p>

<p>
  <a href="#real-evidence">Evidence</a> •
  <a href="#technical-flow">Technical Flow</a> •
  <a href="#tools-and-references">Tools</a> •
  <a href="#standalone-amazoff-installation">AmazOff</a> •
  <a href="#reproducible-procedure">Procedure</a> •
  <a href="#workarounds-and-why-they-worked">Workarounds</a> •
  <a href="#helper-scripts">Scripts</a> •
  <a href="#reversion">Reversion</a> •
  <a href="#privacy-and-security">Security</a>
</p>

</div>

---

Community guide for **persistent root**, **Homebrew Channel**, **Glasshouse**, and **reversible customization** on LG webOS TVs. This repository documents a real end-to-end setup, fully sanitized: it contains no real IPs, tokens, MAC addresses, OTA IDs, passwords, network names, EXIF/GPS metadata, or unique TV identifiers.

> [!WARNING]
> Use this project only on your own TV and exclusively on a local area network (LAN). Rooting and launcher modifications may void your warranty, cause instability, or require a factory reset.

## What this guide covers

- Preparing **Developer Mode** and checking compatibility on **RootMy.TV**;
- Resolving connectivity issues and per-IP firewall rules between computer and TV;
- Running **ManifestBro** to obtain **persistent root** and install **Homebrew Channel**;
- Deploying **Glasshouse** over root telnet (fallback when Developer Mode SSH is removed);
- Installing **Home Chooser** reversibly and customizing the home screen with a custom wallpaper;
- Customizing the official LG Flutter Home (`com.webos.app.home`) on webOS 10.3.2 via a persistent `i18n` overlay without replacing the stock launcher;
- Post-reboot read-only validation and full reversion back to **LG Home**.

## Real evidence

Screenshots from the actual TV setup after visual sanitization and complete EXIF/GPS metadata removal:

| Root via ManifestBro (`We are ROOT!`) | Post-root panel (`LG App Update Blocker`) |
| :---: | :---: |
| ![ManifestBro achieving root access on LG webOS TV](assets/screenshots/manifestbro-root.jpg) | ![LG App Update Blocker UI with 26 update domains blocked](assets/screenshots/update-blocker.jpg) |
| *Homebrew Channel installation using `/media/internal/downloads` with `We are ROOT!` confirmation.* | *Update domain blocking and local post-root management with no internet exposure.* |

| Customized Flutter Home (`com.webos.app.home`) | Custom screensaver |
| :---: | :---: |
| ![Official LG Home screen with customized greeting text](assets/screenshots/novo-texto-home.jpg) | ![Custom screensaver applied after root](assets/screenshots/screensaver-custom.jpg) |
| *Persistent `i18n` overlay keeping the official LG interface.* | *Complementary visual customization with a custom screensaver.* |

| AmazOff running |
| :---: |
| ![AmazOff with service running and Autostart configured](assets/screenshots/amazoff.jpg) |
| *AmazOff Patcher with its service running and rollback options visible.* |

<details>
<summary>Preview editable wallpaper included in this repository (<code>assets/marcelocoi-home.svg</code>)</summary>
<br>

![Editable custom wallpaper for Glasshouse Home](assets/marcelocoi-home.svg)

</details>

## Technical flow

```mermaid
flowchart LR
  A["Step 1 · Network & UFW<br/>TCP 50000 (LAN)"] --> B["Step 2 · Compatibility<br/>RootMy.TV"]
  B --> C["Step 3 · Root & Homebrew<br/>ManifestBro"]
  C --> D["Step 4 · Telnet Root<br/>Port 23 · uid=0"]
  D --> E["Step 5 · Deploy Glasshouse<br/>Port 8080 (LAN)"]
  E --> F["Step 6 · Home Chooser<br/>Wallpaper & Reversion"]
  F --> G["Step 7 · Post-reboot<br/>./scripts/verify-tv.sh"]
```

## Tools and references

| Tool | Role in procedure | Official reference |
| :--- | :--- | :--- |
| **OpenAI Codex** | Organization, execution, and verification of the procedure | [openai.com/codex](https://openai.com/codex/) |
| **RootMy.TV** | Official compatibility lookup and root method | [rootmy.tv](https://rootmy.tv/) |
| **ManifestBro** | Root exploit and initial Homebrew installation | [slatinsky/manifestbro](https://github.com/slatinsky/manifestbro) |
| **webOS Homebrew Channel** | Persistent root access base and homebrew apps | [webosbrew/webos-homebrew-channel](https://github.com/webosbrew/webos-homebrew-channel) |
| **Glasshouse** | Local dashboard, launcher, wallpapers, and management | [rorygallagher2024/glasshouse](https://github.com/rorygallagher2024/glasshouse) |
| **Home Chooser** | Reversible selection of the app launched by the Home button | [webosbrew/home-chooser](https://github.com/webosbrew/home-chooser) |
| **webOS Dev Manager** | GUI alternative for installing `.ipk` packages | [webosbrew/dev-manager](https://github.com/webosbrew/dev-manager) |
| **AmazOff** | Optional patcher for the stock Amazon Prime Video app | [azoffshowy/AmazOff](https://github.com/azoffshowy/AmazOff) |
| **webos10-homescreen-customization** | Reference for webOS 10 homescreen customization | [mareklarek/webos10-homescreen-customization](https://github.com/mareklarek/webos10-homescreen-customization) |
| **Glasshouse Implementation** | Architecture and implementation notes | [rorygallagher2024.github.io/glasshouse](https://rorygallagher2024.github.io/glasshouse/IMPLEMENTATION/) |

## Standalone AmazOff installation

Want to install only AmazOff? Go directly to [docs/AMAZOFF.en.md](docs/AMAZOFF.en.md). It starts with root/Homebrew requirements and covers Homebrew Channel or official IPK installation, validation, and rollback without requiring Glasshouse, Home Chooser, or the Home overlay.

## Prerequisites

- Compatible LG webOS TV connected to the **same local network (LAN)** as your computer;
- **Developer Mode** installed and enabled on the TV;
- Linux, macOS, or Windows computer with a terminal, `curl`, `nc` (Netcat), and Python 3;
- Backup of important TV settings;
- **No port-forwarding** to the internet: all ports used must remain restricted to the LAN.

## Reproducible procedure

Set variables in your local terminal only. Never save real values in tracked files (see [.env.example](.env.example)):

```bash
export TV_IP="TV_LOCAL_IP"
export PC_IP="PC_LOCAL_IP"
export MANIFESTBRO_DIR="$PWD/manifestbro"
```

### 1. Check network connectivity

```bash
ping -c 3 "$TV_IP"
nc -vz "$TV_IP" 23
```

If your computer hosts ManifestBro, allow only the required TCP port for the TV's IP. On systems with UFW:

```bash
sudo ufw allow from "$TV_IP" to any port 50000 proto tcp
sudo ufw status numbered
```

> [!TIP]
> Being on the same `192.168.x.x` subnet does not guarantee bidirectional connectivity: local firewalls, Wi-Fi client isolation, or guest networks often block incoming connections from the TV.

### 2. Check compatibility

Open [RootMy.TV](https://rootmy.tv/) and verify the OTA ID and firmware shown on your TV. Never flash firmware by trial and error — use only the method indicated for your exact model.

### 3. Run ManifestBro

```bash
git clone https://github.com/slatinsky/manifestbro.git
cd manifestbro
python3 launcher.py --local-ip "$PC_IP" --local-port 50000 --tv-ip "$TV_IP"
```

### 4. Verify root and Homebrew

```bash
printf 'id\n[ -d /var/lib/webosbrew ] && echo HBC_PRESENT\n' \
  | timeout 8 nc "$TV_IP" 23
```

Expected output includes `uid=0(root)` and `HBC_PRESENT`.

### 5. Install Glasshouse

```bash
git clone https://github.com/rorygallagher2024/glasshouse.git
cd glasshouse
bash server/deploy.sh "$TV_IP" --telnet --app
curl -I --connect-timeout 5 "http://$TV_IP:8080/"
```

> [!CAUTION]
> Never expose port `8080` (or `23`, `50000`, `9998`) to the internet.

### 6. Install Home Chooser

```bash
HC_VERSION="0.3.0" TV_IP="$TV_IP" ./scripts/install-home-chooser.sh
```

### 7. Customize the home screen

Convert `assets/marcelocoi-home.svg` to JPEG and upload it to Glasshouse Home, or use the persistent Flutter Home overlay below if you want to keep the stock LG Home UI.

### 8. Persistent overlay for the stock Flutter Home (without replacing the launcher)

On **webOS 10.3.2**, the official Home app (`com.webos.app.home`) is a Flutter app whose assets live in `/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/`. The `i18n` subfolder is a symlink to `/mnt/lg/wee/ui_l10n/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n`.

To customize text on the official LG Home while keeping root and **without installing an alternative launcher, Glasshouse Home, or Home Chooser**:

1. Confirm `id` (`uid=0(root)`) and `/var/lib/webosbrew`.
2. Store modified translations (`"Start a new experience with webOS.": "Bem vindo a TV de Marcelocoi"`) in persistent storage:
   - `/var/lib/webosbrew/custom/tv-home-pt.json`
   - `/var/lib/webosbrew/custom/tv-home-pt_PT.json`
3. Register the executable hook at `/var/lib/webosbrew/init.d/10-home-pt` (**without `.sh` extension**, as Homebrew's `run-parts` may ignore filenames with dots).
4. Apply automatically with:

```bash
TV_IP="$TV_IP" ./scripts/apply-home-overlay.sh
```

Post-reboot validation:

```bash
id
mount | grep '/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets'
grep -i -m1 'Start a new experience' \
  /usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n/pt.json
grep -i -m1 'Start a new experience' \
  /usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n/pt_PT.json
```

## Workarounds and why they worked

See the full technical log in [docs/DIAGNOSTICO.en.md](docs/DIAGNOSTICO.en.md).

### Troubleshooting: why mounting individual files fails when `i18n` is a symlink

Mounting only `pt.json` or `pt_PT.json` directly is unreliable because `i18n` is a symlink to the language partition (`/mnt/lg/wee/ui_l10n/.../i18n`) and Flutter keeps resolving the original symlink. The working method is to create a full overlay of `assets` in `/tmp/weboshome-merged` using `cp -R --no-dereference`, replace the `i18n` symlink with a real directory containing all original languages, overwrite only `pt.json` and `pt_PT.json`, `mount --bind` `/tmp/weboshome-merged` over `assets`, and restart `com.webos.app.home` via Luna bus. Because the mount is volatile, `/var/lib/webosbrew/init.d/10-home-pt` reapplies it on every boot without modifying LG's read-only partition.

## Helper scripts

| Script | Variables | Description | Modifies TV? |
| :--- | :--- | :--- | :---: |
| [`scripts/serve-manifestbro.sh`](scripts/serve-manifestbro.sh) | `MANIFESTBRO_DIR`, `LOCAL_PORT` (`50000`) | Serves ManifestBro `webroot` locally via Python HTTP server | No |
| [`scripts/install-home-chooser.sh`](scripts/install-home-chooser.sh) | `TV_IP`, `HC_VERSION` (`0.3.0`) | Downloads official Home Chooser IPK to `/media/internal/downloads`, installs via `luna-send`, and cleans up | Yes |
| [`scripts/verify-tv.sh`](scripts/verify-tv.sh) | `TV_IP` | Checks connectivity (`ping`), root/Homebrew (`nc :23`), and Glasshouse HTTP (`:8080`) | No |
| [`scripts/apply-home-overlay.sh`](scripts/apply-home-overlay.sh) | `TV_IP`, `HOME_GREETING` | Applies (or reverts with `--revert`) the persistent `i18n` overlay on the stock Flutter Home | Yes |

This repository intentionally has no AmazOff download script: use the [standalone guide](docs/AMAZOFF.en.md) and download the IPK only from the official sources listed there.

## Reversion

1. Open **Home Chooser** on the TV and select `LG Home` (if installed).
2. Disable Glasshouse Home and remove custom wallpapers from the dashboard (if installed).
3. To revert the stock Flutter Home overlay, remove `/var/lib/webosbrew/init.d/10-home-pt`, unmount the overlay, and restart `com.webos.app.home` (or run `TV_IP="$TV_IP" ./scripts/apply-home-overlay.sh --revert`).

## Privacy and security

- Never publish home network IPs, MAC addresses, OTA IDs, tokens, passwords, QR codes, raw logs, EXIF/GPS metadata, or files dumped from the TV.
- Always use placeholders like `TV_LOCAL_IP`, `PC_LOCAL_IP`, and `YOUR_TOKEN`.
- See [SECURITY.md](SECURITY.md) for details.

## License

Distributed under the **MIT** License — see [LICENSE](LICENSE).

## Author
Maintained by **[COI Engenharia](https://coiengenharia.com.br)** • Instagram: [@eng.marcelocoi](https://www.instagram.com/eng.marcelocoi/)

# Technical Diagnosis and History

<p>
  <a href="DIAGNOSTICO.md">🇧🇷 Português</a> •
  <strong>🇺🇸 English</strong>
</p>

This document records the findings, root causes, and sanitized evidence obtained during the real execution of the procedure described in [README.en.md](../README.en.md).

## Initial state

The TV already had **Developer Mode** installed and authenticated. The computer and TV shared the same local network, but the TV browser could not reach the locally hosted manifest on the computer.

## Summary of findings

| Step | Observation | Decision applied |
| :--- | :--- | :--- |
| Compatibility | Check requires OTA ID and firmware version shown on TV | RootMy.TV indicated **ManifestBro** for the tested firmware |
| LAN connectivity | TV browser timed out fetching manifest on port `50000` | UFW rule allowing TCP `50000` restricted to the TV's IP |
| Post-root transport | Developer Mode (and its SSH) may be removed by root | Glasshouse deployed via `--telnet` (Homebrew port `23`) |
| Temporary path | Browser temp path was cleared between stages | Used `/media/internal/downloads` with cleanup afterward |
| Panel type | TV has an LCD panel | OLED-only features left disabled |
| Flutter Home (webOS 10.3.2) | `i18n` is a symlink to `/mnt/lg/wee/ui_l10n/.../i18n` | Full `assets` overlay in `/tmp/weboshome-merged` via `/var/lib/webosbrew/init.d/10-home-pt` |

## Post-reboot validation evidence

After a real TV reboot, all items below were confirmed:

```text
uid=0(root) gid=0(root)
/var/lib/webosbrew exists
/var/lib/webosbrew/init.d/startup.sh exists
Glasshouse responds HTTP 200 on port 8080
Glasshouse has a persistent boot hook
Home Chooser app and service are installed
```

Sanitized screenshots (no EXIF/GPS metadata, OTA ID redacted):

- [Root evidence via ManifestBro](../assets/screenshots/manifestbro-root.jpg)
- [LG App Update Blocker panel evidence](../assets/screenshots/update-blocker.jpg)
- [Customized Flutter Home text evidence](../assets/screenshots/novo-texto-home.jpg)
- [Custom screensaver evidence](../assets/screenshots/screensaver-custom.jpg)

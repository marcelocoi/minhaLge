# AmazOff — standalone installation

This is a standalone path inside `minhaLge`: users who only want AmazOff can follow this page without installing Glasshouse, Home Chooser, or the Home customization overlay.

> [!WARNING]
> The upstream project describes AmazOff as experimental. It changes the behavior of the stock Amazon Prime Video app. Use it only on your own TV, keep the original app available for recovery, and confirm compatibility with your webOS and Amazon app versions.

## What it does

AmazOff is an `.ipk` application that patches the stock Amazon Prime Video app. The upstream project states that it removes ads and suppresses telemetry; the dedicated Amazon remote button may also open the modified version. It does not replace your Amazon account or provide Amazon content.

Source and releases: [azoffshowy/AmazOff](https://github.com/azoffshowy/AmazOff)

## Requirements

- rooted LG webOS TV;
- working Homebrew Channel;
- stock Amazon Prime Video app installed;
- local network connectivity if installing from a computer;
- backup of important TV settings.

If the TV is not rooted yet, follow the [main root guide](../README.en.md) first. To install only AmazOff, stop after confirming these requirements and return to this page.

## Install through Homebrew Channel

1. Open **Homebrew Channel** on the TV.
2. Find **AmazOff Patcher**.
3. Install the available version.
4. Open AmazOff and run **Start Service**.
5. Enable **Autostart** only if you want the patch reapplied after reboot.
6. Launch the stock Amazon Prime Video app.

See the official webOS Homebrew catalog entry: [AmazOff Patcher](https://repo.webosbrew.org/apps/com.amazoff.patcher/).

## Install from an IPK

1. Download the `.ipk` only from the [official project releases](https://github.com/azoffshowy/AmazOff/releases).
2. Install it with [webOS Device Manager](https://github.com/webosbrew/dev-manager).
3. Open AmazOff on the TV.
4. Run **Start Service**.
5. Enable **Autostart** if desired.
6. Launch Amazon Prime Video and look for the patch confirmation when supported by the webOS version.

Do not commit the `.ipk` to this repository. Record only the version used and the official release link.

## Validation and rollback

The installation is working when AmazOff starts without errors, **Start Service** succeeds, Amazon Prime Video still launches, and the patch confirmation appears when supported. If the service fails, inspect AmazOff's details page and verify that the Amazon app version is supported.

To revert, disable **Autostart**, run **Stop Service** if available, reboot, test Amazon Prime Video, and uninstall AmazOff through Homebrew Channel or Device Manager if desired.

The root and Homebrew Channel may remain installed because they are infrastructure prerequisites, not part of the Amazon patch. The upstream README describes AmazOff as early/experimental; record the AmazOff, webOS, and Amazon app versions in compatibility reports.

Never publish private IPs, MAC addresses, OTA IDs, serial numbers, tokens, passwords, raw logs, or files downloaded from the TV. See the [security policy](../SECURITY.md).

<p align="center">
  <img src="./assets/icon.svg" width="128" alt="PS5 Nexus Y2JB" />
</p>
<h1 align="center">PS5 Nexus Y2JB</h1>
<p align="center">
  100% offline YouTube-based PS5 jailbreak and payload autoloader &mdash; keeping your console disconnected and safe from accidental firmware updates.<br>
  Supports firmwares <b>4.03&ndash;13.60</b> &bull; Created by <b><a href="https://github.com/Edigax">Edigax</a></b>.
</p>

> [!WARNING]
> **Testing Disclaimer:** Please test carefully before relying on new builds on your console. Jailbreak payloads interact directly with low-level PS5 kernel and system services and may cause **system instability, unexpected reboots, or kernel panics**.

<p align="center">
  <a href="https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest"><img src="https://img.shields.io/github/v/release/Edigax/PS5-Nexus-Y2JB?style=flat-square&color=FB2C36" alt="Latest Release" /></a>
  <a href="https://github.com/Edigax/PS5-Nexus-Y2JB/actions"><img src="https://img.shields.io/github/actions/workflow/status/Edigax/PS5-Nexus-Y2JB/release.yml?style=flat-square" alt="Build Status" /></a>
</p>

<p align="center">
  <b>UI/UX Preview</b><br>
  <img src="./.github/media/preview.png" width="760" alt="PS5 Nexus Y2JB UI Preview" />
</p>

## Why PS5 Nexus Y2JB?

**PS5 Nexus Y2JB** runs its bundled jailbreak stages 100% offline inside YouTube's splash cache (`download0.dat`) so your PS5 stays completely disconnected and safe from accidental firmware updates:

- **100% offline jailbreak flow.** Zero console network required once `download0.dat` is placed on your PS5; works alongside USB or `/data/` payloads with no cloud calls.
- **Offline Relapse + Lapse coverage.** Wait-free **Relapse** with offline KASLR resolution supports FW `7.00–13.60` (excluding `9.05`); **Lapse** handles FW `4.03–6.50` and `9.05`.
- **Flat low-memory UI.** Clean console panel with zero heavy shadow or gradient compositor layers inside YouTube Cobalt.
- **Bundled `PS5-Nexus-Loader` &amp; drop-in files.** Publishes ready-to-use `download0.dat` and `y2jb_update.zip`, launching `nexus_autoloader/autoload.txt` or offline [**PS5 Nexus Manager**](https://github.com/Edigax/PS5-Nexus-Manager) cleanly.

---

## Setup Instructions

### Option 1: Y2JB Installer (Recommended for Jailbroken PS5)

Compatible with [**jamesst20/ps5-y2jb-installer**](https://github.com/jamesst20/ps5-y2jb-installer):
1. Download `download0.dat` from [Releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest).
2. Run **Y2JB Installer** to install YouTube, block updates, and deploy it directly to `/user/download/PPSA0165*/download0.dat`.

### Option 2: Manual FTP Installation

Install YouTube (`PPSA01650` / `PPSA01651` / `PPSA01652`):

| PS5 Firmware | Recommended YouTube Version |
| :--- | :--- |
| **4.03 &ndash; 12.40** | `v01.000.003` |
| **12.60 &ndash; 13.60** | `v01.000.030` |

Then upload `download0.dat` from [Releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest) via FTP to `/user/download/PPSA0165*/download0.dat`.

### Updating an Existing Y2JB Setup

Download `y2jb_update.zip` from [Releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest), copy it to the root of a USB drive (`/mnt/usb0/y2jb_update.zip` or `/mnt/usb0/nexus_autoloader/y2jb_update.zip`) or `/data/y2jb_update.zip`, and launch YouTube &mdash; the built-in updater applies it offline.

---

## How to Use

### Option 1: PS5 Nexus Manager (Zero Config)

If no `autoload.txt` config is found, **PS5 Nexus Y2JB** runs **PS5 Nexus Loader**, which opens the 100% offline [**PS5 Nexus Manager**](https://github.com/Edigax/PS5-Nexus-Manager) in your browser (`http://<ps5-ip>:8085`).

### Option 2: Manual Config (`autoload.txt`)

- Create `/nexus_autoloader` on a USB drive root (highest priority) or `/data/nexus_autoloader/` internally (or extract `ps5-nexus-mirrors-pack-v1.0.0.zip` downloaded offline from [**PS5 Nexus Mirrors**](https://github.com/Edigax/PS5-Nexus-Mirrors/releases/latest)).
- Add `.elf` / `.bin` payloads and list one filename per line in `autoload.txt` (use `!1000` for a 1000 ms pause between payloads).
- Per-title folders (`nexus_autoloader_PPSA01650`, etc.) override the generic `nexus_autoloader` folder.

---

## PS5 Nexus Ecosystem

| Project | Role | Supported FW | Latest Release |
| :--- | :--- | :--- | :--- |
| **[PS5-Nexus](https://github.com/Edigax/PS5-Nexus)** | Central hub &amp; 100% offline setup guides | `3.00 – 13.60` | [Releases](https://github.com/Edigax/PS5-Nexus/releases/latest) |
| **[PS5-Nexus-WebKit](https://github.com/Edigax/PS5-Nexus-WebKit)** | Offline WebKit tile installer + Wobkot Relapse &amp; PC setup host | `3.00 – 13.60` | [Releases](https://github.com/Edigax/PS5-Nexus-WebKit/releases/latest) |
| **[PS5-Nexus-Loader](https://github.com/Edigax/PS5-Nexus-Loader)** | Unified native ELF autoloader + embedded offline Manager fallback | `All` | [Releases](https://github.com/Edigax/PS5-Nexus-Loader/releases/latest) |
| **[PS5-Nexus-Manager](https://github.com/Edigax/PS5-Nexus-Manager)** | Standalone 100% offline payload manager (`NEXM00001`, port `8085`) | `All` | [Releases](https://github.com/Edigax/PS5-Nexus-Manager/releases/latest) |
| **[PS5-Nexus-Mirrors](https://github.com/Edigax/PS5-Nexus-Mirrors)** | Curated offline payload download catalog &amp; `ps5-nexus-mirrors-pack-v1.0.0.zip` | `All` | [Releases](https://github.com/Edigax/PS5-Nexus-Mirrors/releases/latest) |

---

## For Developers

Requires Python 3, `unzip`, `make`, and `PS5-Nexus-Loader` (`ps5-nexus-loader-v1.0.1`):

```bash
./scripts/download_deps.sh
./build.sh --stable
```

The GitHub release workflow builds `y2jb_update.zip` and packages the FreeBSD UFS2 image directly as `download0.dat`.

---

## Credits

Code references and foundational tooling used by this project:

- **[Gezine](https://github.com/Gezine)** &mdash; Original [Y2JB](https://github.com/Gezine/Y2JB) YouTube Cobalt exploit
- **[itsPLK](https://github.com/itsPLK)** &mdash; [ps5-y2jb-autoloader](https://github.com/itsPLK/ps5-y2jb-autoloader) &amp; hardened [ps5-elfldr](https://github.com/itsPLK/ps5-elfldr)
- **[edisnord](https://github.com/edisnord)**, **[notmaj0r](https://github.com/notmaj0r)**, **[soniciso1](https://github.com/soniciso1)**, **[ntfargo](https://github.com/ntfargo)** &mdash; Relapse kernel exploit
- **[abc](https://github.com/abc)** &amp; psfree team &mdash; Lapse kernel exploit
- **[Edigax](https://github.com/Edigax)** &mdash; **PS5 Nexus Y2JB** UI adaptation, standalone `nexus_autoloader` integration &amp; release pipeline

---

## Support My Work

If this project helped you or saved you time, you can support ongoing development and hardware testing:

| 🇮🇳 India | 🌍 International |
| :---: | :---: |
| <a href="https://buymeachai.ezee.li/Edigax"><img src="https://buymeachai.ezee.li/assets/images/buymeachai-button.png" height="44" alt="Buy Me A Chai (India)" /></a> | <a href="https://buymeacoffee.com/amithedigax"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" height="44" alt="Buy Me A Coffee (International)" /></a> |
| **[Buy Me A Chai](https://buymeachai.ezee.li/Edigax)** &mdash; For Indian users | **[Buy Me A Coffee](https://buymeacoffee.com/amithedigax)** &mdash; For International users |

---

## Disclaimer

This tool is provided as-is for research and educational use only. Use at your own risk.

## License

Licensed under the **GNU General Public License v3.0** &mdash; see [LICENSE](./LICENSE).

<p align="center">
  <img src="./assets/icon.svg" width="128" alt="PS5 Nexus Y2JB" />
</p>
<h1 align="center">PS5 Nexus Y2JB</h1>
<p align="center">
  Offline YouTube-based PS5 jailbreak and payload autoloader with offline KASLR Relapse.<br>
  Supports firmwares <b>4.03&ndash;13.60</b> &bull; Created by <b><a href="https://github.com/Edigax">Edigax</a></b>.
</p>

<p align="center">
  <a href="https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest"><img src="https://img.shields.io/github/v/release/Edigax/PS5-Nexus-Y2JB?style=flat-square&color=FB2C36" alt="Latest Release" /></a>
  <a href="https://github.com/Edigax/PS5-Nexus-Y2JB/actions"><img src="https://img.shields.io/github/actions/workflow/status/Edigax/PS5-Nexus-Y2JB/ci.yml?style=flat-square" alt="Build Status" /></a>
</p>

<p align="center">
  <b>Boot UI/UX Preview</b><br>
  <img src="./.github/media/preview.png" width="760" alt="PS5 Nexus Y2JB UI Preview" />
</p>

## Why PS5 Nexus Y2JB?

**PS5 Nexus Y2JB** runs completely offline inside YouTube's splash cache (`ps5-nexus-y2jb-v1.0.0.dat`) without requiring an active PC server or internet connection after setup:

- **Offline Relapse + Lapse coverage.** Wait-free **Relapse** with offline KASLR resolution supports FW `7.00–13.60` (excluding `9.05`); **Lapse** handles FW `4.03–6.50` and `9.05`.
- **Flat low-memory UI (`#041016` / `#FB2C36`).** Framed header bar, crisp console panel, and zero shadow/gradient compositor layers inside YouTube Cobalt.
- **Bundled `PS5-Nexus-Loader`.** Hands off directly after `elfldr v0.28-8e1af35` startup to your `autoload.txt` chain or **PS5 Nexus Manager**.
- **Y2JB Installer &amp; USB updater ready.** Publishes both `ps5-nexus-y2jb-v1.0.0.dat` and `ps5-nexus-y2jb-v1.0.0.zip` on every release.

---

## Setup Instructions

### Option 1: Y2JB Installer (Recommended for Jailbroken PS5)

Compatible with [**jamesst20/ps5-y2jb-installer**](https://github.com/jamesst20/ps5-y2jb-installer):
1. Download `ps5-nexus-y2jb-v1.0.0.dat` from [Releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest) (rename to `download0.dat` if your installer expects that filename).
2. Run **Y2JB Installer** to install YouTube, block updates, and deploy it to `/user/download/PPSA0165*/download0.dat`.

### Option 2: Manual FTP Installation

Install YouTube (`PPSA01650` / `PPSA01651` / `PPSA01652`):

| PS5 Firmware | Recommended YouTube Version |
| :--- | :--- |
| **4.03 &ndash; 12.40** | `v01.000.003` |
| **12.60 &ndash; 13.60** | `v01.000.030` |

Then upload `ps5-nexus-y2jb-v1.0.0.dat` (as `download0.dat`) from [Releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest) via FTP to `/user/download/PPSA0165*/download0.dat`.

### Updating an Existing Y2JB Setup

Download `ps5-nexus-y2jb-v1.0.0.zip` from [Releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases/latest), copy it to the root of a USB drive as `y2jb_update.zip` (or `/data/y2jb_update.zip`), and launch YouTube &mdash; the built-in updater applies it automatically.

---

## How to Use

### Option 1: PS5 Nexus Manager (Zero Config)

If no `autoload.txt` config is found, **PS5 Nexus Y2JB** runs **PS5 Nexus Loader**, which opens [**PS5 Nexus Manager**](https://github.com/Edigax/PS5-Nexus-Manager) in your browser wired to [**PS5 Nexus Mirrors**](https://github.com/Edigax/PS5-Nexus-Mirrors).

### Option 2: Manual Config (`autoload.txt`)

- Create `/ps5_autoloader` on a USB drive root (highest priority) or `/data/ps5_autoloader/` internally (or extract `ps5-nexus-mirrors-pack-v1.0.0.zip` from `PS5-Nexus-Mirrors`).
- Add `.elf` / `.bin` payloads and list one filename per line in `autoload.txt` (use `!1000` for a 1000 ms pause between payloads).
- Per-title folders (`ps5_autoloader_PPSA01650`, etc.) override the generic `ps5_autoloader` folder.

---

## PS5 Nexus Ecosystem

| Project | Role | Supported FW | Palette | Latest Release |
| :--- | :--- | :--- | :--- | :--- |
| **[PS5-Nexus](https://github.com/Edigax/PS5-Nexus)** | Central hub &amp; setup guides | `3.00 – 13.60` | `#041016` / `#00A4FF` | [Repo](https://github.com/Edigax/PS5-Nexus) |
| **[PS5-Nexus-WebKit](https://github.com/Edigax/PS5-Nexus-WebKit)** | Offline WebKit tile installer + Wobkot Relapse &amp; PC setup host | `3.00 – 13.60` | `#041016` / `#155DFC` | [Releases](https://github.com/Edigax/PS5-Nexus-WebKit/releases/latest) |
| **[PS5-Nexus-Loader](https://github.com/Edigax/PS5-Nexus-Loader)** | Unified native ELF loader + embedded Manager fallback | `All` | `#041016` / `#BBF451` | [Releases](https://github.com/Edigax/PS5-Nexus-Loader/releases/latest) |
| **[PS5-Nexus-Manager](https://github.com/Edigax/PS5-Nexus-Manager)** | Indigo web UI payload manager wired to `PS5-Nexus-Mirrors` | `All` | `#041016` / `#7C86FF` | [Releases](https://github.com/Edigax/PS5-Nexus-Manager/releases/latest) |
| **[PS5-Nexus-Mirrors](https://github.com/Edigax/PS5-Nexus-Mirrors)** | Curated 15-payload feed (`payloads_v2.json`) + `ps5-nexus-mirrors-pack-v1.0.0.zip` | `All` | `#041016` / `#53EAFD` | [Releases](https://github.com/Edigax/PS5-Nexus-Mirrors/releases/latest) |

---

## For Developers

Requires Python 3, `zip`/`unzip`, and `make`:

```bash
./build.sh --stable --download-deps
```

Downloads pinned `ps5-elfldr`, `ps5-kexp`, and latest `PS5-Nexus-Loader`, then builds `y2jb_update.zip` (FreeBSD `download0.dat` UFS2 generation runs automatically in GitHub Actions).

---

## Credits

- **[Edigax](https://github.com/Edigax)** &mdash; **PS5 Nexus Y2JB** integration, flat `#041016` / `#FB2C36` UI, custom icon &amp; release pipeline
- **[Gezine](https://github.com/Gezine)** &mdash; Creator of the original [Y2JB](https://github.com/Gezine/Y2JB)
- **[itsPLK](https://github.com/itsPLK)** &mdash; `ps5-y2jb-autoloader` architecture, `y2jb_updater`, Unified Autoloader, Payload Manager, and hardened `elfldr`
- **[ufm42](https://github.com/ufm42)** &mdash; [kexp](https://github.com/ufm42/kexp) post-jailbreak shellcode
- **[john-tornblom](https://github.com/john-tornblom)** &amp; **[EchoStretch](https://github.com/EchoStretch)** &mdash; `elfldr` &amp; [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk)
- **[edisnord](https://github.com/edisnord)** &amp; **[notmaj0r](https://github.com/notmaj0r)** &mdash; Relapse kernel exploit &amp; offline KASLR resolution
- **[abc](https://github.com/abc)** &amp; psfree team &mdash; Lapse kernel exploit
- **[matem6](https://github.com/matem6)**, **[shahrilnet](https://github.com/shahrilnet)**, **[null_ptr](https://github.com/n0llptr)**, **[BenNoxXD](https://github.com/BenNoxXD)**, **[ntfargo](https://github.com/ntfargo)**, **[flat_z](https://github.com/flatz)**, **[LM](https://github.com/LightningMods)**, **[Feyzee61](https://github.com/Feyzee61)**, **[jamesst20](https://github.com/jamesst20)**, and the PS5 R&amp;D community

---

## Disclaimer

This tool is provided as-is for research and educational use only. Use at your own risk. The developers are not responsible for any damage, data loss, or consequences resulting from the use of this software.

## License

Original Y2JB components remain under the **MIT License** ([LICENSE-MIT](./LICENSE-MIT)); autoloader modifications are licensed under **GPL-3.0** ([LICENSE](./LICENSE)).

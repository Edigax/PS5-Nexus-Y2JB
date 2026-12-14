<p align="center">
  <img src="./assets/icon.svg" width="128" alt="PS5 Nexus Y2JB" />
</p>
<h1 align="center">PS5 Nexus Y2JB</h1>
<p align="center">
  Offline YouTube-based PS5 jailbreak and payload autoloader with offline KASLR Relapse.<br>
  Supports firmwares <b>4.03&ndash;13.60</b> &bull; Created by <b><a href="https://github.com/Edigax">Edigax</a></b>.
</p>

> [!WARNING]
> **Beta / Pre-release Notice:** This project is in **Beta**. Jailbreak payloads interact directly with low-level PS5 kernel and system services and may cause **system instability, unexpected reboots, or kernel panics**. Always keep backups and expect occasional reboots during testing.

<p align="center">
  <a href="https://github.com/Edigax/PS5-Nexus-Y2JB/releases"><img src="https://img.shields.io/github/v/release/Edigax/PS5-Nexus-Y2JB?include_prereleases&style=flat-square&color=FB2C36" alt="Pre-release" /></a>
  <a href="https://github.com/Edigax/PS5-Nexus-Y2JB/actions"><img src="https://img.shields.io/github/actions/workflow/status/Edigax/PS5-Nexus-Y2JB/ci.yml?style=flat-square" alt="Build Status" /></a>
</p>

<p align="center">
  <b>Original design reference (not a capture of the patched UI)</b><br>
  <img src="./.github/media/preview.png" width="760" alt="PS5 Nexus Y2JB UI Preview" />
</p>

## Why PS5 Nexus Y2JB?

**PS5 Nexus Y2JB** is designed to run its bundled jailbreak stages offline inside YouTube's splash cache (`download0.dat`) after installation. Building requires dependency downloads; Manager pages or additional payload downloads may require network access:

- **Offline Relapse + Lapse coverage.** Wait-free **Relapse** with offline KASLR resolution supports FW `7.00–13.60` (excluding `9.05`); **Lapse** handles FW `4.03–6.50` and `9.05`.
- **Flat low-memory UI (`#041016` / `#FB2C36`).** Framed header bar, crisp console panel, and zero shadow/gradient compositor layers inside YouTube Cobalt.
- **Bundled `PS5-Nexus-Loader`.** Hands off directly after `elfldr v0.28-8e1af35` startup to your `nexus_autoloader/autoload.txt` chain or standalone **PS5 Nexus Manager**.
- **Drop-in `download0.dat` &amp; `y2jb_update.zip`.** Published directly with the exact filenames expected by YouTube FTP installs (`/user/download/PPSA0165*/download0.dat`), `ps5-y2jb-installer`, and the built-in USB updater.

---

## Setup Instructions

### Option 1: Y2JB Installer (Recommended for Jailbroken PS5)

Compatible with [**jamesst20/ps5-y2jb-installer**](https://github.com/jamesst20/ps5-y2jb-installer):
1. Download `download0.dat` from [Pre-releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases).
2. Run **Y2JB Installer** to install YouTube, block updates, and deploy it directly to `/user/download/PPSA0165*/download0.dat` (no renaming needed).

### Option 2: Manual FTP Installation

Install YouTube (`PPSA01650` / `PPSA01651` / `PPSA01652`):

| PS5 Firmware | Recommended YouTube Version |
| :--- | :--- |
| **4.03 &ndash; 12.40** | `v01.000.003` |
| **12.60 &ndash; 13.60** | `v01.000.030` |

Then upload `download0.dat` from [Pre-releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases) via FTP to `/user/download/PPSA0165*/download0.dat`.

### Updating an Existing Y2JB Setup

Download `y2jb_update.zip` from [Pre-releases](https://github.com/Edigax/PS5-Nexus-Y2JB/releases), copy it to the root of a USB drive (`/mnt/usb0/y2jb_update.zip` or `/mnt/usb0/nexus_autoloader/y2jb_update.zip`) or `/data/y2jb_update.zip`, and launch YouTube &mdash; the built-in updater applies it automatically.

---

## How to Use

### Option 1: PS5 Nexus Manager (Zero Config)

If no `autoload.txt` config is found, **PS5 Nexus Y2JB** runs **PS5 Nexus Loader**, which opens [**PS5 Nexus Manager**](https://github.com/Edigax/PS5-Nexus-Manager) in your browser (`http://<ps5-ip>:8085`) wired to [**PS5 Nexus Mirrors**](https://github.com/Edigax/PS5-Nexus-Mirrors).

### Option 2: Manual Config (`autoload.txt`)

- Create `/nexus_autoloader` on a USB drive root (highest priority) or `/data/nexus_autoloader/` internally (or extract `ps5-nexus-mirrors-pack-v1.0.1.zip` from `PS5-Nexus-Mirrors`).
- Add `.elf` / `.bin` payloads and list one filename per line in `autoload.txt` (use `!1000` for a 1000 ms pause between payloads).
- Per-title folders (`nexus_autoloader_PPSA01650`, etc.) override the generic `nexus_autoloader` folder.

---

## PS5 Nexus Ecosystem

| Project | Role | Supported FW | Palette | Pre-release |
| :--- | :--- | :--- | :--- | :--- |
| **[PS5-Nexus](https://github.com/Edigax/PS5-Nexus)** | Central hub &amp; setup guides | `3.00 – 13.60` | `#041016` / `#00A4FF` | [Pre-releases](https://github.com/Edigax/PS5-Nexus/releases) |
| **[PS5-Nexus-WebKit](https://github.com/Edigax/PS5-Nexus-WebKit)** | Offline WebKit tile installer + Wobkot Relapse &amp; PC setup host | `3.00 – 13.60` | `#041016` / `#155DFC` | [Pre-releases](https://github.com/Edigax/PS5-Nexus-WebKit/releases) |
| **[PS5-Nexus-Loader](https://github.com/Edigax/PS5-Nexus-Loader)** | Unified native ELF loader + embedded Manager fallback | `All` | `#041016` / `#BBF451` | [Pre-releases](https://github.com/Edigax/PS5-Nexus-Loader/releases) |
| **[PS5-Nexus-Manager](https://github.com/Edigax/PS5-Nexus-Manager)** | Indigo web UI payload manager (`NEXM00001`, port `8085`) | `All` | `#041016` / `#7C86FF` | [Pre-releases](https://github.com/Edigax/PS5-Nexus-Manager/releases) |
| **[PS5-Nexus-Manager-App](https://github.com/Edigax/PS5-Nexus-Manager-App)** | Native offline folder title (`PPSA69500`) | `All` | `#041016` / `#7C86FF` | [Pre-releases](https://github.com/Edigax/PS5-Nexus-Manager-App/releases) |
| **[PS5-Nexus-Mirrors](https://github.com/Edigax/PS5-Nexus-Mirrors)** | Curated payload feed (`payloads_v2.json`) + `ps5-nexus-mirrors-pack-v1.0.1.zip` | `All` | `#041016` / `#53EAFD` | [Pre-releases](https://github.com/Edigax/PS5-Nexus-Mirrors/releases) |

---

## UI compatibility update (fresh 1.0.0 release)

The patch retains Nexus branding, colors, header, console, progress bar, and footer.
It replaces the flex-based overlay with explicit positioning on a 1920×1080 canvas,
uses the existing PNG instead of inline SVG, fits both viewport dimensions, and
cleans up resize listeners. Logs are capped and older wrapped entries are trimmed;
progress values are bounded to 0–100. The console error fallback is retained:
messages containing `[ERROR]` or `[-]` hide the overlay to expose diagnostics.

**Status:** JavaScript syntax and mocked UI smoke tests were checked during patch
preparation. Actual PS5/Cobalt rendering, dependency downloads, and the full console
build have NOT been validated here. Treat 1.0.0 as a candidate for console testing.
Firmware coverage above is inherited from the project, not newly verified by this patch.
The exploit, offline KASLR logic, loader, and updater code are unchanged.
This is a Cobalt/V8 entry point, not a new WebKit/Wobkot integration.

### Browser preview

Open `ui-preview/index.html` in Safari or Chrome. It is an offline visual simulation
with illustrative messages and timing, not the actual jailbreak. If using the
animated preview, Pause/Resume and Replay are provided. No exploit or payload runs.
Browser rendering does not establish compatibility with PS5/Cobalt.

## For Developers

### Build the updater ZIP on macOS

Install Xcode Command Line Tools (`xcode-select --install`) if needed. Python 3.9+,
Git, and Make are sufficient for the supplied packaging scripts; no PS5 SDK is
needed because native dependencies are downloaded prebuilt.

In the project root:

```bash
chmod +x build.sh scripts/download_deps.sh
./build.sh --stable --download-deps
```

The output is `y2jb_update.zip`. This is the updater package, not a DAT image.
The script downloads pinned `ps5-elfldr` and `ps5-kexp`, plus the latest
`PS5-Nexus-Loader`. Internet access is needed, and the latest loader dependency
can change between builds. Do not rename this ZIP to `.dat`.

### Build download0.dat through GitHub Actions

1. Commit this source to your repository, including `.github/workflows/release.yml`.
2. Open **Actions → Release PS5-Nexus-Y2JB → Run workflow**.
3. Select the patched branch and use a fresh tag, e.g. `ps5-nexus-y2jb-v1.0.0`.
4. Wait for the dependency, packaging, and FreeBSD UFS2-image steps to succeed.
5. Download `ps5-nexus-y2jb-v1.0.0.dat` and/or `ps5-nexus-y2jb-v1.0.0.zip`
   from **Releases**. Asset filenames follow the Makefile version, not a custom tag.

The release workflow uses a FreeBSD VM for DAT creation; the macOS build command
only creates the update ZIP. The ordinary Verify workflow only checks packaging.
Previous releases and tags are now preserved. Reusing a release tag still replaces
that release's matching assets, so use a new tag for testing. Release publishing
requires Actions with repository contents-write permission.

Keep your previous working package before testing. The repository source archive
is neither an updater package nor an installable DAT image.

### Uploading this update

See `UPLOAD-GUIDE.md` for browser-upload and release instructions.
Do not place the outer `PS5-Nexus-Y2JB-main` directory inside your repository.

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

### Fresh release version reset

This candidate intentionally uses version 1.0.0. An installed 1.0.1 may not
treat it as an upgrade; the update path has not been verified. Use an unused
release tag (for example ps5-nexus-y2jb-v1.0.0-fresh1) for the new source commit.
After verifying the new release, unwanted older releases can be deleted manually.
The supplied workflow never automatically deletes older releases.

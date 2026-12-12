# Changelog

## [ps5-nexus-y2jb-v1.0.1] — UI compatibility candidate

- Preserve Nexus visual structure while replacing Flexbox and inline SVG in the overlay with explicit positioning and the existing PNG logo.
- Fit the overlay to both viewport dimensions; handle resize and listener cleanup.
- Bound progress values and trim older log entries, including wrapped lines when measured height exceeds the panel.
- Retain PLK-style diagnostic fallback on `[ERROR]` / `[-]` messages.
- Add a standalone UI-only HTML preview and upload instructions.
- Document macOS ZIP packaging, FreeBSD/GitHub DAT generation, offline scope, and test limitations.
- Bump package version to 1.0.1. Preserve previous releases/tags in the release workflow and pass the manual tag input through an environment variable rather than shell-source interpolation.
- No changes to exploit, offline KASLR, loader, or updater implementation.
- Validation: syntax and mocked UI checks only; full build and PS5/Cobalt testing remain required.

## [ps5-nexus-y2jb-v1.0.0]

- Initial **PS5 Nexus Y2JB** release built around offline YouTube execution for PS5 firmwares **4.03 – 13.60**
- Includes **Relapse** with offline KASLR resolution (`7.00 – 13.60`, excluding `9.05`) and **Lapse** fallback (`4.03 – 6.50` / `9.05`)
- Bundles `elfldr`, `kexp`, and **[PS5-Nexus-Loader](https://github.com/Edigax/PS5-Nexus-Loader)** (`ps5-nexus-loader-v1.0.0.elf`)
- Flat, low-memory `#041016` / `#FB2C36` Nexus UI with zero heavy compositing styles
- Publishes `ps5-nexus-y2jb-v1.0.0.dat` (`ps5-y2jb-installer` &amp; FTP compatible) and `ps5-nexus-y2jb-v1.0.0.zip`

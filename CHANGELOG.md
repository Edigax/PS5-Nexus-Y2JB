# Changelog

## [ps5-nexus-y2jb-v1.0.1] - Beta / Pre-release

- Publish release artifacts directly as `download0.dat` and `y2jb_update.zip` for drop-in PS5 FTP (`/user/download/PPSA0165*/download0.dat`), `ps5-y2jb-installer`, and USB updater compatibility without manual file renaming.
- Point updater zip lookups and dependency pinned tag to standalone `nexus_autoloader` and `ps5-nexus-loader-v1.0.1`.

## [ps5-nexus-y2jb-v1.0.0] - Fresh release candidate

This fresh 1.0.0 release includes the UI compatibility patch previously prepared
as a 1.0.1 candidate. Reusing a version/tag is a deliberate release reset, not an
upgrade from an installed 1.0.1. Test the installation/update behavior explicitly.

- Retain the existing Cobalt/V8 entry point, Relapse/offline KASLR and Lapse code,
  Nexus Loader handoff, and updater implementation without runtime changes.
- Preserve Nexus branding, colors, header, console, progress bar and footer.
- Replace the flex-based overlay and inline SVG with explicit positioning and PNG.
- Fit both viewport dimensions; clean up resize listeners and trim older log lines.
- Bound progress values and preserve diagnostic fallback on errors.
- Include the standalone simulated HTML preview and updated build documentation.
- Preserve older releases in CI. One-time cleanup is a separate confirmed operation.

Validation: source syntax and mocked UI tests only. Dependency downloads, full
GitHub/FreeBSD build, release automation, and PS5 rendering require user testing.
Firmware coverage is inherited from the original source, not revalidated here.

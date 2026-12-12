# Nexus UI compatibility patch

Preserves Nexus branding, colors, header, console, progress bar and footer.
Replaces Flexbox and inline SVG with explicit positions and the existing PNG.
Fits a 1920x1080 canvas using BOTH viewport dimensions; handles resize cleanup.
Caps the bottom-aligned log at 20 entries and trims older wrapped messages when
measured content exceeds the panel. Clamps progress to 0–100.

Only src/main.js UI functions and src/splash.html are modified.
All non-UI application code, loader, exploit, updater and build files are unchanged.
PLK's diagnostic fallback is retained: [ERROR] or [-] hides the overlay.
If the UI disappears during boot, inspect the underlying diagnostic log.

Validation: JavaScript syntax and mocked DOM smoke tests passed (construction,
five viewport fits, progress clamping, log cap, recreation and listener cleanup).
No browser rendering or PS5/Cobalt validation was possible here.

Open ui-preview/index.html for a standalone UI-only browser preview.
It executes no exploit or payload. Browser rendering is not a console test.

Build using the existing project process: ./build.sh --stable
This archive is SOURCE, not an installable download0.dat or updater archive.
Dependency downloads and the console build were not run in this offline environment.

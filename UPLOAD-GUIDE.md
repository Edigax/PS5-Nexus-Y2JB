# Upload guide — 1.0.1 UI compatibility candidate

This package is based on the source ZIP supplied in this conversation, not a fresh
checkout of GitHub. If the live repository has newer edits, merge these changes;
do not overwrite them blindly. No push, release, or console build was performed.

## Recommended: upload only the changed/new files

Keep these paths relative to the repository root:

- `.github/workflows/release.yml`
- `CHANGELOG.md`
- `Makefile`
- `README.md`
- `UI-FIX-NOTES.md`
- `UPLOAD-GUIDE.md`
- `src/main.js`
- `src/splash.html`
- `ui-preview/icon0.png`
- `ui-preview/index.html`

The full source ZIP includes unchanged project files for convenience. The changes-only
ZIP includes exactly the list above. Extract either ZIP; do not commit the ZIP itself.
Open the inner PS5-Nexus-Y2JB-main folder and copy its contents into the repository
root. Do not create an extra nested project directory. Do not delete other files.

On macOS, Command+Shift+. shows hidden files, including .github. If the browser
upload skips hidden folders, edit .github/workflows/release.yml directly on GitHub
or use a local Git checkout/GitHub Desktop. Confirm that this workflow change is
included before running a release. Review the diff and commit on a test branch first.

If your GitHub repository still exactly matches the supplied original source ZIP,
you can upload all inner-folder contents instead; unchanged files need no new commit.

## Build and test

Follow README.md for macOS updater packaging or GitHub Actions DAT generation.
Use a new tag (e.g. ps5-nexus-y2jb-v1.0.1). Old releases are preserved, but publishing
again to an existing tag replaces matching assets. Keep a known-good install package.
The HTML preview is a simulation and must not be installed as the jailbreak.
The source archive is not y2jb_update.zip and is not download0.dat.

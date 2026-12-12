# Browser upload - fresh 1.0.0 source

Extract this ZIP. Upload the contents of the inner PS5-Nexus-Y2JB-main folder
into the repository root, preserving subfolders. Do not upload the ZIP itself
or nest the outer folder. On Mac, Command+Shift+. reveals .github.
Review changes before committing; this package is based on the supplied source,
not a fresh checkout of your live repository.

Suggested commit title:
release: prepare Nexus Y2JB v1.0.0 with UI compatibility fixes

Then run Actions > Release PS5-Nexus-Y2JB > Run workflow on the updated branch.
Use a NEW tag, such as ps5-nexus-y2jb-v1.0.0-fresh1 (if unused). Assets use
Makefile version 1.0.0 regardless of that tag. Reusing an existing tag does not
move it to this source commit, so do not reuse an old tag for this build.

The workflow preserves old releases. After the new release builds successfully
and is verified, delete unwanted older releases manually in GitHub Releases.
This archive does not automate deletion, push commits, or preload commit messages.
Do not install this source ZIP as an updater or rename it download0.dat.
Console rendering/full build have not been tested here. Preserve a known-good build.

# Development Checkpoint — ColorTown

- Repository: `moeinmehrabanstarboy/learni`
- Active branch: `development`
- Latest verified implementation commit before this checkpoint: `25f3f63f91c307696dbaf8dc251293bd38184639`
- Initial development commit: `00d7e18458799f94ec8f864966390d8ba950c214`
- Main safety: `main` ref was checked and returned 404; no commit, ref update, merge, or direct modification was made to `main`.
- Project version: `1.2.0`, Android versionCode `3`, application ID `com.colortown.app`.
- Complete source archive: `releases/ColorTown-Source-1.2.0.tar.xz.b64` (base64 transport encoding).
- Decoded archive size: 27,192 bytes.
- Source archive SHA-256: `b09cda803a435d14396aa47c2d558ab67598fb6318833d960bf5b15a3362466d`.

## Completed

- Registered the ColorTown project on the `development` branch.
- Stored a complete compressed Android Studio + PWA source archive in the repository and added a SHA-256 checksum.
- Added Linux/macOS and Windows source restoration scripts that verify archive integrity before extraction.
- Added English README, Persian project overview, changelog, and this checkpoint.
- Added Android APK GitHub Actions workflow on pushes to `development` and manual dispatch.
- CI restores the source archive, verifies its SHA-256, validates JavaScript and the manifest, runs the game progression test, builds the Android debug APK, verifies the APK file exists, and uploads it as an artifact.
- Football coloring art is original detailed adult-athlete vector line art, with separate closed paint areas and no real-person likeness or club logos.

## Tests performed locally

- Archive checksum verification: passed.
- XZ archive extraction and presence of both `android/` and `pwa/` trees: passed.
- `node --check pwa/app.js`: passed.
- `node --check android/app/src/main/assets/www/app.js`: passed.
- PWA manifest JSON validation: passed.
- `node pwa/tests/smoke-test.cjs`: passed:
  - 12 neighborhoods
  - 36 unique drawings
  - 3 paintable regions per drawing
  - 36 completed drawings
  - 108 stars
  - all 12 neighborhoods completed
  - local progress persistence passed

## Pending / not yet verified

- Latest GitHub Actions run 1 on commit `fd07c1426cccdc3a5810dc8682f99d763f1fee3b` was cancelled because subsequent documentation commits were pushed while it was running; the workflow now has `cancel-in-progress: false` to prevent this. A clean run on the final implementation is still pending.
- GitHub Actions Android build completion and downloadable APK artifact.
- Installation and interaction test on a physical Android device.
- A release-signed APK; the configured CI output is a debug APK for device testing.

## Next action

Inspect the latest workflow run on `development` after this checkpoint commit. If successful, download the `ColorTown-Android-debug` artifact, verify the APK archive contents and SHA-256, and provide it to the user. If it fails, inspect the failing job logs and fix the workflow/build without touching `main`.

## Source layout restored by archive

- `android/`: Gradle app, Java WebView host, Android manifest/resources, icons and bundled game assets.
- `pwa/`: game HTML/CSS/JavaScript, vector artwork, installation manifest, Service Worker, local launcher and progression smoke test.

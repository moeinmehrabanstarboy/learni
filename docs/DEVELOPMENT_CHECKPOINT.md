# Development Checkpoint — ColorTown

- Repository: `moeinmehrabanstarboy/learni`
- Active branch: `development`
- Latest successful APK source commit: `b069e9191f2f03835204ea0a8f050b0d065e7180`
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
- Updated Android SDK setup to `android-actions/setup-android@v4` and restricted package installation to supported packages; removed the deprecated `tools` package request.
- Isolated build concurrency per workflow run to prevent stale runs from cancelling the latest build.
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

## Android APK build and artifact verification

- GitHub Actions run: [Run #6](https://github.com/moeinmehrabanstarboy/learni/actions/runs/50665426117)
- Run conclusion: `success`; all CI steps passed, including SDK setup, JavaScript/manifest checks, progression smoke test, Gradle build, APK existence verification, and artifact upload.
- Artifact ID: `17381993078`, artifact name: `ColorTown-Android-debug`.
- Artifact archive contained `app-debug.apk`.
- APK size: 42,635 bytes.
- APK SHA-256: `d126b1a674cb9e6f2fc2073f7cbae0674f257a46b8959f37dcabb64eb8cd608e`.
- APK archive integrity: `unzip -t` passed.
- Required Android package entries verified: `AndroidManifest.xml`, DEX bytecode, `resources.arsc`, embedded game HTML/JS/CSS, SVG icon and mascot assets.
- APK is a Gradle debug build intended for device testing, not a Play Store release-signed build.

## Pending / not yet verified

- Physical installation and touch/audio testing on an Android device.
- A release-signed APK; the generated APK is a debug build for testing.

## Next action

Install `ColorTown-1.2.0-debug.apk` on an Android device and test launch, coloring input, saved progress, and TextToSpeech. Record any reported device-specific issue here and continue on `development` only. Do not merge to `main` without explicit approval.

## Source layout restored by archive

- `android/`: Gradle app, Java WebView host, Android manifest/resources, icons and bundled game assets.
- `pwa/`: game HTML/CSS/JavaScript, vector artwork, installation manifest, Service Worker, local launcher and progression smoke test.

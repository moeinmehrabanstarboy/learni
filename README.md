# ColorTown — Learn English by Coloring

**Version:** 1.2.0 · **Android package:** `com.colortown.app` · **Working branch:** `development`

ColorTown is an offline-first coloring game that teaches English vocabulary through interactive color-by-instruction activities.

## Included features

- 12 themed neighborhoods and 36 unique vector coloring illustrations.
- Three independent, tap-to-color regions in every illustration.
- Ten-color palette, correct-color checking, Persian guidance, English vocabulary and speech.
- Automatic local progress, 108 available stars, neighborhood rewards and achievements.
- Responsive PWA plus a native Android WebView wrapper with adaptive launcher icons and Android Text-to-Speech.
- Offline-first assets and Service Worker support for the PWA.
- GitHub Actions workflow that validates the game, compiles a debug APK and publishes it as a downloadable workflow artifact.

## Football artwork

The football neighborhood uses original, detailed adult-player vector line art with an athletic silhouette, facial and hair detail, kit seams and folds, numbered shirt, socks, boots and football. It intentionally remains line art so children can color the closed shirt, shorts and boots regions independently. It is an original generic athlete, not a likeness of a real person or a copy of club branding.

## Restore the complete source

The complete Android Studio and PWA source archive is stored at `releases/ColorTown-Source-1.2.0.tar.xz.b64`. It is base64-encoded for repository transport. Restore both source folders with:

**Linux/macOS**
```bash
bash scripts/restore-source.sh
```

**Windows PowerShell**
```powershell
.\scripts\restore-source.ps1
```

The scripts verify the archive SHA-256 and extract `android/` and `pwa/` into the repository root.

## Run the PWA locally

```bash
cd pwa
python3 -m http.server 8080
```

Open `http://localhost:8080`. Windows users can also run `pwa/start-local.bat`.

## Build Android APK locally

Open `android/` in Android Studio with JDK 17+, Android SDK Platform 35 and Build Tools 35.0.0. The debug output is:

`android/app/build/outputs/apk/debug/app-debug.apk`

## Automated APK build

Every push to `development` runs `.github/workflows/android-apk.yml`. It reconstructs the source archive, validates JavaScript and the full game progression, compiles the Android debug APK, and uploads `ColorTown-Android-debug` as a GitHub Actions artifact.

## Tests

```bash
node --check pwa/app.js
node pwa/tests/smoke-test.cjs
```

The progression smoke test validates all 12 neighborhoods, 36 distinct drawings, 3 paintable regions per drawing, correct-color checking, 108 stars and local progress persistence.

## Privacy

Game progress is stored locally on the device/browser. This version does not require an account or a remote game server.

## Repository safety

All development is on `development`. The `main` branch is intentionally left untouched; no merge is performed by this project setup.

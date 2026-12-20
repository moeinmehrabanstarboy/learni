#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENCODED="$ROOT/releases/ColorTown-Source-1.2.0.tar.xz.b64"
ARCHIVE="${TMPDIR:-/tmp}/ColorTown-Source-1.2.0.tar.xz"

if [[ ! -s "$ENCODED" ]]; then
  echo "Source archive not found: $ENCODED" >&2
  exit 1
fi

base64 --decode "$ENCODED" > "$ARCHIVE"
echo "b09cda803a435d14396aa47c2d558ab67598fb6318833d960bf5b15a3362466d  $ARCHIVE" | sha256sum --check --status || {
  echo "Source archive SHA-256 verification failed." >&2
  rm -f "$ARCHIVE"
  exit 1
}

tar -xJf "$ARCHIVE" -C "$ROOT"
rm -f "$ARCHIVE"
printf 'ColorTown sources restored under %s/{android,pwa}\n' "$ROOT"

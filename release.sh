#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
CARGO_TOML="$REPO_ROOT/Cargo.toml"
APP_NAME="krust"

# Upload defaults match the other project release scripts.
GITHUB_REPO="${GITHUB_REPO:-jaycee1285/krust}"
UPLOAD="${UPLOAD:-1}"
SKIP_UPLOAD="${SKIP_UPLOAD:-0}"
STRIP_NIX_PATHS="${STRIP_NIX_PATHS:-1}"

VERSION="$(grep -oP '^version\s*=\s*"\K[^"]+' "$CARGO_TOML" | head -1)"
TAG="v${VERSION}"
ARCH="$(uname -m)"
PLATFORM="$(uname -s | tr '[:upper:]' '[:lower:]')"
TARBALL="${APP_NAME}-${TAG}-${PLATFORM}-${ARCH}.tar.gz"
STAGING_DIR_NAME="${APP_NAME}-${TAG}-${PLATFORM}-${ARCH}"
ASSET_URL="https://github.com/${GITHUB_REPO}/releases/download/${TAG}/${TARBALL}"

echo "==> Building ${APP_NAME} ${TAG} (${PLATFORM}/${ARCH})"
cd "$REPO_ROOT"
nix build .#default

NIX_RESULT="$REPO_ROOT/result"
if [[ ! -d "$NIX_RESULT/bin" ]]; then
  echo "ERROR: nix build output not found at ${NIX_RESULT}/bin"
  exit 1
fi

if [[ -f "$NIX_RESULT/bin/.${APP_NAME}-wrapped_" ]]; then
  REAL_BIN="$NIX_RESULT/bin/.${APP_NAME}-wrapped_"
elif [[ -f "$NIX_RESULT/bin/.${APP_NAME}-wrapped" ]]; then
  REAL_BIN="$NIX_RESULT/bin/.${APP_NAME}-wrapped"
else
  REAL_BIN="$NIX_RESULT/bin/${APP_NAME}"
fi

if [[ ! -f "$REAL_BIN" ]]; then
  echo "ERROR: Binary not found in nix build output"
  exit 1
fi

STAGING="$(mktemp -d)"
trap 'chmod -R u+w "$STAGING" && rm -rf "$STAGING"' EXIT

mkdir -p "$STAGING/$STAGING_DIR_NAME/bin"
install -m755 "$REAL_BIN" "$STAGING/$STAGING_DIR_NAME/bin/$APP_NAME"

# Include a few useful files if present.
for path in \
  "config.example.toml" \
  "KNOWN_ISSUES.md" \
  "StackBuild.md" \
  "flake.nix"
do
  if [[ -f "$REPO_ROOT/$path" ]]; then
    install -m644 "$REPO_ROOT/$path" "$STAGING/$STAGING_DIR_NAME/"
  fi
done

if [[ "$PLATFORM" == "linux" && "$STRIP_NIX_PATHS" == "1" ]]; then
  echo "==> Stripping Nix store paths for cross-machine portability"
  # Remove build-machine-specific RPATH and set a standard glibc loader path.
  # The target system's Nix derivation (`autoPatchelfHook`) should patch these.
  run_patchelf() {
    if command -v patchelf >/dev/null 2>&1; then
      patchelf "$@"
    elif command -v nix >/dev/null 2>&1; then
      nix shell nixpkgs#patchelf -c patchelf "$@"
    else
      echo "ERROR: patchelf not found and nix is unavailable; cannot strip Nix paths"
      exit 1
    fi
  }

  run_patchelf --remove-rpath "$STAGING/$STAGING_DIR_NAME/bin/$APP_NAME"
  if [[ "$ARCH" == "x86_64" ]]; then
    run_patchelf --set-interpreter /lib64/ld-linux-x86-64.so.2 \
      "$STAGING/$STAGING_DIR_NAME/bin/$APP_NAME"
  elif [[ "$ARCH" == "aarch64" ]]; then
    run_patchelf --set-interpreter /lib/ld-linux-aarch64.so.1 \
      "$STAGING/$STAGING_DIR_NAME/bin/$APP_NAME"
  fi
fi

echo "==> Creating ${TARBALL}"
tar -czf "$REPO_ROOT/$TARBALL" -C "$STAGING" "$STAGING_DIR_NAME"

echo "==> Created $REPO_ROOT/$TARBALL"

if [[ "$UPLOAD" == "1" && "$SKIP_UPLOAD" != "1" ]]; then
  echo "==> Uploading to GitHub release ${TAG} (${GITHUB_REPO})"
  if gh release view "$TAG" --repo "$GITHUB_REPO" >/dev/null 2>&1; then
    gh release upload "$TAG" "$REPO_ROOT/$TARBALL" --repo "$GITHUB_REPO" --clobber
  else
    gh release create "$TAG" "$REPO_ROOT/$TARBALL" \
      --repo "$GITHUB_REPO" \
      --title "${APP_NAME} ${TAG}" \
      --notes "${APP_NAME} ${TAG}" \
      --latest
  fi
elif [[ "$SKIP_UPLOAD" == "1" ]]; then
  echo "==> SKIP_UPLOAD=1, leaving tarball at ${REPO_ROOT}/${TARBALL}"
fi

echo "==> Release asset: ${ASSET_URL}"
echo "==> SHA-256 for Nix flake input:"
if [[ "$UPLOAD" == "1" && "$SKIP_UPLOAD" != "1" ]]; then
  PREFETCH_JSON=$(nix store prefetch-file --json --hash-type sha256 "$ASSET_URL")
  echo "$PREFETCH_JSON" | grep -oP '"hash"\s*:\s*"\K[^"]+'
  PREFETCH_PATH=$(echo "$PREFETCH_JSON" | grep -oP '"storePath"\s*:\s*"\K[^"]+')
  if [[ -n "$PREFETCH_PATH" ]]; then
    nix store delete "$PREFETCH_PATH" 2>/dev/null || true
  fi
else
  nix hash file --type sha256 "$REPO_ROOT/$TARBALL"
fi

echo "==> Done"

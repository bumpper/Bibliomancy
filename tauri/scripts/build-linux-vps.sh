#!/usr/bin/env bash
# Syncs the web app into tauri/src, builds Linux x64 and ARM64 binaries,
# debs and rpms in the VPS Docker container, and copies them next to bibliomancy.html.
set -euo pipefail

TAURI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$(cd "$TAURI_DIR/.." && pwd)"
VERSION="$(tr -d '\r\n[:space:]' < "$APP_DIR/VERSION")"
CONTAINER="dominos-tauri-build"
HOST_WORK="/root/dominos-tauri-build/work/bibliomancy"   # on the VPS, mounted as /work in the container
WORK="/work/bibliomancy"                                  # same folder inside the container
# Warm dependency cache from Scalpel's Tauri build: bibliomancy has the same
# dependencies, so only the bibliomancy crate compiles (~minutes instead of a
# fresh Tauri build). Each architecture builds in a private hardlink clone of
# this cache ($WORK/tp) with fresh lock files, so it does not queue on the
# shared cargo lock, and the clone is deleted once the artifacts are copied out.
HOST_CACHE="/root/dominos-tauri-build/work/scalpel/tauri/src-tauri/target"

# --gather-only: skip sync/upload/launch (a detached build is already running or
# finished on the VPS) and just wait for the exit files and download the artifacts.
GATHER_ONLY=0
if [[ "${1:-}" == "--gather-only" ]]; then GATHER_ONLY=1; fi

if [[ "$GATHER_ONLY" -eq 0 ]]; then
"$TAURI_DIR/scripts/sync-web.sh"

tar -czf - -C "$APP_DIR" --exclude='tauri/node_modules' --exclude='tauri/src-tauri/target' --exclude='tauri/src-tauri/gen' tauri \
  | ssh radius "rm -rf $HOST_WORK && mkdir -p $HOST_WORK && tar -xzf - -C $HOST_WORK"

ssh radius "cat > $HOST_WORK/build-x64.sh <<'EOF'
#!/bin/bash
export PATH=/root/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
rm -f $WORK/x64-build.exit
cd $WORK/tauri
npm install --no-audit --no-fund > $WORK/npm.log 2>&1 || { echo 1 > $WORK/x64-build.exit; exit 1; }
SHARED=$WORK/../scalpel/tauri/src-tauri/target
export CARGO_TARGET_DIR=$WORK/tp
mkdir -p \$CARGO_TARGET_DIR
if [ ! -d \$CARGO_TARGET_DIR/release ] && [ -d \$SHARED/release ]; then
  cp \$SHARED/.rustc_info.json \$CARGO_TARGET_DIR/ 2>/dev/null
  cp -al \$SHARED/release \$CARGO_TARGET_DIR/release
  rm -f \$CARGO_TARGET_DIR/release/.cargo-lock \$CARGO_TARGET_DIR/release/.cargo-build-lock \$CARGO_TARGET_DIR/release/.cargo-artifact-lock
  touch \$CARGO_TARGET_DIR/release/.cargo-lock \$CARGO_TARGET_DIR/release/.cargo-build-lock \$CARGO_TARGET_DIR/release/.cargo-artifact-lock
fi
CARGO_BUILD_JOBS=1 npx tauri build --bundles deb,rpm > $WORK/x64-build.log 2>&1
rc=\$?
if [ \$rc -eq 0 ]; then
  rm -rf $WORK/x64-keep && mkdir -p $WORK/x64-keep
  cp \$CARGO_TARGET_DIR/release/bibliomancy \$CARGO_TARGET_DIR/release/bundle/deb/Bibliomancy_*_amd64.deb \$CARGO_TARGET_DIR/release/bundle/rpm/Bibliomancy-*.x86_64.rpm $WORK/x64-keep/ || rc=1
fi
rm -rf \$CARGO_TARGET_DIR
echo \$rc > $WORK/x64-build.exit
exit \$rc
EOF
cat > $HOST_WORK/build-arm64.sh <<'EOF'
#!/bin/bash
export PATH=/root/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
rm -f $WORK/arm64-build.exit
cd $WORK/tauri
export CC_aarch64_unknown_linux_gnu=/usr/local/bin/aarch64-sysroot-gcc
export CXX_aarch64_unknown_linux_gnu=/usr/local/bin/aarch64-sysroot-g++
export AR_aarch64_unknown_linux_gnu=/usr/bin/aarch64-linux-gnu-ar
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/usr/local/bin/aarch64-sysroot-gcc
export PKG_CONFIG_ALLOW_CROSS=1
export PKG_CONFIG_SYSROOT_DIR=/opt/arm64-sysroot
export PKG_CONFIG_LIBDIR=/opt/arm64-sysroot/usr/lib/aarch64-linux-gnu/pkgconfig:/opt/arm64-sysroot/usr/share/pkgconfig:/usr/share/pkgconfig
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_RUSTFLAGS='-C link-arg=-Wl,-rpath-link,/opt/arm64-sysroot/usr/lib/aarch64-linux-gnu -C link-arg=-Wl,-rpath-link,/opt/arm64-sysroot/lib/aarch64-linux-gnu'
export CARGO_TARGET_DIR=$WORK/tp
# ARM64 builds compile their dependencies fresh in a private target dir:
# the shared Scalpel cache only holds current-version x64 artifacts, so its
# aarch64 cache is stale and cargo would recompile everything anyway.
mkdir -p \$CARGO_TARGET_DIR/aarch64-unknown-linux-gnu
export CARGO_BUILD_JOBS=1
# The shared container is capped at ~1.7G and neighbors build concurrently;
# the gtk binding crate alone peaks ~1G at opt-level=s + thin LTO and gets
# OOM-killed. Lighter codegen for the fresh cross build keeps it inside the cap.
export CARGO_PROFILE_RELEASE_LTO=false
export CARGO_PROFILE_RELEASE_OPT_LEVEL=1
npx tauri build --target aarch64-unknown-linux-gnu --bundles deb,rpm > $WORK/arm64-build.log 2>&1
rc=\$?
if [ \$rc -eq 0 ]; then
  rm -rf $WORK/arm64-keep && mkdir -p $WORK/arm64-keep
  cp \$CARGO_TARGET_DIR/aarch64-unknown-linux-gnu/release/bibliomancy \$CARGO_TARGET_DIR/aarch64-unknown-linux-gnu/release/bundle/deb/Bibliomancy_*_arm64.deb \$CARGO_TARGET_DIR/aarch64-unknown-linux-gnu/release/bundle/rpm/Bibliomancy-*.aarch64.rpm $WORK/arm64-keep/ || rc=1
fi
# Keep the target dir after a failure so a retry resumes from compiled crates.
if [ \$rc -eq 0 ]; then rm -rf \$CARGO_TARGET_DIR; fi
echo \$rc > $WORK/arm64-build.exit
exit \$rc
EOF
chmod +x $HOST_WORK/build-x64.sh $HOST_WORK/build-arm64.sh"
fi

wait_for_build() {
  local arch="$1"
  while ! ssh radius "test -f $HOST_WORK/$arch-build.exit"; do sleep 10; done
  local rc
  rc="$(ssh radius "cat $HOST_WORK/$arch-build.exit" | tr -d '\r\n')"
  if [[ "$rc" != "0" ]]; then
    echo "Linux $arch build failed (exit $rc):" >&2
    ssh radius "tail -40 $HOST_WORK/$arch-build.log $HOST_WORK/npm.log 2>/dev/null" >&2
    exit 1
  fi
}

if [[ "$GATHER_ONLY" -eq 0 ]]; then
  echo "Building Linux x64 in container..."
  ssh radius "docker exec -d $CONTAINER bash $WORK/build-x64.sh"
  wait_for_build x64
  echo "Building Linux ARM64 in container..."
  ssh radius "docker exec -d $CONTAINER bash $WORK/build-arm64.sh"
  wait_for_build arm64
else
  echo "Gathering an existing detached build on the VPS..."
  wait_for_build x64
  wait_for_build arm64
fi

TAR="$HOST_WORK/bibliomancy-linux-$VERSION.tar.gz"
ssh radius "tar -czf $TAR -C $HOST_WORK x64-keep arm64-keep"
scp -q "radius:$TAR" "$APP_DIR/.bibliomancy-linux-$VERSION.tar.gz"

STAGE="$(mktemp -d)"
tar -xzf "$APP_DIR/.bibliomancy-linux-$VERSION.tar.gz" -C "$STAGE"
rm -f "$APP_DIR/.bibliomancy-linux-$VERSION.tar.gz"

# Git Bash rewrites `cp src bibliomancy` to `bibliomancy.exe` when bibliomancy.exe
# exists (and cygpath does the same to the destination), overwriting the Windows
# exe with the ELF. On Windows, resolve only the destination folder with cygpath
# and join the plain file name inside PowerShell.
copy_to_app() {
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*)
      local dst_dir dst_name
      dst_dir="$(cygpath -w "$(dirname "$2")")"
      dst_name="$(basename "$2")"
      powershell.exe -NoProfile -Command "Copy-Item -LiteralPath '$(cygpath -w "$1")' -Destination (Join-Path '$dst_dir' '$dst_name') -Force" ;;
    *) cp "$1" "$2" ;;
  esac
}

copy_to_app "$STAGE/x64-keep/bibliomancy" "$APP_DIR/bibliomancy"
copy_to_app "$STAGE"/x64-keep/Bibliomancy_*_amd64.deb "$APP_DIR/bibliomancy.deb"
copy_to_app "$STAGE"/x64-keep/Bibliomancy-*.x86_64.rpm "$APP_DIR/bibliomancy.rpm"
copy_to_app "$STAGE/arm64-keep/bibliomancy" "$APP_DIR/bibliomancy-arm64"
copy_to_app "$STAGE"/arm64-keep/Bibliomancy_*_arm64.deb "$APP_DIR/bibliomancy-arm64.deb"
copy_to_app "$STAGE"/arm64-keep/Bibliomancy-*.aarch64.rpm "$APP_DIR/bibliomancy-arm64.rpm"
rm -rf "$STAGE"

chmod +x "$APP_DIR/bibliomancy" "$APP_DIR/bibliomancy-arm64"
echo "Linux builds $VERSION placed in $APP_DIR: bibliomancy, bibliomancy.deb, bibliomancy.rpm, bibliomancy-arm64, bibliomancy-arm64.deb, bibliomancy-arm64.rpm"

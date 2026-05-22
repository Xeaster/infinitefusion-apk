#!/usr/bin/env bash
# Build a clean Joiplay-ready package of Pokémon Infinite Fusion for Android.
# Strips Windows-only binaries (.exe, .dll) and IDE/cache files, keeps assets
# and Ruby scripts. Produces build/InfiniteFusion-Joiplay/ and a .zip archive.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
OUT_DIR="${REPO_ROOT}/build/InfiniteFusion-Joiplay"
OUT_ZIP="${REPO_ROOT}/build/InfiniteFusion-Joiplay.zip"

cd "${REPO_ROOT}"

if [ ! -f "Game.ini" ]; then
    echo "ERROR: Game.ini not found in ${REPO_ROOT}. Run this from the repo root." >&2
    exit 1
fi
if [ ! -f "Data/Scripts.rxdata" ]; then
    echo "ERROR: Data/Scripts.rxdata is missing — Game.ini references it and Joiplay needs it." >&2
    exit 1
fi

echo "==> Cleaning previous output"
rm -rf "${OUT_DIR}" "${OUT_ZIP}"
mkdir -p "${OUT_DIR}"

INCLUDE_TOP=("Game.ini" "Credits.txt" "readme.txt")
INCLUDE_DIRS=("Data" "Graphics" "Audio" "Fonts")

TAR_EXCLUDES=(
    "--exclude=*.exe"
    "--exclude=*.dll"
    "--exclude=*.lnk"
    "--exclude=.idea"
    "--exclude=.git"
    "--exclude=__pycache__"
    "--exclude=Thumbs.db"
    "--exclude=desktop.ini"
)

echo "==> Copying top-level files"
for f in "${INCLUDE_TOP[@]}"; do
    if [ -f "${f}" ]; then
        cp -p "${f}" "${OUT_DIR}/"
        echo "    + ${f}"
    else
        echo "    ! missing (skipped): ${f}"
    fi
done

echo "==> Copying asset/data directories (excluding Windows binaries and IDE files)"
for d in "${INCLUDE_DIRS[@]}"; do
    if [ -d "${d}" ]; then
        echo "    + ${d}/"
        tar -cf - "${TAR_EXCLUDES[@]}" "${d}" | ( cd "${OUT_DIR}" && tar -xf - )
    else
        echo "    ! missing (skipped): ${d}/"
    fi
done

echo "==> Sanity check: no Windows binaries leaked into output"
LEAKED=$(find "${OUT_DIR}" -type f \( -iname "*.exe" -o -iname "*.dll" -o -iname "*.lnk" \) | head -20 || true)
if [ -n "${LEAKED}" ]; then
    echo "ERROR: Windows-only files ended up in the package:" >&2
    echo "${LEAKED}" >&2
    exit 1
fi

echo "==> Building zip archive"
( cd "${REPO_ROOT}/build" && zip -qr "InfiniteFusion-Joiplay.zip" "InfiniteFusion-Joiplay" )

echo "==> Summary"
FILE_COUNT=$(find "${OUT_DIR}" -type f | wc -l | tr -d ' ')
DIR_SIZE=$(du -sh "${OUT_DIR}" | cut -f1)
ZIP_SIZE=$(du -sh "${OUT_ZIP}" | cut -f1)
echo "    Files in package : ${FILE_COUNT}"
echo "    Folder size      : ${DIR_SIZE}"
echo "    Zip size         : ${ZIP_SIZE}"
echo "    Output folder    : ${OUT_DIR}"
echo "    Output zip       : ${OUT_ZIP}"
echo
echo "Done. Transfer the folder (or the zip) to your Android device, then follow tools/ANDROID-JOIPLAY.md."

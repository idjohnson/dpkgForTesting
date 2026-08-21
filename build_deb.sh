#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGE_NAME="hello-fresh"
VERSION="1.0"
ARCH="all"
STAGING_DIR="${SCRIPT_DIR}/build/${PACKAGE_NAME}_${VERSION}_${ARCH}"
OUTPUT_DEB="${SCRIPT_DIR}/${PACKAGE_NAME}_${VERSION}_${ARCH}.deb"

echo "=== Building Debian package '${PACKAGE_NAME}' (v${VERSION}) ==="

# Clean build directory
rm -rf "${STAGING_DIR}"
mkdir -p "${STAGING_DIR}/DEBIAN"
mkdir -p "${STAGING_DIR}/tmp"

# Copy package control metadata
cp "${SCRIPT_DIR}/DEBIAN/control" "${STAGING_DIR}/DEBIAN/control"

if [ -f "${SCRIPT_DIR}/DEBIAN/postinst" ]; then
    cp "${SCRIPT_DIR}/DEBIAN/postinst" "${STAGING_DIR}/DEBIAN/postinst"
    chmod 0755 "${STAGING_DIR}/DEBIAN/postinst"
fi

if [ -f "${SCRIPT_DIR}/DEBIAN/postrm" ]; then
    cp "${SCRIPT_DIR}/DEBIAN/postrm" "${STAGING_DIR}/DEBIAN/postrm"
    chmod 0755 "${STAGING_DIR}/DEBIAN/postrm"
fi

# Copy package payload (/tmp/hello.txt)
echo "${VERSION}" > "${STAGING_DIR}/tmp/hello.txt"
chmod 0644 "${STAGING_DIR}/tmp/hello.txt"
chmod 0755 "${STAGING_DIR}/DEBIAN"

# Build package
dpkg-deb --root-owner-group --build "${STAGING_DIR}" "${OUTPUT_DEB}"

echo "=================================================="
echo "Successfully created Debian package:"
echo "  ${OUTPUT_DEB}"
echo "=================================================="

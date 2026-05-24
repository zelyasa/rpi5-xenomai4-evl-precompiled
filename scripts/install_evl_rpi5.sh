#!/bin/bash

set -euo pipefail

echo "[INFO] Installing unofficial Xenomai 4 / EVL package for Raspberry Pi 5"

if [ "$(id -u)" -ne 0 ]; then
    echo "[ERROR] Please run this script with sudo:"
    echo "sudo bash scripts/install_evl_rpi5.sh"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
ARTIFACTS_DIR="${PROJECT_DIR}/artifacts"

BOOT_DIR="/boot/firmware"
EVL_DIR="${BOOT_DIR}/bookworm64.way.xenomai-4"

BOOT_ARCHIVE="${ARTIFACTS_DIR}/inst_boot.rpi5.tar.gz"
MODULES_ARCHIVE="${ARTIFACTS_DIR}/modules-6.6.74-v8-16k-evl-xenomai-4.rpi5.tar.gz"

echo "[INFO] Project directory: ${PROJECT_DIR}"
echo "[INFO] Artifacts directory: ${ARTIFACTS_DIR}"

if [ ! -d "${ARTIFACTS_DIR}" ]; then
    echo "[ERROR] artifacts directory not found."
    exit 1
fi

if [ ! -f "${BOOT_ARCHIVE}" ]; then
    echo "[ERROR] Missing file: ${BOOT_ARCHIVE}"
    exit 1
fi

if [ ! -f "${MODULES_ARCHIVE}" ]; then
    echo "[ERROR] Missing file: ${MODULES_ARCHIVE}"
    exit 1
fi

XENOMAI_DEB="$(find "${ARTIFACTS_DIR}" -maxdepth 1 -name "xenomai-4-*_aarch64.deb" | head -n 1 || true)"
HEADERS_DEB="$(find "${ARTIFACTS_DIR}" -maxdepth 1 -name "linux-headers-6.6.74-v8-16k-evl-xenomai-4_*_arm64.deb" | head -n 1 || true)"

if [ -z "${XENOMAI_DEB}" ]; then
    echo "[ERROR] Xenomai user-space .deb package not found in artifacts/"
    exit 1
fi

if [ -z "${HEADERS_DEB}" ]; then
    echo "[ERROR] Linux headers .deb package not found in artifacts/"
    exit 1
fi

echo "[INFO] Checking board model"

if grep -q "Raspberry Pi 5" /proc/device-tree/model 2>/dev/null; then
    echo "[OK] Raspberry Pi 5 detected"
else
    echo "[WARNING] Raspberry Pi 5 was not detected."
    echo "[WARNING] Continuing may make the system unbootable."
fi

echo "[INFO] Backing up boot configuration"

if [ ! -f "${BOOT_DIR}/config.txt" ]; then
    echo "[ERROR] ${BOOT_DIR}/config.txt not found"
    exit 1
fi

cp "${BOOT_DIR}/config.txt" "${BOOT_DIR}/config_backup_before_evl_$(date +%Y%m%d_%H%M%S).txt"

echo "[INFO] Creating EVL boot directory"

mkdir -p "${EVL_DIR}"

echo "[INFO] Extracting EVL boot files"

tar -xzf "${BOOT_ARCHIVE}" -C "${EVL_DIR}"

if [ -d "${EVL_DIR}/inst_boot.rpi5" ]; then
    echo "[INFO] Nested inst_boot.rpi5 folder detected"
    echo "[INFO] Moving its content to ${EVL_DIR}"
    cp -a "${EVL_DIR}/inst_boot.rpi5/." "${EVL_DIR}/"
fi

if [ ! -f "${EVL_DIR}/kernel8-rpi5-bb-custom.img" ]; then
    echo "[ERROR] EVL kernel image was not found:"
    echo "${EVL_DIR}/kernel8-rpi5-bb-custom.img"
    exit 1
fi

echo "[OK] EVL kernel image found"

echo "[INFO] Installing EVL kernel modules"

TMP_MODULES_DIR="$(mktemp -d)"
tar -xzf "${MODULES_ARCHIVE}" -C "${TMP_MODULES_DIR}"

if [ -d "${TMP_MODULES_DIR}/lib/modules" ]; then
    cp -a "${TMP_MODULES_DIR}/lib/modules/." /lib/modules/
else
    cp -a "${TMP_MODULES_DIR}/." /lib/modules/
fi

rm -rf "${TMP_MODULES_DIR}"

echo "[INFO] Installing Xenomai 4 / EVL user-space package"

apt install -y "${XENOMAI_DEB}"

echo "[INFO] Installing EVL Linux headers package"

apt install -y "${HEADERS_DEB}"

echo "[INFO] Updating Raspberry Pi boot configuration"

if grep -q "BEGIN XENOMAI4 EVL RPI5" "${BOOT_DIR}/config.txt"; then
    echo "[INFO] EVL boot block already exists in config.txt"
else
    cat >> "${BOOT_DIR}/config.txt" <<'EOF'

# BEGIN XENOMAI4 EVL RPI5
[pi5]
os_check=0
os_prefix=bookworm64.way.xenomai-4/
kernel=kernel8-rpi5-bb-custom.img
arm_64bit=1
# END XENOMAI4 EVL RPI5
EOF
fi

echo "[INFO] Final verification before reboot"

ls -lh "${EVL_DIR}/kernel8-rpi5-bb-custom.img"
ls /lib/modules | grep evl || true
dpkg -l | grep -E "xenomai|linux-headers" || true
tail -n 12 "${BOOT_DIR}/config.txt"

echo "[OK] Installation finished."
echo "[NEXT] Reboot the Raspberry Pi:"
echo "sudo reboot"
echo ""
echo "[AFTER REBOOT] Run:"
echo "bash scripts/verify_evl.sh"
echo "sudo evl test"
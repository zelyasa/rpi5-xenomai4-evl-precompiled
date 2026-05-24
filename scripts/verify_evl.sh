#!/bin/bash

set -euo pipefail

echo "======================================"
echo " Raspberry Pi 5 Xenomai 4 / EVL Check"
echo "======================================"
echo ""

echo "[1] Board model"
cat /proc/device-tree/model 2>/dev/null || echo "Board model not available"
echo ""

echo "[2] Kernel"
uname -a
echo ""

echo "[3] Check for PREEMPT EVL"

if uname -a | grep -q "PREEMPT EVL"; then
    echo "[OK] Kernel contains PREEMPT EVL"
else
    echo "[ERROR] Kernel does not contain PREEMPT EVL"
fi

echo ""

echo "[4] Check /dev/evl"

if [ -e /dev/evl ]; then
    echo "[OK] /dev/evl exists"
    ls -l /dev/evl
else
    echo "[ERROR] /dev/evl does not exist"
fi

echo ""

echo "[5] Check /proc/evl"

if [ -e /proc/evl ]; then
    echo "[OK] /proc/evl exists"
    ls -l /proc/evl
else
    echo "[ERROR] /proc/evl does not exist"
fi

echo ""

echo "[6] EVL version"

if command -v evl >/dev/null 2>&1; then
    evl --version
else
    echo "[ERROR] evl command not found"
fi

echo ""

echo "[7] Installed packages"

dpkg -l | grep -E "xenomai|linux-headers" || echo "No matching packages found"

echo ""

echo "[8] Kernel modules"

ls /lib/modules | grep evl || echo "No EVL module directory found"

echo ""

echo "======================================"
echo " Manual final test"
echo "======================================"
echo "Run this command manually:"
echo ""
echo "sudo evl test"
echo ""
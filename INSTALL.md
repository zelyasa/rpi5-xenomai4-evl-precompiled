# Installation Guide

This guide explains how to install the unofficial precompiled Xenomai 4 / EVL package on Raspberry Pi 5.

## Required files

Place these files inside the `artifacts/` folder:

```text
inst_boot.rpi5.tar.gz
modules-6.6.74-v8-16k-evl-xenomai-4.rpi5.tar.gz
xenomai-4-r50-rtflex_0.0.1_aarch64.deb
linux-headers-6.6.74-v8-16k-evl-xenomai-4_0.0.1_arm64.deb
```

## Installation steps

On the Raspberry Pi 5, run:

```bash
chmod +x scripts/*.sh
sha256sum -c checksums/SHA256SUMS
sudo bash scripts/install_evl_rpi5.sh
sudo reboot
```

## Verification after reboot

After rebooting into the EVL kernel, run:

```bash
bash scripts/verify_evl.sh
sudo evl test
```

Expected result:

```text
Kernel contains PREEMPT EVL
/dev/evl exists
/proc/evl exists
evl test passes
```

## Recovery

If the Raspberry Pi does not boot:

1. Remove the SD card.
2. Mount it on another Linux system.
3. Open `/boot/firmware/config.txt`.
4. Remove the Xenomai 4 / EVL boot block.
5. Restore the previous `config.txt` backup.
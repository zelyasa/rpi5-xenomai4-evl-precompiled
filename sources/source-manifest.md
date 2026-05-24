# Source Manifest

This file records the technical provenance of the first experimental release of this project.

## Project

Project name: rpi5-xenomai4-evl-precompiled

Repository: https://github.com/zelyasa/rpi5-xenomai4-evl-precompiled

Version: 0.1.0

Maintainer: Zagmouzi Abderrahmane Elyas

## Academic context

This project was prepared in the academic context of a Master-level practical work.

University: Ibn Zohr University - Aït Melloul

Program: Master Intelligence Artificielle et Systèmes Embarqués

Module: Linux embarqué et Systèmes Temps Réel

Work type: Practical work / TP project

## Purpose of the release

This release provides an unofficial precompiled Xenomai 4 / EVL setup for Raspberry Pi 5.

The objective is to help students, researchers, and embedded Linux users install and test Xenomai 4 / EVL on Raspberry Pi 5 without manually rebuilding the complete kernel stack.

## Nature of the contribution

This project does not claim authorship of:

- Xenomai
- EVL
- Dovetail
- Raspberry Pi Linux
- Linux kernel

The contribution of this project is:

- Integration for Raspberry Pi 5
- Preparation of a ready-to-install EVL package
- Organization of boot files, kernel modules, headers, and user-space package
- Installation documentation
- Verification procedure
- Benchmark documentation
- Troubleshooting notes based on a failed Xenomai 3 / Cobalt boot attempt
- Experimental comparison with Vanilla Linux and PREEMPT_RT

## Target board

Board: Raspberry Pi 5 Model B

RAM used during validation: 8 GB

Architecture: ARM64 / aarch64

Boot mode: 64-bit

Base operating system: Raspberry Pi OS 64-bit

Raspberry Pi SoC family: BCM2712

## Kernel information

EVL kernel version used in the working setup:

6.6.74-v8-16k-evl-xenomai-4

Expected kernel flags after boot:

PREEMPT EVL

Expected kernel image name:

kernel8-rpi5-bb-custom.img

Expected EVL boot folder:

/boot/firmware/bookworm64.way.xenomai-4/

## Release artifacts

The first release is based on the following files:

- inst_boot.rpi5.tar.gz
- modules-6.6.74-v8-16k-evl-xenomai-4.rpi5.tar.gz
- xenomai-4-r50-rtflex_0.0.1_aarch64.deb
- linux-headers-6.6.74-v8-16k-evl-xenomai-4_0.0.1_arm64.deb

## Artifact download source

The first release artifacts were downloaded again from the public Raspberry Pi 5 Xenomai 4 / EVL package page maintained by B. Benner.

Download base URL:

https://www.b-benner.de/downloads/

Downloaded files:

- https://www.b-benner.de/downloads/inst_boot.rpi5.tar.gz
- https://www.b-benner.de/downloads/modules-6.6.74-v8-16k-evl-xenomai-4.rpi5.tar.gz
- https://www.b-benner.de/downloads/linux-headers-6.6.74-v8-16k-evl-xenomai-4_0.0.1_arm64.deb
- https://www.b-benner.de/downloads/xenomai-4-r50-rtflex_0.0.1_aarch64.deb

## SHA256 checksums

- inst_boot.rpi5.tar.gz: a7b6c13616aba4fdf4afef532a3e06c2f74945bc17c95f3ef39c6415a6419e1f
- linux-headers-6.6.74-v8-16k-evl-xenomai-4_0.0.1_arm64.deb: 68eb72434ed04a837e4549f9d451e62c1b64066ae4a51da132ba6e4248255bd8
- modules-6.6.74-v8-16k-evl-xenomai-4.rpi5.tar.gz: 96bc7105e74030c4ef3802143a184ed74b4d7521d2ec00437918e4ebe4b1ff4c
- xenomai-4-r50-rtflex_0.0.1_aarch64.deb: 60edc554daea0565bbf1a78f95df668ffae78f7a6c3aa0a5e871ad5957d2f9da

## Boot configuration

The EVL kernel is selected using the following Raspberry Pi 5 boot configuration block:

[pi5]

os_check=0

os_prefix=bookworm64.way.xenomai-4/

kernel=kernel8-rpi5-bb-custom.img

arm_64bit=1

## Installation locations

Boot files are installed in:

/boot/firmware/bookworm64.way.xenomai-4/

Kernel modules are installed in:

/lib/modules/

The Raspberry Pi boot configuration file is:

/boot/firmware/config.txt

## Validation commands

The working setup was validated using:

- uname -a
- ls /dev/evl
- ls /proc/evl
- evl --version
- sudo evl test

Expected validation results:

- The kernel string contains 6.6.74-v8-16k-evl-xenomai-4.
- The kernel string contains PREEMPT EVL.
- /dev/evl exists.
- /proc/evl exists.
- evl test passes.

## Benchmark method

Benchmarking was performed using:

- cyclictest
- stress-ng
- FIFO scheduling policy
- RR scheduling policy
- OTHER scheduling policy
- Tests without stress
- Tests with stress

The benchmark summary is stored in:

benchmarks/summary.csv

## Benchmark limitation

The benchmark results currently use Linux user-space cyclictest.

These results are useful for comparing Vanilla, PREEMPT_RT, and the EVL kernel under the same experimental method.

They are not a pure EVL out-of-band latency benchmark.

A future version should add native EVL latency tests.

## Known issue from previous attempt

Before the working Xenomai 4 / EVL setup, an existing Xenomai 3 / Cobalt image for Raspberry Pi 5 was tested.

That image booted unstably on the tested Raspberry Pi 5 setup. The observed problem included a kernel panic and boot instability.

This motivated the move toward the Xenomai 4 / EVL setup.

## Source and license compliance note

This repository provides packaging, documentation, validation, and benchmark organization around already-published upstream work.

The upstream projects retain their own licenses and copyrights.

Users who redistribute modified kernel binaries should provide the corresponding source information, kernel configuration, patches if any, build commands, and checksums.

Kernel-related artifacts follow the upstream Linux and EVL licensing terms.
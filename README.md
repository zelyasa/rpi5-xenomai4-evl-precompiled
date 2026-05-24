# Unofficial Precompiled Xenomai 4 / EVL Package for Raspberry Pi 5

This repository provides an unofficial ready-to-install Xenomai 4 / EVL package for Raspberry Pi 5.

## Goal

The goal is to help students, researchers, and embedded Linux users test Xenomai 4 / EVL on Raspberry Pi 5 without rebuilding the full kernel stack manually.

## Tested target

- Board: Raspberry Pi 5 Model B
- Architecture: ARM64 / aarch64
- Base system: Raspberry Pi OS 64-bit
- Kernel: 6.6.74-v8-16k-evl-xenomai-4
- Real-time framework: Xenomai 4 / EVL

## Contribution

This project does not claim authorship of Xenomai, EVL, Dovetail, or the Raspberry Pi Linux kernel.

The original code belongs to the upstream projects.

The contribution of this repository is:

- Precompiled Xenomai 4 / EVL package for Raspberry Pi 5
- Boot files, kernel modules, headers, and user-space package
- Installation script
- Verification script
- Documentation
- Benchmark results
- Troubleshooting notes

## Author

- Zagmouzi Abderrahmane Elyas

## Academic context

This project was developed in the academic context of a Master program in Artificial Intelligence and Embedded Systems.

- University: Ibn Zohr University
- Site: Aït Melloul
- Program: Master Intelligence Artificielle et Systèmes Embarqués
- Module: Linux embarqué et Systèmes Temps Réel
- Work type: Practical work / TP project

## Status

Experimental release.

## Warning

Installing a custom kernel can make the Raspberry Pi fail to boot. Keep a backup microSD card and backup config.txt before using this package.

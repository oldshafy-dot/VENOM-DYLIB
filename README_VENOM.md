# VENOM iOS project

This source package is rebranded from MONITE to VENOM. The menu rows were restyled as rounded dark cards with animated accent-color switches, and the left navigation rail was narrowed to better match the supplied reference. The existing Settings > Theme Color selector and its saved selection are retained.

## Build target

The Makefile now uses Theos `tweak.mk` with `TWEAK_NAME = Venom`, which is intended to produce `Venom.dylib` for arm64 / iOS 14+.

## Build requirement and verification

A successful binary build has **not** been performed in this environment because Theos and the iOS SDK toolchain are not installed here. Build on a macOS/Linux Theos setup with the required SDK and dependencies, then inspect the generated binary before use.

The original remote API host and endpoint paths were intentionally preserved.

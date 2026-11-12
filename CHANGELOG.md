# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-08-31

First public release of HiveEventBroadcast for iOS. Built from the same source as the HiveEventBroadcast bundled in Hive SDK for iOS 26.7.0.

### Added

- `HiveEventBroadcastDispatcher.addListener(_:module:version:)` and `removeListener(module:)` for third-party listener registration.
- `HiveEventBroadcastListener.onHiveEvent(_:)`, which receives each event as a JSON string on the main thread.
- Events `Setup`, `SignIn` and `SignOut` published by the Hive SDK for iOS.
- `xcframework` with device (arm64) and simulator (arm64, x86_64) slices, library evolution enabled. Minimum deployment target iOS 13.0.

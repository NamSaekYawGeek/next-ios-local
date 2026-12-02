# Next Local — iOS prototype v0.4

Unofficial, independently implemented local video player for iOS 18+. No online service connection, original APK, proprietary credentials or anime streams. Includes an experimental MIT-licensed Anime4K Metal implementation in the complete source archive.

## Build status

The native model, playback gestures and packaging script have been committed. The rest of the project must be supplied as the exact `Next-iOS-PublicSource.zip` archive at the repository root. Uploading that file to main triggers the macOS build workflow, which verifies the archive SHA-256, extracts it, runs Swift logic tests, builds for arm64 and verifies the unsigned IPA. See the Actions tab for status and build artifacts. The iOS SDK build and real-device tests have not yet been completed.

Archive SHA-256: `24a50fc648a9c881f26e55dbed15db6166b646e773911da01e2b891c76cdb32c`.

The IPA must be signed before installation. Use only media you own or are authorized to play.

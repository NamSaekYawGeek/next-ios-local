# Next Local — v0.10.0 release candidate

Independent experimental iOS 18+ video player. Not an official Xifan client. No original APK, proprietary credentials or bundled anime streams. Authorized remote playback uses an independent server contract; the original backend is not connected.

## First pre-release

Development is frozen at v0.10.0. The complete source is the exact `Next-iOS-v10-Source.zip` archive (SHA-256 `52ab63bb4c17afcb39b05470aaa37e51becfdf2dac49deb591b4e446943b5c2e`). Upload it at the repository root to trigger the macOS build. CI verifies the source, runs seven Swift logic tests, builds and checks an unsigned arm64 IPA with the Files sharing flags enabled. If CI succeeds, the release job publishes v0.10.0 as a pre-release with the unsigned IPA, source archive and SHA256SUMS.txt. No release is yet verified; physical-device testing is still pending. Sign the IPA before installation.

Features: native player, scrolling danmaku, basic SRT/ASS, experimental Anime4K Metal (upstream MIT attribution included in archive), optional authorized-server session, and direct MP4/MOV/M4V background downloads accessible via Files. HLS offline downloads and subsequent features are deferred. Use media you own or are authorized to play/download.

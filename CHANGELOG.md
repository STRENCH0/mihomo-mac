# Changelog

## Unreleased

## 0.3.0 - 2026-12-09

### Added

- Select proxy group members by Wi-Fi network in each YAML profile, with an optional default for unlisted networks.

## 0.2.1 - 2026-12-09

### Added

- Refresh proxy latency from mihomo every 30 seconds, including while a proxy submenu is open.

## 0.2.0 - 2026-11-20

### Added

- In Settings → Wi-Fi Rules, choose a default System Proxy action for Wi-Fi networks and add exceptions by network name. Rules apply when mihomo starts or the Wi-Fi network changes.

## 0.1.2 - 2026-11-09

### Changed

- Build releases with Xcode 27 and the macOS 27 SDK so standard controls use Liquid Glass on macOS 26 and later.
- Use versioned changelog entries as GitHub Release notes.

## 0.1.1 - 2026-11-09

### Added

- Tag-triggered GitHub releases with universal builds, Developer ID signing, notarization, and checksums.
- Native macOS menu-bar controls and a SwiftUI dashboard for mihomo.
- Traffic, memory, connection, log, and latency views.
- Proxy selection and individual or group latency tests.
- Local YAML profile management with a syntax-aware editor.
- Separate controls for the kernel process and macOS System Proxy.
- Launch at login with automatic kernel startup and System Proxy left off.
- Proxy environment-variable exports from the menu bar.
- Public contribution, privacy, security, and release documentation under MIT.

### Fixed

- Keep the interface responsive when system DNS is unavailable, and cancel stopped network probes.
- Include proxy-provider nodes when resolving group members.
- Keep group members visible when their details are temporarily unavailable.
- Use provider healthcheck routes when testing provider-node latency.

### Changed

- Use `com.fino-app.MihomoMac` as the application bundle identifier.

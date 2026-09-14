# GyverDiscover

A native iOS client for discovering [GyverLibs](https://github.com/GyverLibs)-powered ESP32/ESP8266 devices on your local network — no cloud, no companion account, no manual IP hunting.

Point the app at your Wi-Fi network, tap **Scan**, and every ESP8266/ESP32 device running the `GyverDiscover` broadcast protocol answers back with its name and icon. Tap a device to open its built-in local web configurator in an in-app browser.

Ships as **Gyver Settings** on the App Store, and includes a merged upstream contribution to [`GyverLibs/Settings`](https://github.com/GyverLibs/Settings) (114★) — the app is listed in that project's README as the recommended iOS client.

## Demo

`Demo.mp4` in this repo shows the full flow: scan → device list → tap → local web UI.

## How it works

- The app sends a UDP broadcast (`gyver-discover`) on port 1024 to `255.255.255.255`.
- Every ESP8266/ESP32 on the network running the GyverDiscover firmware-side protocol replies with `name@icon`.
- Replies are parsed into `ESPDevice` (name, icon, IP) and rendered as a scrollable list of cards.
- Tapping a card opens `http://<device-ip>/` — the device's own local web configurator — in an `SFSafariViewController`, so no in-app networking code has to know anything about the target firmware beyond its IP.
- The last successful scan is cached to `UserDefaults`, so the list isn't empty on a cold launch.

## Features

- Local-network device discovery over raw UDP broadcast — no mDNS/Bonjour dependency, no cloud round-trip
- Per-device icons resolved from a bundled icon pack, with a sensible fallback
- One-tap access to each device's local web configuration page
- Devices cached between launches
- Requires the [`com.apple.developer.networking.multicast`](https://developer.apple.com/documentation/bundleresources/entitlements/com_apple_developer_networking_multicast) entitlement for broadcast traffic

## Tech stack

- **Swift**, **SwiftUI**, `async`/`await` with typed throws
- Coordinator-style `ObservableObject` view model (`MainCoordinator`) — no third-party architecture framework
- Low-level networking via BSD sockets (`socket`/`bind`/`sendto`/`recvfrom`) — no `Network.framework` or third-party dependency for discovery
- Protocol-oriented design: `ESPSearcher` and `ESPCacher` are protocols with a single concrete implementation each, making both trivially mockable for tests
- No external dependencies — zero SPM/CocoaPods packages

## Requirements

- iOS 15.0+
- Xcode 16+
- A local network with multicast/broadcast traffic allowed (most home Wi-Fi; some corporate/guest networks block it)

## Related

- [`GyverLibs/Settings`](https://github.com/GyverLibs/Settings) — the firmware-side configuration library this app discovers and connects to. Contains a merged PR from this project's author.

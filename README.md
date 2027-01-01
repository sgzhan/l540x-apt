# L540x Debian 12 ARM64 APT Repository

Signed APT repository for **HUAWEI QingYun L540x-A101** (Kirin 9000C / Maleoon 910) running Debian 12 (Bookworm) ARM64.

- **APT Base URL**: `https://sgzhan.github.io/l540x-apt/`
- **GPG Key Fingerprint**: `AC800EF30FF4431A81387E22D3017B8F9B21D566`

## Quick Setup (on L540x Debian 12 ARM64)

```bash
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://sgzhan.github.io/l540x-apt/archive.gpg | sudo tee /etc/apt/keyrings/l540x-apt.gpg >/dev/null

sudo tee /etc/apt/sources.list.d/l540x-apt.sources >/dev/null <<'SRC'
Types: deb
URIs: https://sgzhan.github.io/l540x-apt
Suites: bookworm
Components: main
Architectures: arm64
Signed-By: /etc/apt/keyrings/l540x-apt.gpg
SRC

sudo tee /etc/apt/preferences.d/l540x-apt >/dev/null <<'PREF'
Package: *
Pin: release o=L540x-APT
Pin-Priority: 600
PREF

sudo apt-get update
```

## Included Packages

### GPU & Media Driver Stack (`arm64`)
- `l540x-gpu-runtime` — Maleoon 910 Vulkan/OpenGL runtime
- `l540x-zink` — Mesa Zink Vulkan-to-OpenGL/Wayland driver patches
- `l540x-flatpak-gl` — Flatpak VirGL / GL acceleration bridge
- `l540x-plasma-driver` — Plasma GPU driver integration
- `l540x-plasma-session` — `l540x-plasma` Wayland session wrapper
- `l540x-vdec-driver` — HiSilicon hardware video decoder driver
- `l540x-vdec-media` — Hardware video decode media libraries

### System, Compatibility & Desktop Packages
- `l540x-hardware-base` (`arm64`) — Hi1105 Wi-Fi/BT init, NetworkManager preload fix, CX11880 audio & resume hooks, udev/tmpfiles/polkit/logind rules, Debian kernel pin
- `l540x-debian12-fixes` (`arm64`) — `xdg-dbus-proxy` 0.1.6 & Kirin 9000C `ksystemstats_plugin_cpu.so` fix (managed via `dpkg-divert`)
- `l540x-desktop-polish` (`arm64`) — `keyd`, `linux-3-finger-drag`, `darkman`, `timewall`, day/night theme switcher, SDDM HiDPI setup, idle suspend helper
- `l540x-desktop-assets` (`all`) — `Tela-circle` light/dark icons, `Vimix` cursors, Hack Nerd Font, Source Han Sans/Serif SC, Big Sur day/night SDDM wallpapers
- `l540x-wireguard-gui` (`all`) — Lightweight WireGuard GUI + KDE StatusNotifier tray (`wireguard-go` compatible)

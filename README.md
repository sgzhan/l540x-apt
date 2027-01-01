# L540x Debian 12 ARM64 GPU & Media APT Repository

面向 **华为擎云 L540x-A101（麒麟 9000C / Maleoon 910）** 的 Debian 12 Bookworm ARM64 图形与硬解驱动 APT 仓库（沿用 UOS 原厂 `5.10.97-arm64-desktop-full` 内核）。

- **APT 源地址**：`https://sgzhan.github.io/l540x-apt/`
- **GPG 签名指纹**：`AC800EF30FF4431A81387E22D3017B8F9B21D566`

## 接入方式

```bash
# 1. 下载并安装签名公钥
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://sgzhan.github.io/l540x-apt/archive.gpg | sudo tee /etc/apt/keyrings/l540x-apt.gpg >/dev/null

# 2. 添加 DEB822 软件源
sudo tee /etc/apt/sources.list.d/l540x-apt.sources >/dev/null <<'SRC'
Types: deb
URIs: https://sgzhan.github.io/l540x-apt/
Suites: bookworm
Components: main
Architectures: arm64
Signed-By: /etc/apt/keyrings/l540x-apt.gpg
SRC

# 3. 设置优先级并更新索引
sudo tee /etc/apt/preferences.d/l540x-apt >/dev/null <<'PREF'
Package: l540x-*
Pin: origin sgzhan.github.io
Pin-Priority: 700
PREF

sudo apt-get update
```

## 当前发布包版本

| 软件包 | 版本 | 架构 | 说明 |
| :--- | :--- | :---: | :--- |
| `l540x-zink` | `0.5.0-3` | `arm64` | 宿主机统一图形驱动（原生 GLES、Mesa Zink、Vulkan WSI、Wayland 生命周期与 UNORM 导出修复） |
| `l540x-flatpak-gl` | `0.4.1-6` | `arm64` | Flatpak 沙箱 VirGL/GLES/Zink 驱动扩展（含 B250 整数顶点属性修复） |
| `l540x-plasma-session` | `0.5.0-1` | `arm64` | KDE Plasma Wayland 硬件加速会话 |
| `l540x-plasma-driver` | `0.2.0-4` | `arm64` | KWin 面板显示适配层 |
| `l540x-vdec-media` | `0.5.0-2` | `arm64` | 海思 VDEC CUSE 隔离解码守护与通用 VA-API 驱动 |
| `l540x-vdec-driver` | `0.5.0-2` | `arm64` | VA-API 过渡元包 |
| `l540x-gpu-runtime` | `0.3.0-2` | `arm64` | 华为 B250 用户态 GPU/VDEC 运行库 |

## 维护更新

新增或替换 `pool/main/*.deb` 后，运行：

```bash
./scripts/rebuild-repo.sh
git add -A && git commit -m "Release ..." && git push
```

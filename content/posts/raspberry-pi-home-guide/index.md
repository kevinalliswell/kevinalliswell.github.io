---
title: "树莓派 4B 家庭实战指南：一台几瓦的小电脑，能为家里做的 25 件事"
date: 2026-12-14T00:15:59+08:00
draft: false
tags: ["教程", "树莓派", "智能家居", "自托管", "Tailscale"]
categories: ["技术"]
author: "Kevin"
description: "树莓派 4B 功耗只有几瓦，适合 7×24 小时在家里值班。本文按网络、存储、影音、智能家居、生活助手、亲子学习六类，整理 25 个家庭日用实例，每个都写清用什么软件、占多少资源、关键配置怎么写，最后给出按内存大小的组合方案和避坑清单。"
---

> 树莓派最适合的角色不是“一台便宜电脑”，而是“家里那个永远开着、几乎不耗电、什么杂活都肯干的小管家”。

---

## 先说结论

1. **树莓派 4B 的核心价值是常开**。全年 7×24 小时运行，电费大约二三十元，适合承担“需要一直在线、但不需要多少算力”的家务活：去广告、远程回家、文件同步、打印、智能家居中枢、监控提醒。
2. **一台机器可以同时干很多件事**。用 Docker 把服务分开装，4GB 内存的 4B 同时跑七八个轻量服务毫无压力。电视盒子、复古游戏机这类需要独占系统的用法，换一张卡或一块盘单独装即可。
3. **它不适合重活**：本地跑大模型、大量视频转码、当主力 NAS。认清边界，体验会好很多。

---

## 为什么是树莓派：先算一笔账

| 项目 | 树莓派 4B | 一台旧笔记本当服务器 | 主力电脑一直开着 |
|------|----------|---------------------|-----------------|
| 待机 / 日常功耗 | 约 3~7 W | 约 15~30 W | 约 50~150 W |
| 全年电费（按 0.6 元/度估算） | **约 25 元** | 约 80~160 元 | 约 260~790 元 |
| 噪音 | 无风扇时完全静音 | 有风扇声 | 有风扇声 |
| 体积 | 一副扑克牌大小 | 一台笔记本 | — |
| GPIO 接传感器 | ✅ | ❌ | ❌ |

电费按 5 W × 8760 小时 ≈ 44 度电估算。换句话说，**它几乎是“免费”常开的**，这正是很多家庭服务需要的特性。

---

## 准备工作：一次配好，少踩坑

### 硬件清单

| 配件 | 建议 | 为什么 |
|------|------|-------|
| 主板 | 4B，**内存 4GB 或 8GB** 更从容 | 2GB 也能用，但同时跑的服务要精简 |
| 电源 | 官方 5V 3A USB-C 电源 | 供电不足会导致随机重启、硬盘掉线，是最常见的“玄学故障” |
| 存储 | **USB 3.0 接的 SSD**（固态硬盘 + 硬盘盒） | SD 卡长期写日志容易损坏；SSD 速度和寿命都好得多 |
| 外壳 | 带散热片或小风扇的外壳 | 4B 满载发热明显，过热会降频 |
| 网络 | 尽量插网线 | 当服务器用，有线比 Wi-Fi 稳定得多 |

> **提示**：4B 早期固件不支持从 USB 启动，2020 年之后的固件已支持。用新版 Raspberry Pi Imager 写好系统后插 SSD 即可；如果启动不了，先用 SD 卡启动一次，把系统更新到最新再试。少数 USB 硬盘盒与 4B 兼容性不好，买之前搜一下型号。

### 刷系统

1. 在电脑上安装 **Raspberry Pi Imager**（官方工具）。
2. 设备选 Raspberry Pi 4，系统选 **Raspberry Pi OS Lite (64-bit)**（不带桌面，更省资源）。
3. 在“自定义设置”里提前填好：主机名（比如 `homepi`）、用户名和密码、Wi-Fi（如果不插网线）、**开启 SSH**。
4. 写入 SSD 或 SD 卡，插上开机，等一两分钟。

```bash
# 在电脑上登录（同一局域网内）
ssh <用户名>@homepi.local

# 第一件事：更新系统
sudo apt update && sudo apt full-upgrade -y
```

建议改用密钥登录、关掉密码登录，方法见 [SSH 密钥登录完全指南](/posts/ssh-key-login-config-guide/)。

### 两个基础设置

**固定 IP**：在路由器后台的“DHCP 静态分配”里，把树莓派的 MAC 地址绑定一个固定 IP（比如 `192.168.1.10`）。后面很多服务都要用到这个地址。

**装 Docker**：后面大部分服务都用 Docker 部署，互不干扰，升级和迁移都方便。

```bash
curl -fsSL https://get.docker.com | sh       # Docker 官方安装脚本
sudo usermod -aG docker $USER                # 让当前用户免 sudo 使用 docker
# 重新登录后生效
mkdir -p ~/stacks                            # 约定：每个服务一个子目录，放 compose.yaml
```

---

## 一、网络与安全

### 实例 1：全屋去广告（AdGuard Home / Pi-hole）

**做什么**：把树莓派变成家里的 DNS 服务器，所有设备（手机、电视、平板）访问广告和跟踪域名时直接被拦截，**不用在每台设备上装插件**。智能电视开机广告、App 里的横幅广告能少很多。

**资源**：内存约 50~100 MB，几乎无感。

```bash
# AdGuard Home 官方一键安装
curl -s -S -L https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/master/scripts/install.sh | sh -s -- -v
# 装完浏览器打开 http://192.168.1.10:3000 完成初始化
```

**关键一步**：在路由器的 DHCP 设置里，把“首选 DNS”改成树莓派的 IP。这样全家设备自动生效。

> **注意**：DNS 是全家上网的必经之路，树莓派一旦宕机全家都上不了网。建议在路由器里把“备用 DNS”设成运营商 DNS 或公共 DNS 兜底。

### 实例 2：儿童上网管控

**做什么**：同样用 AdGuard Home。它支持**按设备**设置规则：给孩子的平板单独开启“家长控制”和“安全搜索”，屏蔽指定类别的网站；还可以设置“屏蔽服务”（例如在作业时间屏蔽某个游戏或视频平台）。

**怎么配**：设置 → 客户端设置 → 添加客户端（按 IP 或 MAC 识别孩子的设备）→ 单独开启家长控制、选择要屏蔽的服务。

### 实例 3：在外面安全地“回家”（Tailscale / ZeroTier）

**做什么**：出门在外时，手机或笔记本能像在家一样访问家里的树莓派、NAS、摄像头，**不需要公网 IP，也不用在路由器上开端口**。

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up --advertise-routes=192.168.1.0/24   # 把整个家庭网段共享给你的其他设备
```

```bash
# 作为子网路由器还需要开启 IP 转发
echo 'net.ipv4.ip_forward = 1' | sudo tee -a /etc/sysctl.d/99-tailscale.conf
sudo sysctl -p /etc/sysctl.d/99-tailscale.conf
```

然后在 Tailscale 管理后台批准这条子网路由。手机装 Tailscale App 登录同一账号，在外面就能直接打开 `http://192.168.1.10:3000` 这样的家庭内网地址。

更多远程方案的对比见 [Tailscale + SSH + RustDesk](/posts/tailscale-ssh-rustdesk-guide/) 和 [UU 远程进阶指南](/posts/uu-remote-advanced-guide/)。

### 实例 4：宽带测速记录（Speedtest Tracker）

**做什么**：每隔几小时自动测一次网速，画出长期曲线。宽带“晚上特别慢”“上行不达标”时，拿着曲线找运营商比口头描述有说服力得多。

**资源**：内存约 100~200 MB。用 Docker 部署开源的 Speedtest Tracker，按项目文档配置测速间隔即可。

> 测速会占满带宽，频率别太高，每天几次足够。

### 实例 5：家里设备在线监控（Uptime Kuma）

**做什么**：持续检查家里的路由器、NAS、摄像头、各台电脑是否在线，网站或服务挂了就推送到手机（支持 Telegram、钉钉、企业微信、邮件等几十种通知方式）。

```yaml
# ~/stacks/uptime-kuma/compose.yaml
services:
  uptime-kuma:
    image: louislam/uptime-kuma        # 生产使用建议固定版本号
    volumes:
      - ./data:/app/data
    ports:
      - "3001:3001"
    restart: unless-stopped
```

```bash
cd ~/stacks/uptime-kuma && docker compose up -d
# 打开 http://192.168.1.10:3001 添加监控项
```

**实用监控项**：路由器（Ping）、NAS 管理页（HTTP）、家里的摄像头（Ping）、自己的博客或网站（HTTP 关键字）、宽带出口（Ping 一个公共 DNS）。

---

## 二、存储与数据

### 实例 6：家庭共享文件夹（Samba）

**做什么**：接一块 USB 硬盘，全家的 Windows、Mac、手机都能像访问本地文件夹一样访问它，放共享资料、孩子的作业、扫描件。

```bash
sudo apt install -y samba
sudo mkdir -p /srv/share && sudo chown $USER:$USER /srv/share
sudo smbpasswd -a $USER                   # 设置 Samba 访问密码
```

在 `/etc/samba/smb.conf` 末尾加：

```ini
[family]
   path = /srv/share
   read only = no
   valid users = <用户名>
```

```bash
sudo systemctl restart smbd
# Windows：资源管理器地址栏输入 \\192.168.1.10\family
# Mac：Finder → 前往 → 连接服务器 → smb://192.168.1.10/family
```

> USB 硬盘建议用**带外接电源的硬盘**或**带供电的 USB Hub**。2.5 寸移动硬盘直接插在 4B 上，满载时容易因供电不足掉盘。

### 实例 7：Mac 的 Time Machine 自动备份

**做什么**：让家里的 Mac 通过 Wi-Fi 自动备份到树莓派上的硬盘，不用再记得插移动硬盘。

在 `smb.conf` 里再加一个共享：

```ini
[timemachine]
   path = /srv/timemachine
   valid users = <用户名>
   read only = no
   vfs objects = catia fruit streams_xattr
   fruit:time machine = yes
   fruit:time machine max size = 1T       # 限制备份最多占用的空间
```

重启 Samba 后，在 Mac 的“系统设置 → 通用 → 时间机器”里就能看到并选择这个网络磁盘。

### 实例 8：手机照片自动备份（Syncthing）

**做什么**：手机拍的照片和视频自动同步到树莓派的硬盘，**不经过任何云服务**。也可以用来在多台电脑之间同步文档、笔记。

```yaml
# ~/stacks/syncthing/compose.yaml
services:
  syncthing:
    image: syncthing/syncthing
    volumes:
      - ./config:/var/syncthing
      - /srv/share/photos:/data/photos     # 同步到硬盘上的照片目录
    network_mode: host                     # 局域网自动发现需要
    restart: unless-stopped
```

打开 `http://192.168.1.10:8384`，在手机上装 Syncthing 客户端，扫码配对，选择相册目录即可。

**实用技巧**：手机端把文件夹类型设为“仅发送”，这样在树莓派上整理照片不会反向删除手机里的文件。

Obsidian 笔记同步也可以用同样的思路，或者参考 [Obsidian + Git 实现笔记自动同步](/posts/obsidian-git-sync/)。

### 实例 9：家庭相册（Immich）

**做什么**：一个界面类似手机相册的自托管照片库，支持按时间线浏览、按人脸和地点分类、多人共享相册。

**资源**：**至少 4GB 内存，建议 8GB 版本**。人脸识别、智能搜索这些机器学习功能在 4B 上很慢，可以在设置里关掉，或者只在夜间让它慢慢处理。

> 如果只是“照片备份”，实例 8 的 Syncthing 已经够用；想要“像相册一样浏览和分享”时再上 Immich。

### 实例 10：家庭密码管理器（Vaultwarden）

**做什么**：Bitwarden 的轻量开源服务端实现，全家共享一个密码库，各自的手机和浏览器都能自动填充密码。

**资源**：内存只要几十 MB。

> **安全提醒**：密码库是最敏感的数据。**只在局域网或 Tailscale 里访问，绝对不要直接暴露到公网**；开启双重验证；定期把数据目录加密备份到另一块硬盘。

---

## 三、影音娱乐

### 实例 11：家庭影音库（Jellyfin）

**做什么**：把硬盘里的电影、电视剧、孩子的动画片整理成带海报、简介的媒体库，电视、手机、平板都能用 Jellyfin 客户端播放。

**关键限制**：4B 的视频转码能力很弱。**要让客户端“直接播放”原文件**，避免转码。实践上：

- 视频尽量用 H.264 编码、1080p 分辨率，大多数电视和手机都能直接播放。
- 在客户端里把“最高码率”设为“自动”或较高的值，关闭强制转码。
- 4K HDR 文件在 4B 上基本不要指望流畅播放。

### 实例 12：客厅电视盒子（LibreELEC / Kodi）

**做什么**：树莓派通过 HDMI 接电视，装 LibreELEC（专为 Kodi 精简的系统），变成一个播放本地和网络共享视频的电视盒子，支持遥控器（HDMI-CEC，很多电视遥控器可以直接控制）。

**注意**：LibreELEC 是独立的操作系统，**和上面的服务器用途冲突**。建议另准备一张 SD 卡，需要时换卡启动；或者干脆用另一台树莓派。

### 实例 13：复古游戏机（Batocera / RetroPie）

**做什么**：接上手柄和电视，变成能玩老式家用机和街机游戏的复古游戏机，和孩子一起玩很有意思。

**注意**：同样是独立系统，建议单独一张卡。**游戏文件请使用自己合法拥有的卡带或光盘制作的备份**。

### 实例 14：让老音箱支持 AirPlay（shairport-sync）

**做什么**：家里有一对好音箱但不支持无线？把树莓派用 3.5mm 线或 USB 声卡接到音箱上，装 shairport-sync，iPhone 和 Mac 就能直接通过 AirPlay 把音乐推到这对音箱上。

```bash
sudo apt install -y shairport-sync
sudo systemctl enable --now shairport-sync
# 手机控制中心 → 音乐 → AirPlay，就能看到名为树莓派主机名的音箱
```

> 系统源里的版本通常只支持 AirPlay 1；想要 AirPlay 2 的多房间同步，需要按项目文档编译带 AirPlay 2 支持的版本。

---

## 四、智能家居

### 实例 15：智能家居中枢（Home Assistant）

**做什么**：把不同品牌的智能设备（米家、涂鸦、飞利浦、各种 Zigbee 传感器）统一接到一个平台，用一个 App 控制，并编写跨品牌的自动化规则。

**两种装法**：

| 方式 | 优点 | 缺点 |
|------|------|------|
| **Home Assistant OS**（整机系统） | 功能最全，支持加载项商店，官方推荐 | 独占整台树莓派 |
| **Docker 容器** | 可以和其他服务共存 | 没有加载项商店，部分功能要自己部署 |

如果树莓派只打算做智能家居，选 HA OS；如果要和本文其他服务一起跑，用 Docker：

```yaml
# ~/stacks/homeassistant/compose.yaml
services:
  homeassistant:
    image: ghcr.io/home-assistant/home-assistant:stable
    volumes:
      - ./config:/config
      - /etc/localtime:/etc/localtime:ro
    network_mode: host              # 局域网设备发现需要
    restart: unless-stopped
```

打开 `http://192.168.1.10:8123` 完成初始化。

### 实例 16：让米家等设备进入“苹果家庭”（Homebridge）

**做什么**：很多国产智能设备不支持 Apple HomeKit。Homebridge 通过插件把它们“翻译”成 HomeKit 设备，就能用 Siri 和 iPhone 的“家庭”App 控制，也能用苹果的自动化。

**提示**：如果已经装了 Home Assistant，它自带的 HomeKit Bridge 集成也能做同样的事，两者选一个即可。

### 实例 17：便宜好用的 Zigbee 传感器（Zigbee2MQTT）

**做什么**：插一个 USB Zigbee 协调器（几十元），就能接入大量便宜的 Zigbee 设备：门窗传感器、人体传感器、温湿度计、无线开关、水浸传感器，**不依赖任何厂商的网关和云**。

**组合**：Zigbee2MQTT + Mosquitto（MQTT 服务）+ Home Assistant。

> USB 协调器建议用一根 USB 延长线接出来，远离树莓派的 USB 3.0 接口，否则 USB 3.0 的电磁干扰会明显影响 Zigbee 信号。

### 实例 18：十个实用的家庭自动化

有了实例 15~17，可以写出很多真正有用的规则：

| 自动化 | 需要的设备 | 规则 |
|--------|----------|------|
| 洗衣机洗完提醒 | 带电量计量的智能插座 | 功率持续 3 分钟低于 5W → 手机通知“衣服洗好了” |
| 夜间起夜灯 | 人体传感器 + 灯带 | 23:00~6:00 有人经过 → 灯带以 10% 亮度亮 2 分钟 |
| 离家全关 | 门锁或手机定位 | 全家人都离开 → 关灯、关空调、关不必要的插座 |
| 回家开灯 | 门窗传感器 | 天黑后开门 → 玄关灯自动亮 |
| 漏水报警 | 水浸传感器 | 厨房、卫生间检测到水 → 手机紧急通知 |
| 开窗关空调 | 窗户传感器 | 空调开着时开窗超过 5 分钟 → 自动关空调并提醒 |
| 冰箱门没关 | 门窗传感器 | 冰箱门打开超过 2 分钟 → 提醒 |
| 湿度控制 | 温湿度计 + 智能插座 | 卫生间湿度超过 75% → 打开排风扇 |
| 孩子房间温度 | 温湿度计 | 夜间温度低于 18℃ → 推送提醒 |
| 待机耗电统计 | 计量插座 | 每月统计电视、路由器、电脑的待机耗电 |

---

## 五、生活助手

### 实例 19：让老打印机支持手机打印（CUPS + AirPrint）

**做什么**：家里的 USB 打印机只能插着一台电脑用？接到树莓派上，全家的 iPhone、iPad、Mac、Windows 都能无线打印。这是**投入最小、家人最有感**的用法之一。

```bash
sudo apt install -y cups avahi-daemon
sudo usermod -aG lpadmin $USER     # 允许当前用户管理打印机
sudo cupsctl --remote-admin --share-printers
# 浏览器打开 https://192.168.1.10:631 → Administration → Add Printer
# 添加时勾选 "Share This Printer"
```

添加完成后，iPhone 打印时就能直接看到这台打印机（CUPS 配合 avahi 会自动以 AirPrint 方式广播）。

> 少数老打印机在 Linux 下没有现成驱动，添加前先在 OpenPrinting 网站查一下型号支持情况。

### 实例 20：家庭信息看板（MagicMirror² / 墨水屏）

**做什么**：在玄关或冰箱旁放一块屏幕，显示时间、天气、全家日历、待办事项、垃圾分类提醒、空气质量。

| 方案 | 特点 |
|------|------|
| MagicMirror² + 旧显示器 | 模块丰富，配置灵活；可以做成“魔镜”（屏幕前放单向镜） |
| 电子墨水屏 + Python 脚本 | 几乎不耗电，不发光，适合放在卧室和书桌 |

### 实例 21：家庭空气与温湿度监测

**做什么**：接一个 BME280（温度、湿度、气压）和一个 PMS5003（PM2.5），每分钟记录一次，用 Grafana 画出全年曲线。冬天开暖气湿度多低、做饭时 PM2.5 多高、开窗通风多久能降下来，一目了然。

**接线**：BME280 走 I²C（4 根线），PMS5003 走串口。读取用 Python 库，数据写入 InfluxDB 或直接发给 Home Assistant。

### 实例 22：自动浇花

**做什么**：土壤湿度传感器 + 继电器 + 小水泵 + 水箱。土壤太干就自动浇几秒水，出差一周也不怕花草干死。

> 涉及水和电，水泵用低压直流（5V/12V）型号，继电器和线路做好防水，**不要直接控制 220V 设备**。

### 实例 23：远程唤醒家里的电脑（Wake-on-LAN）

**做什么**：家里的台式机平时关机或休眠省电，需要时让一直开着的树莓派发一个“唤醒包”把它叫醒，然后再远程连接。

```bash
sudo apt install -y wakeonlan
wakeonlan AA:BB:CC:DD:EE:FF        # 目标电脑的网卡 MAC 地址
```

前提：目标电脑的 BIOS 和网卡设置里要开启“网络唤醒”。配合实例 3 的 Tailscale，在外面也能先唤醒、再远程。

### 实例 24：门口和阳台的摄像头（motionEye）

**做什么**：接一个 USB 摄像头或树莓派官方摄像头模块，做移动侦测录像，有人在门口停留就拍照推送到手机；也能统一管理家里已有的网络摄像头。

> **隐私提醒**：摄像头不要对着邻居家门口和公共区域；录像只存在本地；不要把摄像头页面暴露到公网。

---

## 六、亲子与学习

### 实例 25：和孩子一起做硬件小实验

树莓派最初就是为教育设计的。用一块面包板、几个 LED、按钮和蜂鸣器，就能做很多有趣的小项目：

```python
# 用 gpiozero 库控制 LED：按下按钮灯就亮（Raspberry Pi OS 自带这个库）
from gpiozero import LED, Button
from signal import pause

led = LED(17)          # LED 接在 GPIO17（串一个 330Ω 电阻）
button = Button(2)     # 按钮接在 GPIO2 和 GND 之间

button.when_pressed = led.on
button.when_released = led.off
pause()                # 让程序一直运行
```

**可以一步步升级的项目**：

| 难度 | 项目 | 学到什么 |
|------|------|---------|
| ⭐ | 按钮点灯、红绿灯 | 输入、输出、顺序控制 |
| ⭐⭐ | 反应速度小游戏（灯亮后谁先按按钮） | 计时、随机数、比较 |
| ⭐⭐ | 作业番茄钟（25 分钟后蜂鸣器响） | 循环、时间 |
| ⭐⭐⭐ | 家庭气象站（接实例 21 的传感器，网页显示） | 传感器、数据、网页 |
| ⭐⭐⭐ | 植物日记（每天定时拍一张照片，合成延时视频） | 摄像头、定时任务、多媒体 |

低年级的孩子可以用带桌面的 Raspberry Pi OS 里的 Scratch 图形化编程控制 GPIO，高年级再过渡到 Python。做硬件项目的好处是**结果看得见、摸得着**，比纯屏幕编程更容易让孩子保持兴趣。更多关于陪伴孩子成长的思考，可以看 [养孩子，到底在养什么](/posts/raising-children/)。

---

## 组合方案：一台树莓派怎么搭配

### 按内存选组合

| 内存 | 推荐组合 | 预计内存占用 |
|------|---------|-------------|
| **2GB** | AdGuard Home + Tailscale + Uptime Kuma + CUPS 打印 + Wake-on-LAN | 约 0.5 GB |
| **4GB** | 上面全部 + Home Assistant（Docker）+ Syncthing + Samba + Time Machine | 约 1.5~2 GB |
| **8GB** | 上面全部 + Jellyfin + Vaultwarden + Immich（关掉或限制机器学习） | 约 3~5 GB |

以上占用是经验值，实际取决于设备数量和数据量。用 `docker stats` 和 `free -h` 随时查看。

### 必须单独一张卡（或单独一台）的用途

- LibreELEC / Kodi 电视盒子（实例 12）
- Batocera / RetroPie 复古游戏机（实例 13）
- Home Assistant OS 整机版（实例 15 的第一种装法）

### 一个“新手第一周”路线

1. **第一天**：刷系统、固定 IP、SSH 密钥登录、装 Docker。
2. **第二天**：AdGuard Home 去广告（全家立刻有感）。
3. **第三天**：CUPS 打印服务器（家人立刻有感）。
4. **第四天**：Tailscale，在外面也能访问家里。
5. **第五天**：Uptime Kuma 监控，开始有“家庭运维”的感觉。
6. **第二周起**：按需要加 Samba、Syncthing、Home Assistant。

---

## 避坑清单

| 坑 | 表现 | 对策 |
|----|------|------|
| 用 SD 卡长期运行 | 几个月后系统损坏、无法启动 | 改用 USB SSD 启动；必须用 SD 卡时选高耐久型号 |
| 电源不足 | 随机重启、硬盘掉线、屏幕右上角出现闪电图标 | 官方电源；硬盘单独供电 |
| 过热降频 | 服务变慢 | 带散热的外壳；`vcgencmd measure_temp` 查温度 |
| DNS 单点故障 | 树莓派一宕机全家断网 | 路由器设置备用 DNS |
| 端口暴露到公网 | 被扫描、被入侵 | **不在路由器上做端口映射**，远程访问一律走 Tailscale/ZeroTier |
| 没有备份 | 系统盘坏了，所有配置从头再来 | 定期备份 `~/stacks` 目录和各服务的数据目录到另一块硬盘 |
| 装太多服务 | 内存不够、互相抢资源 | 按上面的内存表规划，用不到的服务及时停掉 |
| 随手执行一键脚本 | 安装来源不明的脚本有安全风险 | 只用官方文档给出的安装命令；先读一遍脚本再执行 |
| 摄像头隐私 | 拍到邻居或公共区域、录像泄露 | 控制拍摄范围，录像只存本地，不暴露到公网 |

---

## 总结

1. **把树莓派当“常开的小管家”**，而不是“便宜电脑”：去广告、远程回家、打印、备份、智能家居、监控提醒，这些都是它的强项。
2. **从全家立刻有感的服务开始**：AdGuard 去广告和 CUPS 无线打印，一天就能装好，家人马上能感受到变化。
3. **安全第一**：SSD 启动、稳定供电、做好备份、不把任何服务直接暴露到公网。

如果只记住一条：**一台 4GB 的树莓派 4B，加一块 SSD、一个官方电源，就能撑起一个家庭的大部分“数字家务”，一年电费只要二三十元。**

## 参考资料

- 树莓派官方文档（系统安装、USB 启动）：<https://www.raspberrypi.com/documentation/>
- AdGuard Home：<https://github.com/AdguardTeam/AdGuardHome>
- Pi-hole：<https://pi-hole.net>
- Tailscale 子网路由：<https://tailscale.com/kb/1019/subnets>
- Home Assistant 安装（树莓派）：<https://www.home-assistant.io/installation/raspberrypi>
- Syncthing：<https://syncthing.net>
- Immich：<https://immich.app>
- Jellyfin：<https://jellyfin.org>
- Vaultwarden：<https://github.com/dani-garcia/vaultwarden>
- Uptime Kuma：<https://github.com/louislam/uptime-kuma>
- shairport-sync：<https://github.com/mikebrady/shairport-sync>
- Zigbee2MQTT：<https://www.zigbee2mqtt.io>
- gpiozero 文档：<https://gpiozero.readthedocs.io>
- 站内相关：[SSH 密钥登录完全指南](/posts/ssh-key-login-config-guide/) · [Tailscale + SSH + RustDesk](/posts/tailscale-ssh-rustdesk-guide/) · [UU 远程进阶指南](/posts/uu-remote-advanced-guide/) · [Obsidian + Git 实现笔记自动同步](/posts/obsidian-git-sync/)

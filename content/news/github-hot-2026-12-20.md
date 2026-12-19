---
title: "GitHub 热点 2026-12-20｜NoModem：ESP32-S3用Wi-Fi射频软件实现LTE，无需调制解调器和SIM卡…"
date: "2026-12-20T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "C"]
categories: ["日报"]
summary: "今日主推 jonathanmuller/NoModem（近 24h +3,094 Stars），速览 4 个：DeskDive、humanoit、vodka 等。"
---

> 今日主推 jonathanmuller/NoModem（近 24h +3,094 Stars），速览 4 个：DeskDive、humanoit、vodka 等。

## 今日主推：[jonathanmuller/NoModem](https://github.com/jonathanmuller/NoModem)

> ESP32-S3用Wi-Fi射频软件实现LTE，无需调制解调器和SIM卡。

⭐ 5,267 · 📈 近 24h +3,094 · 🍴 562 · C · AGPL-3.0 · 创建于 2026-12-17

**为什么是今天**

- 近 24 小时 +3,094 Stars
- 创建仅 2 天的新项目

**它解决什么问题**

它让只有 ESP32-S3 的硬件无需调制解调器芯片和实体 SIM 卡，把 Wi-Fi 射频当作 SDR，用软件完成 LTE 信号处理、协议栈和 SoftSIM 认证，从而获得真实移动网络的 IP 地址及 UDP/TCP socket。

**和同类相比**

README 未说明与同类方案的直接对比；其特点是把 Wi-Fi 射频当 SDR、在 S3 上跑 LTE 协议栈并用 SoftSIM 替代实体 SIM，代价是 20 MHz 仍为实验性且真实网络连接仅限实验室。

**适合谁**

适合想研究 SDR、LTE 协议栈和 SoftSIM 的嵌入式/通信开发者；不适合需要稳定量产蜂窝连接或直接接入公共网络的用户。

**最短上手**

```bash
cd apps/cell_scan && idf.py set-target esp32s3
idf.py build flash monitor
lte> selftest
lte> scan 1
```

**采用前留意**

采用前注意 AGPL-3.0 的强 copyleft 义务；项目仍偏实验性（20 MHz 为 experimental，真实网络连接仅限实验室，且需要 SoftSIM 配置/运营商账户），扫描结果还可能暴露位置隐私。

官方描述：LTE on a $5 ESP32-S3: no modem chip, no SIM card. The Wi-Fi radio becomes a software-defined LTE phone with a SoftSIM, real IP, UDP and TCP sockets. Includes a receive-only cell scanner.

链接：[仓库](https://github.com/jonathanmuller/NoModem)

---

## 速览

### 1. lymvista/DeskDive

Rust 桌面控制工具，单二进制接入多模型与 MCP

- 指标：⭐ 3,979 · 📈 近 24h +734 · 🍴 429 · Rust · Apache-2.0 · 创建于 2026-12-15
- 上榜理由：近 24 小时 +734 Stars；近 3 天 +2,900 Stars；创建仅 4 天的新项目；近 7 天发布 v0.4.0
- 适合谁：适合希望让 coding agent 或任意模型操作桌面的开发者；不适合不愿授予屏幕录制/辅助功能权限或需要成熟签名发行版的用户。
- 留意：项目处于 v0.4.0，Windows 二进制尚未 Authenticode 签名，macOS 需手动清除 quarantine 并授予权限，Linux 发行包面向 GLIBC 2.39；Wayland 下无法验证物理输入来源时 Confirm 会返回 Unavailable。仓库元数据写 Apache-2.0，README 徽章写 MIT OR Apache-2.0，采用前需核对许可证。
- 再次上榜：2026-12-17 推荐过，发布新版本 v0.4.0
- 链接：[仓库](https://github.com/lymvista/DeskDive) · [最新 Release](https://github.com/lymvista/DeskDive/releases/tag/v0.4.0) · [Homepage](https://lymvista.github.io/DeskDive/)

### 2. azakhary/humanoit

浏览器内开源3D角色编辑器，整合塑形、毛发、服装与动画。

- 指标：⭐ 4,077 · 📈 近 24h +1,935 · 🍴 616 · JavaScript · MIT · 创建于 2026-12-16
- 上榜理由：近 24 小时 +1,935 Stars；近 2 天 +2,507 Stars；创建仅 4 天的新项目
- 适合谁：适合希望在浏览器中完成角色塑形、毛发和服装设计并导出 GLB/OBJ 的创作者；不适合只使用其他浏览器或不愿安装本地 Companion 的用户。
- 留意：代码采用 MIT 许可证，但 README 提示所用资产需另行查看 LICENSES.md 条款。首次配置需下载最多约 186 MB 的编辑器文件及安装包/工具，且必须运行本地 Companion，仅支持桌面 Chrome/Edge。
- 链接：[仓库](https://github.com/azakhary/humanoit) · [Homepage](https://humanoit.dev)

### 3. skuza-oss/vodka

Windows 上的 Xbox Series 兼容层与启动器，主打帧率与显存稳定。

- 指标：⭐ 14,959 · 📈 近 24h +899 · 🍴 1,785 · HLSL · GPL-3.0 · 创建于 2026-12-07
- 上榜理由：近 24 小时 +899 Stars；近 7 天 +9,243 Stars；创建 13 天的新项目；近 7 天发布 v0.8.1
- 适合谁：适合拥有自备 Xbox Series 游戏副本、使用 Windows 10/11 x64 且 GPU 满足要求的玩家；不适合缺少合规游戏副本、GPU 不满足要求或依赖稳定 AMD 支持的用户。
- 留意：许可证为 GPL-3.0；项目创建于 2026-12-06，成熟度需自行评估；需自备游戏副本，且 AMD Radeon 支持为实验性，可能崩溃、缺纹理或无法启动。
- 再次上榜：2026-12-13 推荐过，发布新版本 v0.8.1
- 链接：[仓库](https://github.com/skuza-oss/vodka) · [最新 Release](https://github.com/skuza-oss/vodka/releases/tag/v0.8.1)

### 4. Bndrwe/bob

面向 AI agent 的单文件 3D 建模与路径追踪引擎，几何检查便于自纠错。

- 指标：⭐ 1,146 · 📈 日均 +1,146 · 🍴 102 · Python · MIT · 创建于 2026-12-19
- 上榜理由：创建以来日均 +1,146 Stars；创建仅 1 天的新项目；近 7 天发布 v0.1.7
- 适合谁：适合希望让编码 agent 生成 3D 模型、渲染图或动画的开发者；不适合需要完整 Blender 功能、原生 macOS/Windows 支持或大量 Sculta 高级建模操作的用户。
- 留意：仓库创建于 2026-12-18，项目较新；原生仅支持 x86-64 Linux，macOS/Windows 需 Docker 或 WSL，Apple Silicon 在 Docker 下需 QEMU，GPU 渲染为实验性且仅覆盖部分场景。性能结论来自其 31 部分基准集，README 未说明长期维护与生产稳定性；MIT 许可证较宽松。
- 链接：[仓库](https://github.com/Bndrwe/bob) · [最新 Release](https://github.com/Bndrwe/bob/releases/tag/v0.1.7) · [Homepage](https://github.com/bndrwe/bob/releases/latest)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 33,691 | 近 24h +3,228 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 196,619 | 近 24h +2,229 | 2026-12-17 |
| [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | 5,234 | 今日 +1,319 | 2026-12-19 |
| [saadkamal/opensky](https://github.com/saadkamal/opensky) | 6,173 | 近 24h +521 | 2026-12-18 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 33,132 | 近 24h +871 | 2026-12-08 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

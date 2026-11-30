---
title: "GitHub 热点 2026-12-01｜VIctory-NVIDIA：为 RTX 调优的 Xbox Series 兼容层，集成 DLSS 与帧…"
date: "2026-12-01T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 trustno1-coder/VIctory-NVIDIA（近 24h +1,575 Stars），速览 4 个：unkernel、hyperframes、windows-modern-media-player 等。"
---

> 今日主推 trustno1-coder/VIctory-NVIDIA（近 24h +1,575 Stars），速览 4 个：unkernel、hyperframes、windows-modern-media-player 等。

## 今日主推：[trustno1-coder/VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA)

> 为 RTX 调优的 Xbox Series 兼容层，集成 DLSS 与帧生成。

⭐ 10,836 · 📈 近 24h +1,575 · 🍴 3,213 · Rust · GPL-3.0 · 创建于 2026-11-26

*2026-11-30 推荐过，因发布新版本 v2026.11.30.03再次上榜。*

**为什么是今天**

- 近 24 小时 +1,575 Stars
- 近 3 天 +7,896 Stars
- 创建仅 4 天的新项目
- 近 7 天发布 v2026.11.30.03

**它解决什么问题**

解决在 Windows/NVIDIA RTX 上运行 Xbox Series 版游戏的问题，并接入 DLSS、帧生成、F1 设置菜单和 F3 统计面板。

**和同类相比**

README 未说明与同类方案的直接对比；其特点是把多个仓库合并并针对 NVIDIA RTX 调优，按显卡提供 DLSS 或 FSR 3 帧生成。

**适合谁**

适合持有该游戏 Xbox Series v1.0.2.1 自有 dump、使用 Windows 10/11 且具备 32GB 以上内存、SSD 和较新 NVIDIA RTX 驱动的玩家；不适合没有 dump、使用非 NVIDIA 显卡或不愿处理厂商组件下载与日志排查的人。

**最短上手**

```bash
下载 latest release 的 victory.exe
放入自有 dump 的 Xbox Series v1.0.2.1 目录，与 game_scarlett_master.exe 同级
双击 victory.exe
```

**采用前留意**

采用前注意 GPL-3.0 许可证、未签名 exe 的未知发布者提示，以及首次启动需联网下载 NVIDIA/AMD/Microsoft 组件；Windows 10 还需额外 D3D12Core.dll，RTX 20/30 的 MFG Unlocker 为第三方 mod 且本 fork 未实测。

官方描述：VIctory (Xbox Series compatibility layer) tuned for NVIDIA RTX cards: Series X at 2560x1440 with DLSS, about 26-30 fps on an RTX 5070, DLSS frame generation 2x-6x, an F1 settings menu and F3 stats panel, open water without dark blocks. Built on many repos combined into one. No game files or NVIDIA files included.

Topics：`compatibility-layer` `directx-12` `dlss` `frame-generation` `nvidia` `rust`

链接：[仓库](https://github.com/trustno1-coder/VIctory-NVIDIA) · [最新 Release](https://github.com/trustno1-coder/VIctory-NVIDIA/releases/tag/v2026.11.30.03)

---

## 速览

### 1. pithings/unkernel

把真实 Linux 内核编译成 wasm，可在页面里秒开 shell

- 指标：⭐ 4,867 · 📈 近 24h +694 · 🍴 351 · TypeScript · GPL-2.0 · 创建于 2026-11-13
- 上榜理由：近 24 小时 +694 Stars；创建 18 天的新项目；近 7 天发布 v0.3.0-261130-3ef745b
- 适合谁：适合需要在浏览器或 Node 应用里嵌入、演示或测试真实 Linux 与未修改 aarch64 发行版包的开发者；不适合追求接近原生 CPU 性能的重负载场景。
- 留意：仓库创建于 2026-11-12，项目很新，README 另有 Known limits 列出缺失能力，成熟度需自行评估；内核部分为 GPL-2.0 而 SDK 为 MIT，商用前需确认两者的许可证边界。
- 链接：[仓库](https://github.com/pithings/unkernel) · [最新 Release](https://github.com/pithings/unkernel/releases/tag/v0.3.0-261130-3ef745b) · [Homepage](https://unkernel.dev)

### 2. heygen-com/hyperframes

开源 AI 视频编辑器，写 HTML 渲染 MP4，支持 agent 工作流

- 指标：⭐ 93,354 · 📈 近 24h +681 · 🍴 8,733 · TypeScript · Apache-2.0 · 创建于 2026-03-10
- 上榜理由：近 24 小时 +681 Stars；近 7 天 +4,444 Stars；近 7 天发布 v0.10.2
- 适合谁：适合希望用 HTML/CSS/JS、Claude Code/Codex 等 agent 或 Studio 制作可编辑视频的开发者与创作者；不适合坚持传统时间线、不愿接触代码/HTML 或 agent 工作流的人。
- 留意：Apache-2.0 许可较宽松；但 Studio Pro 为 $25/月并含 credits，聊天集成标注 beta，项目创建于 2026-03-10 较新，生产采用前需核实托管依赖与渲染限制。
- 再次上榜：2026-11-18 推荐过，发布新版本 v0.10.2
- 链接：[仓库](https://github.com/heygen-com/hyperframes) · [最新 Release](https://github.com/heygen-com/hyperframes/releases/tag/v0.10.2) · [Homepage](https://hyperframes.studio)

### 3. leaf7684/windows-modern-media-player

VLC 驱动的免费开源 Windows 音视频播放器，支持字幕与画中画。

- 指标：⭐ 1,645 · 📈 近 24h +451 · 🍴 0 · C# · MIT · 创建于 2026-11-27
- 上榜理由：近 24 小时 +451 Stars；创建仅 3 天的新项目；近 7 天发布 v4.4.5
- 适合谁：适合需要 Windows 桌面播放器、字幕、画中画和投屏的普通用户；不适合非 Windows 用户或需要 README 未说明的企业级支持、跨平台能力的人。
- 留意：MIT 许可证；但仅支持 Windows 10/11/UWP，发布包需手动保留 exe 与 libvlc.dll，README 未说明安装包签名、自动更新和测试覆盖，成熟度需自行验证。
- 链接：[仓库](https://github.com/leaf7684/windows-modern-media-player) · [最新 Release](https://github.com/leaf7684/windows-modern-media-player/releases/tag/v4.4.5)

### 4. Ash793318/windows-hardware-monitor

免费开源的 Windows 硬件监控桌面应用，可查看温度、风扇与负载。

- 指标：⭐ 1,614 · 📈 近 24h +413 · 🍴 0 · C# · MIT · 创建于 2026-11-27
- 上榜理由：近 24 小时 +413 Stars；创建仅 3 天的新项目；近 7 天发布 v4.1.0
- 适合谁：适合 PC 爱好者、玩家、系统管理员、开发者和硬件排障人员；不适合非 Windows 用户或要求所有硬件传感器必然可用的人。
- 留意：采用前注意传感器可用性取决于硬件、厂商、固件、驱动和系统权限；README 未说明构建方式、测试覆盖和长期维护情况，且运行包需同时保留 exe 与 libvlc.dll。
- 链接：[仓库](https://github.com/Ash793318/windows-hardware-monitor) · [最新 Release](https://github.com/Ash793318/windows-hardware-monitor/releases/tag/v4.1.0)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 147,226 | 近 24h +2,192 | 2026-11-16 |
| [google-gemini/demolab](https://github.com/google-gemini/demolab) | 3,681 | 近 24h +706 | 2026-11-29 |
| [gary23w/f-ck_data_brokers](https://github.com/gary23w/f-ck_data_brokers) | 3,283 | 近 24h +1,374 | 2026-11-30 |
| [Reukix/Reloc](https://github.com/Reukix/Reloc) | 4,007 | 近 24h +756 | 2026-11-29 |
| [elementalsouls/Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) | 30,103 | 今日 +1,514 | 2026-11-19 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

---
title: "GitHub 热点 2026-12-31｜freefall：开源语音+屏幕桌面 Agent，支持任意模型，能边说边操作，值得关注。"
date: "2026-12-31T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 walidboulanouar/freefall（近 24h +733 Stars），速览 4 个：plugins、Droidmony、PocketNT 等。"
---

> 今日主推 walidboulanouar/freefall（近 24h +733 Stars），速览 4 个：plugins、Droidmony、PocketNT 等。

## 今日主推：[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)

> 开源语音+屏幕桌面 Agent，支持任意模型，能边说边操作，值得关注。

⭐ 47,731 · 📈 近 24h +733 · 🍴 7,791 · Python · MIT · 创建于 2026-12-15

*2026-12-30 推荐过，因发布新版本 v0.6.0再次上榜。*

**为什么是今天**

- 近 24 小时 +733 Stars
- 近 7 天 +6,170 Stars
- 创建 15 天的新项目
- 近 7 天发布 v0.6.0

**它解决什么问题**

它要解决的是直接通过语音和屏幕上下文操作桌面应用：用户说出需求，Agent 就会观察屏幕，并在还在说话时开始执行点击等动作。

**和同类相比**

定位为 OpenAI Skydive 的开源替代，可接入 OpenAI、Anthropic、Gemini、OpenRouter 或本地模型，并让快速决策模型处理即时判断、大模型只负责规划；README 未给出与同类方案的性能或成本对比。

**适合谁**

适合使用 macOS 14+ Apple Silicon、希望尝试语音与屏幕控制桌面，并愿意按引导配置模型或使用 Demo 的用户；不适合 Intel Mac 用户，或需要 Windows/Linux 稳定版的用户。

**最短上手**

```bash
curl -fsSL https://walidboulanouar.github.io/freefall/install.sh | sh
```

**采用前留意**

MIT 许可；项目目前为 0.6.0，Windows/Linux 仅提供预览版，Mac 要求 macOS 14+ 且为 Apple Silicon，安装包尚未使用 Apple Developer ID 签名或公证，手动安装 DMG 后首次打开需放行；使用云端模型可能产生 API 费用，下载应只走 README 列出的官方渠道。

官方描述：The #1 open-source alternative to OpenAI Skydive. Talk, it clicks. Voice + screen agent for macOS that works with any model.

Topics：`ai-agent` `claude` `computer-use` `desktop-agent` `gemini` `linux` `llm` `macos`

链接：[仓库](https://github.com/walidboulanouar/freefall) · [最新 Release](https://github.com/walidboulanouar/freefall/releases/tag/v0.6.0) · [Homepage](freefall.run)

---

## 速览

### 1. cursor/plugins

Cursor 官方插件规范与插件集合，覆盖开发工具与 SaaS 集成。

- 指标：⭐ 32,554 · 📈 今日 +2,631 · 🍴 3,439 · TypeScript · 创建于 2026-01-23
- 上榜理由：GitHub Trending 今日 +2,631 Stars
- 适合谁：适合已在用 Cursor、希望把 agent 接入团队工作流或 SaaS 的开发者；不适合不用 Cursor 或需要明确许可证保障的团队。
- 留意：仓库未声明许可证，商用或二次分发前需确认授权；README 未说明安装/运行方式与成熟度，且 Star 数虽高但仓库创建时间较新（2026-01-23）。各 SaaS 集成所需的账号、凭证与费用 README 未说明。
- 链接：[仓库](https://github.com/cursor/plugins)

### 2. NarYuki/Droidmony

无需 root/VM，arm64 Android 直接运行 HarmonyOS

- 指标：⭐ 2,653 · 📈 近 24h +1,216 · 🍴 246 · Kotlin · AGPL-3.0 · 创建于 2026-12-28
- 上榜理由：近 24 小时 +1,216 Stars；创建仅 2 天的新项目；近 7 天发布 v0.2.0
- 适合谁：适合愿意折腾、使用受支持 arm64 机型且不需要完整手机功能的开发者和爱好者；不适合追求稳定日用或依赖通话、短信、蓝牙、NFC、指纹等功能的用户。
- 留意：项目标注 Work in progress，仅验证 Pura 70 Pro+ 与 MateBook Pro 固件，GPU 支持有限且多项手机功能未支持；AGPL-3.0 需注意合规。创建容器需 7/12 GB 固件下载与 13/22 GB 存储，并需 Android 12、Linux 4.19+。
- 链接：[仓库](https://github.com/NarYuki/Droidmony) · [最新 Release](https://github.com/NarYuki/Droidmony/releases/tag/v0.2.0)

### 3. everettjf/PocketNT

用户态 NT 内核让 Android 直接跑 Windows 程序，无需虚拟机

- 指标：⭐ 3,311 · 📈 近 24h +943 · 🍴 207 · C++ · GPL-3.0 · 创建于 2026-12-26
- 上榜理由：近 24 小时 +943 Stars；近 3 天 +2,058 Stars；创建仅 4 天的新项目；近 7 天发布 v0.5.0
- 适合谁：适合想在 ARM64 Android 设备上尝鲜运行 Windows 程序的开发者和爱好者；不适合需要稳定生产力、运行不受信任程序或依赖打印、Store 应用的用户。
- 留意：采用 GPL-3.0 许可证；项目很年轻，0.1.0 是首个公开版本，README 明确许多程序无法启动，且需要 Windows 11 许可证和约 14 GB 空间。安全上不强制执行 Windows 的文件权限、受限令牌和应用容器，不要用它打开不受信任的内容。
- 再次上榜：2026-12-30 推荐过，发布新版本 v0.5.0
- 链接：[仓库](https://github.com/everettjf/PocketNT) · [最新 Release](https://github.com/everettjf/PocketNT/releases/tag/v0.5.0) · [Homepage](https://pocketnt.com)

### 4. DeadInternetStudios/wet-pixels

面向游戏开发的像素画 AI skill 与 Python 工具链，支持 Godot 实时光照。

- 指标：⭐ 1,708 · 📈 日均 +1,708 · 🍴 189 · Python · MIT · 创建于 2026-12-31
- 上榜理由：创建以来日均 +1,708 Stars；创建仅 0 天的新项目
- 适合谁：适合制作像素风游戏、希望用 AI agent 辅助美术与动画并导出 sprite sheet 的开发者，也适合 Godot 项目中需要实时 3D 光照/天气的团队；不适合要求稳定版本或需要成熟的非 Godot 引擎实时光照方案的团队。
- 留意：项目处于 0.2.0-alpha.1 早期阶段，README 未说明稳定性与长期维护承诺，采用前应评估 API 变更和 Godot 集成风险；AI agent 工作流还依赖所选模型与外部 agent 环境，其他引擎仅明确可做绘制/动画/导出，实时光照和天气能力在 README 中限定于 Godot。
- 链接：[仓库](https://github.com/DeadInternetStudios/wet-pixels)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [anomalyco/blood](https://github.com/anomalyco/blood) | 28,582 | 近 24h +5,530 | 2026-12-24 |
| [0x0funky/agent-sprite-forge](https://github.com/0x0funky/agent-sprite-forge) | 14,718 | 今日 +2,252 | 2026-12-27 |
| [stablyai/orca](https://github.com/stablyai/orca) | 225,796 | 近 24h +2,923 | 2026-12-17 |
| [zhinea/tinydroid](https://github.com/zhinea/tinydroid) | 3,611 | 近 24h +1,422 | 2026-12-30 |
| [fursonek/smooth](https://github.com/fursonek/smooth) | 13,156 | 近 24h +1,165 | 2026-12-30 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

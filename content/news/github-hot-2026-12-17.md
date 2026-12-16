---
title: "GitHub 热点 2026-12-17｜opensky：开源 AI 桌面代理，语音/文本操控桌面，可选云端或本地模型。"
date: "2026-12-17T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "JavaScript"]
categories: ["日报"]
summary: "今日主推 saadkamal/opensky（近 24h +1,955 Stars），速览 4 个：orca、omega、plugins 等。"
---

> 今日主推 saadkamal/opensky（近 24h +1,955 Stars），速览 4 个：orca、omega、plugins 等。

## 今日主推：[saadkamal/opensky](https://github.com/saadkamal/opensky)

> 开源 AI 桌面代理，语音/文本操控桌面，可选云端或本地模型。

⭐ 2,774 · 📈 近 24h +1,955 · 🍴 395 · JavaScript · MIT · 创建于 2026-12-15

**为什么是今天**

- 近 24 小时 +1,955 Stars
- 创建仅 2 天的新项目
- 近 7 天发布 v0.8.0

**它解决什么问题**

它解决用语音或文本自然语言操作桌面应用的问题：可打开应用、指向按钮、点击、滚动和输入，跨窗口执行任务。

**和同类相比**

README 将其定位为 OpenAI Skydive 的开源替代，支持 ChatGPT/Codex、Gemini Live、OpenAI 兼容 API 及 Ollama+Whisper 离线组合；Linux 下不同桌面环境支持程度不同，niri/Sway 为实验模式。

**适合谁**

适合希望用语音/文本控制桌面、并需要云端或本地模型选择的 macOS/Windows/Linux 用户；不适合需要稳定支持 niri/Sway 等实验环境或无法接受系统权限配置的用户。

**最短上手**

```bash
下载并安装对应平台版本（macOS .dmg / Windows .exe / Linux AppImage）
Linux tar.gz：解压后运行 ./opensky
首次启动选择 Skip for now，输入 label Hello 或 open downloads 测试
语音/屏幕控制需在 Settings → Connection 选择模型并授予权限
```

**采用前留意**

采用前注意：MIT 许可证；项目较新（创建于 2026-12-14，README 显示 0.8.0），成熟度需评估。桌面控制依赖系统权限与桌面工具，云端模型会涉及屏幕/音频数据外发，需查看 SECURITY.md。

官方描述：The best open-source alternative to OpenAI Skydive for macOS, Windows and Linux. Control your desktop by voice or text with ChatGPT or Gemini Live, or run offline with Ollama and Whisper.

Topics：`ai-agent` `chatgpt` `codex` `computer-use` `desktop-agent` `desktop-automation` `electron` `gemini-live`

链接：[仓库](https://github.com/saadkamal/opensky) · [最新 Release](https://github.com/saadkamal/opensky/releases/tag/v0.8.0) · [Homepage](https://saadkamal.github.io/opensky/)

---

## 速览

### 1. stablyai/orca

开源 agent IDE，用自有订阅编排多 bot 并支持桌面/移动/远程。

- 指标：⭐ 188,696 · 📈 近 24h +2,799 · 🍴 12,184 · TypeScript · MIT · 创建于 2026-03-17
- 上榜理由：近 24 小时 +2,799 Stars；近 7 天 +19,408 Stars；近 7 天发布 v1.4.312
- 适合谁：适合已使用 Claude Code/Codex 等订阅、需要多 agent 编排和远程/移动接管的开发者；不适合只想用单一本地 CLI 或不愿依赖外部订阅的用户。
- 留意：MIT 许可证；项目创建于 2026-03-17，README 未说明稳定性、安全审计和远程运行成本，采用前需评估对 Claude Code/Codex 等外部订阅及远程环境的依赖。
- 链接：[仓库](https://github.com/stablyai/orca) · [最新 Release](https://github.com/stablyai/orca/releases/tag/v1.4.312) · [Homepage](https://orca.dev)

### 2. future-agi/omega

TypeScript 长时运行、自改进多智能体框架，支持持久化与主动执行。

- 指标：⭐ 1,452 · 📈 近 24h +581 · 🍴 52 · TypeScript · Apache-2.0 · 创建于 2026-12-10
- 上榜理由：近 24 小时 +581 Stars；创建仅 6 天的新项目；近 7 天发布 v1.4.1
- 适合谁：适合需要构建常驻、长周期、多智能体自动化团队的开发者；不适合只需简单单轮问答或轻量脚本的场景。
- 留意：采用前注意平台与运行时限制：CI 仅覆盖 Linux x64，macOS 无 CI、Windows 支持部分，Linux 沙箱依赖非特权 user namespaces，且需 Node.js >=22.18。README 未说明生产成熟度与长期维护承诺，需自行评估。
- 链接：[仓库](https://github.com/future-agi/omega) · [最新 Release](https://github.com/future-agi/omega/releases/tag/v1.4.1) · [Homepage](https://futureagi.com)

### 3. openai/plugins

OpenAI 的 Codex 插件示例集，覆盖多类应用工作流。

- 指标：⭐ 10,033 · 📈 今日 +621 · 🍴 1,258 · JavaScript · 创建于 2026-03-05
- 上榜理由：GitHub Trending 今日 +621 Stars；近 7 天 +1,407 Stars；来自重点官方组织
- 适合谁：适合需要参考 Codex 插件结构与示例的开发者；不适合只想直接使用成品插件、不关心插件组织方式的人。
- 留意：License 未声明，采用前需确认授权；README 未说明依赖、成本、稳定性或生产可用性，且仓库定位为示例集合。
- 链接：[仓库](https://github.com/openai/plugins)

### 4. lymvista/DeskDive

16 MB Rust 桌面代理，毫秒级截屏点击，可接任意模型与 MCP

- 指标：⭐ 1,079 · 📈 日均 +540 · 🍴 118 · Rust · Apache-2.0 · 创建于 2026-12-15
- 上榜理由：创建以来日均 +540 Stars；创建仅 1 天的新项目；近 7 天发布 v0.2.0
- 适合谁：适合需要本地低延迟桌面自动化/computer-use 的开发者；不适合依赖成熟 Wayland 输入控制或要求生产级稳定性的用户。
- 留意：项目为 v0.2.0，主要测试 Linux X11，原生 Wayland 输入控制尚未支持；macOS/Windows 预构建包已发布，但成熟度 README 未说明。仓库元数据标 Apache-2.0，README 徽章写 MIT OR Apache-2.0，采用前需核对许可证。
- 链接：[仓库](https://github.com/lymvista/DeskDive) · [最新 Release](https://github.com/lymvista/DeskDive/releases/tag/v0.2.0) · [Homepage](https://lymvista.github.io/DeskDive/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 17,973 | 近 24h +11,820 | 2026-12-16 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 29,892 | 近 24h +1,651 | 2026-12-08 |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 108,491 | 今日 +2,126 | 2026-12-01 |
| [LewisOrton/tailremote](https://github.com/LewisOrton/tailremote) | 8,905 | 近 24h +1,791 | 2026-12-16 |
| [BitterSecurity/Decepticon](https://github.com/BitterSecurity/Decepticon) | 17,843 | 今日 +2,615 | 2026-12-16 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

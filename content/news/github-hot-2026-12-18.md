---
title: "GitHub 热点 2026-12-18｜freefall：开源语音与屏幕代理，支持任意模型，边说边操作。"
date: "2026-12-18T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 walidboulanouar/freefall（近 24h +7,598 Stars），速览 4 个：opensky、ACE-Music-V1-Flash、rscode 等。"
---

> 今日主推 walidboulanouar/freefall（近 24h +7,598 Stars），速览 4 个：opensky、ACE-Music-V1-Flash、rscode 等。

## 今日主推：[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)

> 开源语音与屏幕代理，支持任意模型，边说边操作。

⭐ 25,571 · 📈 近 24h +7,598 · 🍴 4,521 · Python · MIT · 创建于 2026-12-15

*2026-12-16 推荐过，因发布新版本 v0.3.0再次上榜。*

**为什么是今天**

- 近 24 小时 +7,598 Stars
- 近 2 天 +19,418 Stars
- 创建仅 2 天的新项目
- 近 7 天发布 v0.3.0

**它解决什么问题**

它解决桌面操作需要手动点击的问题：用户通过语音和屏幕内容下达意图，代理在说话过程中开始执行。

**和同类相比**

README 将其定位为 OpenAI Skydive 的开源替代，特点是流式传输屏幕和语音、边说边开始行动，并用快速决策模型处理快速判断、让大模型只做规划；Windows/Linux 仍为 preview。

**适合谁**

适合希望在 macOS 上用语音和屏幕自动化桌面操作、并愿意自行配置模型与权限的开发者；不适合需要 Intel Mac、稳定 Windows/Linux 支持或已签名安装包的用户。

**最短上手**

```bash
curl -fsSL https://walidboulanouar.github.io/freefall/install.sh | sh
```

**采用前留意**

macOS 安装包尚未使用 Apple Developer ID 签名，首次打开需在“隐私与安全性”中手动放行；Windows/Linux 为 preview，Intel Mac 不支持。云端模型会接收屏幕和语音内容，`freefall doctor --ping` 可能产生费用。

官方描述：The #1 open-source alternative to OpenAI Skydive. Talk, it clicks. Voice + screen agent for macOS that works with any model.

Topics：`ai-agent` `claude` `computer-use` `desktop-agent` `gemini` `linux` `llm` `macos`

链接：[仓库](https://github.com/walidboulanouar/freefall) · [最新 Release](https://github.com/walidboulanouar/freefall/releases/tag/v0.3.0) · [Homepage](freefall.run)

---

## 速览

### 1. saadkamal/opensky

跨平台开源 AI 桌面代理，支持语音/文本操控，可本地运行。

- 指标：⭐ 4,736 · 📈 近 24h +1,962 · 🍴 670 · JavaScript · MIT · 创建于 2026-12-15
- 上榜理由：近 24 小时 +1,962 Stars；近 2 天 +3,917 Stars；创建仅 3 天的新项目；近 7 天发布 v0.9.1
- 适合谁：适合希望用语音或文本控制桌面、重视开源与本地模型选项的 macOS/Windows/Linux 用户；不适合需要成熟稳定版本、完整 Linux Wayland 支持或不愿配置本地语音的人。
- 留意：MIT 许可证；README 显示当前为 0.9.1，仍属早期版本，桌面代理需要系统辅助功能、屏幕与麦克风等权限，自动更新每天会从 GitHub 下载约 130–190 MB。Linux 上语音需自行配置 Whisper，niri/Sway 为实验模式且部分功能禁用，采用前应评估权限与兼容性。
- 再次上榜：2026-12-17 推荐过，发布新版本 v0.9.1
- 链接：[仓库](https://github.com/saadkamal/opensky) · [最新 Release](https://github.com/saadkamal/opensky/releases/tag/v0.9.1) · [Homepage](https://saadkamal.github.io/opensky/)

### 2. ACE-Music/ACE-Music-V1-Flash

本地整曲生成模型，流式输出快于播放，值得关注

- 指标：⭐ 3,746 · 📈 近 24h +819 · 🍴 270 · Python · Apache-2.0 · 创建于 2026-12-11
- 上榜理由：近 24 小时 +819 Stars；近 5 天 +2,524 Stars；创建仅 6 天的新项目；近 7 天发布 v0.3.1
- 适合谁：适合希望在本地生成整曲、可接受下载模型和约 13 GB 磁盘占用的开发者与音乐创作者；不适合只想在线试用或不愿安装本地环境的人。
- 留意：许可证为 Apache-2.0；首次启动需下载模型，README 称约 13 GB 磁盘、至少 8 GB GPU 显存，macOS 还可能需在隐私与安全性中手动放行。项目成熟度与长期维护情况 README 未说明。
- 再次上榜：2026-12-14 推荐过，发布新版本 v0.3.1
- 链接：[仓库](https://github.com/ACE-Music/ACE-Music-V1-Flash) · [最新 Release](https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/tag/v0.3.1) · [Homepage](https://acemusic.ai)

### 3. rokartur/rscode

用 Rust 重写 VS Code，兼容设置、快捷键与扩展。

- 指标：⭐ 12,675 · 📈 近 24h +909 · 🍴 747 · Rust · Apache-2.0 · 创建于 2026-11-25
- 上榜理由：近 24 小时 +909 Stars；近 4 天 +8,109 Stars；创建 22 天的新项目；近 7 天发布 v1.151.0.3
- 适合谁：适合依赖 VS Code 设置、快捷键和扩展并愿意接受部分功能缺口的开发者；不适合必须使用 AI 功能、Microsoft 服务、remote/tunnels 或要求完整兼容的用户。
- 留意：Apache-2.0 许可证；README 显示仍有 28 个覆盖缺口（如 webview、terminal、SCM），且 AI、Microsoft 服务、遥测、remote/tunnels 被有意排除，采用前需验证关键扩展与工作流。
- 再次上榜：2026-12-15 推荐过，发布新版本 v1.151.0.3
- 链接：[仓库](https://github.com/rokartur/rscode) · [最新 Release](https://github.com/rokartur/rscode/releases/tag/v1.151.0.3) · [Homepage](https://rscode.app)

### 4. shanraisshan/claude-code-best-practice

Claude Code 实践合集，含 agents、commands 与工作流

- 指标：⭐ 72,445 · 📈 今日 +1,270 · 🍴 7,098 · HTML · MIT · 创建于 2025-10-31
- 上榜理由：GitHub Trending 今日 +1,270 Stars
- 适合谁：适合使用 Claude Code 并希望系统化配置 agents、commands、skills 与工作流的开发者；不适合寻找开箱即用产品或非 Claude Code 方案的人。
- 留意：MIT 许可证；项目创建于 2025-10-31，较新，README 未说明维护承诺与版本兼容性，采用前需自行验证示例与当前 Claude Code 版本的匹配度。
- 链接：[仓库](https://github.com/shanraisshan/claude-code-best-practice) · [Homepage](https://linkedin.com/in/shanraisshan)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 191,767 | 近 24h +3,071 | 2026-12-17 |
| [lymvista/DeskDive](https://github.com/lymvista/DeskDive) | 2,213 | 近 24h +1,134 | 2026-12-17 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 31,231 | 近 24h +1,339 | 2026-12-08 |
| [openai/plugins](https://github.com/openai/plugins) | 11,187 | 今日 +1,238 | 2026-12-17 |
| [LewisOrton/tailremote](https://github.com/LewisOrton/tailremote) | 10,040 | 近 24h +1,135 | 2026-12-16 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

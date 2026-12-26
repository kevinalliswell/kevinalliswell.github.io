---
title: "GitHub 热点 2026-12-27｜smooth：Rust 编写的 Windows 11 原生外壳，替代任务栏、开始菜单与…"
date: "2026-12-27T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 fursonek/smooth（近 24h +3,543 Stars），速览 4 个：bloodshot、blood-browser、future-agi 等。"
---

> 今日主推 fursonek/smooth（近 24h +3,543 Stars），速览 4 个：bloodshot、blood-browser、future-agi 等。

## 今日主推：[fursonek/smooth](https://github.com/fursonek/smooth)

> Rust 编写的 Windows 11 原生外壳，替代任务栏、开始菜单与切换器

⭐ 6,104 · 📈 近 24h +3,543 · 🍴 610 · Rust · GPL-3.0 · 创建于 2026-12-25

*2026-12-26 推荐过，因发布新版本 v0.6.0再次上榜。*

**为什么是今天**

- 近 24 小时 +3,543 Stars
- 创建仅 2 天的新项目
- 近 7 天发布 v0.6.0

**它解决什么问题**

为希望替换 Windows 11 默认任务栏、开始菜单、Alt+Tab 和快捷设置的用户，提供统一的可定制外壳。

**和同类相比**

README 未说明与同类项目的直接对比；其特点是单个原生 Rust 程序，不依赖浏览器引擎、后台服务或账号，并强调任务栏可恢复。

**适合谁**

适合愿意尝鲜、想深度定制 Windows 11 桌面壳的开发者或高级用户；不适合追求稳定生产环境的用户。

**最短上手**

```bash
从 Releases 下载最新版本
smooth --try
```

**采用前留意**

项目仍处 0.6 早期，README 明确提示会有粗糙之处；GPL-3.0 许可证，且仅针对 Windows 11，替换系统外壳前应使用 --try 验证并保留回退手段。

官方描述：A bar, home panel, Start and window switcher for Windows 11, written in Rust

链接：[仓库](https://github.com/fursonek/smooth) · [最新 Release](https://github.com/fursonek/smooth/releases/tag/v0.6.0)

---

## 速览

### 1. anomalyco/bloodshot

用 Blood 语言写电影的代码优先影视工作室，覆盖建模到混音。

- 指标：⭐ 2,812 · 📈 日均 +2,812 · 🍴 111 · C · MIT · 创建于 2026-12-26
- 上榜理由：创建以来日均 +2,812 Stars；创建仅 1 天的新项目；近 7 天发布 v0.1.1
- 适合谁：适合希望用代码和 agent 自动化影视制作的开发者或技术导演，不适合依赖成熟 GUI 与稳定兼容性的生产团队。
- 留意：README 明确警告当前为 0.1.0、1.0 前无向后兼容，并依赖 Blood 0.0.23；独立 CLI 主要支持 macOS arm64 与 Linux x86_64，Windows x64 仍为实验性。
- 链接：[仓库](https://github.com/anomalyco/bloodshot) · [最新 Release](https://github.com/anomalyco/bloodshot/releases/tag/v0.1.1)

### 2. context-dot-dev/blood-browser

单个 26MB 文件的无头浏览器，无 Chromium，兼容 Playwright 脚本

- 指标：⭐ 2,004 · 📈 日均 +2,004 · 🍴 126 · JavaScript · MIT · 创建于 2026-12-26
- 上榜理由：创建以来日均 +2,004 Stars；创建仅 1 天的新项目；近 7 天发布 v0.1.3
- 适合谁：适合需要大量抓取、截图或复用现有 Playwright/Puppeteer/Selenium 脚本的团队；不适合要求与 Chromium 渲染行为完全一致、或需要 Intel Mac 与不支持 AVX2 的旧 CPU 环境的用户。
- 留意：项目较新且核心用相对小众的 Blood 语言实现，长期维护、生态与页面兼容性需自行验证；安装依赖 curl | sh 或 Node npx，Windows CLI 需 AVX2，Linux 需 glibc 2.28+，macOS 仅 Apple silicon，安全沙箱、渲染一致性等细节 README 未说明。
- 链接：[仓库](https://github.com/context-dot-dev/blood-browser) · [最新 Release](https://github.com/context-dot-dev/blood-browser/releases/tag/v0.1.3) · [Homepage](https://bloodbrowser.context.dev)

### 3. future-agi/future-agi

开源自托管 AI Agent 评测、观测与改进闭环平台

- 指标：⭐ 6,451 · 📈 今日 +698 · 🍴 799 · Python · Apache-2.0 · 创建于 2026-04-23
- 上榜理由：GitHub Trending 今日 +698 Stars；近 2 天 +1,693 Stars；近 7 天发布 v1.68.2
- 适合谁：适合需要可观测性、评测、仿真和线上防护的 LLM/AI Agent 团队；不适合不需要完整闭环或无法承担自托管运维的团队。
- 留意：采用前需评估项目成熟度：仓库创建于 2026-04-23；自托管要求 Docker Compose v2.24+、2 vCPU/4 GB，镜像约 800 MB，安装可能需 10–20 分钟。许可证为 Apache-2.0。
- 链接：[仓库](https://github.com/future-agi/future-agi) · [最新 Release](https://github.com/future-agi/future-agi/releases/tag/v1.68.2) · [Homepage](https://futureagi.com)

### 4. 0x0funky/agent-sprite-forge

把一句需求变成 2D 角色、动作乃至可玩网页游戏的 agent skills 集合

- 指标：⭐ 8,000 · 📈 今日 +519 · 🍴 765 · Python · MIT · 创建于 2026-04-24
- 上榜理由：GitHub Trending 今日 +519 Stars；近 7 天发布 v1.0.2
- 适合谁：适合使用 Claude Code、Codex、Grok 或 Antigravity 做 2D 与 pixel-art 游戏、希望自动产出整套动作素材的开发者；不适合完全离线、无法调用外部图像或视频模型，或需要严格可控美术产出的项目。
- 留意：它依赖外部图像和 image-to-video 模型与本地 CLI，因此账号、配额和成本都需自行确认；仓库创建于 2026-04-23，v1.0 内容较新，且提供的 README 被截断，完整 Quickstart 与依赖细节未全部可见。LICENSE 为 MIT。
- 链接：[仓库](https://github.com/0x0funky/agent-sprite-forge) · [最新 Release](https://github.com/0x0funky/agent-sprite-forge/releases/tag/v1.0.2)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [anomalyco/blood](https://github.com/anomalyco/blood) | 13,628 | 近 24h +2,092 | 2026-12-24 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 44,480 | 近 24h +862 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 215,195 | 近 24h +1,903 | 2026-12-17 |
| [kalil0321/reverse-api-engineer](https://github.com/kalil0321/reverse-api-engineer) | 12,813 | 今日 +1,377 | 2026-12-24 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 39,500 | 近 24h +1,106 | 2026-12-25 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

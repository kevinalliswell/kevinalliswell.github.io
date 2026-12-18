---
title: "GitHub 热点 2026-12-19｜popost：把社交链接重制为可编辑视频或图文项目的 AI Agent Skill"
date: "2026-12-19T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "HTML"]
categories: ["日报"]
summary: "今日主推 PopostAI/popost（近 24h +1,046 Stars），速览 4 个：gemini-skills、opentv、cinetic 等。"
---

> 今日主推 PopostAI/popost（近 24h +1,046 Stars），速览 4 个：gemini-skills、opentv、cinetic 等。

## 今日主推：[PopostAI/popost](https://github.com/PopostAI/popost)

> 把社交链接重制为可编辑视频或图文项目的 AI Agent Skill

⭐ 4,701 · 📈 近 24h +1,046 · 🍴 401 · HTML · 创建于 2026-11-19

**为什么是今天**

- 近 24 小时 +1,046 Stars
- 创建 29 天的新项目
- 近 7 天发布 readme-media-20261214

**它解决什么问题**

解决爆款社交视频和图文难以复刻、二次创作成本高的问题，可将多平台链接转为可继续编辑的项目。

**和同类相比**

README 将其定位为 Higgsfield、Canva、CapCut 的开源替代，强调同时覆盖视频与图文、200+ 模板并支持 20+ AI agent；具体对比数据 README 未说明。

**适合谁**

适合希望借助 AI agent 复刻并继续编辑社交内容的创作者和开发者；不适合需要明确许可证保障或成熟生产级支持的用户。

**最短上手**

```bash
npm install -g popost
popost install
Reference video: POST_LINK
My content: YOUR_IDEA
```

**采用前留意**

许可证未声明，商用或分发前需确认授权；项目较新，且 README 提到 npm 全局安装与后台自动更新，生产成熟度、依赖和成本 README 未说明。

官方描述：Remake viral videos and image posts with AI agents. Turn links from 10+ platforms, including TikTok, Instagram, and YouTube, into editable projects. 200+ templates and support for 20+ agents including Codex and Claude Code. Free to run locally.

Topics：`agent-skills` `ai-agents` `ai-video` `carousel-generator` `claude-code` `codex` `content-creation` `content-repurposing`

链接：[仓库](https://github.com/PopostAI/popost) · [最新 Release](https://github.com/PopostAI/popost/releases/tag/readme-media-20261214) · [Homepage](https://popost.ai)

---

## 速览

### 1. google-gemini/gemini-skills

为 Gemini API 开发补充最新实践的开源 skills 库

- 指标：⭐ 6,551 · 📈 今日 +711 · 🍴 676 · Python · Apache-2.0 · 创建于 2026-02-06
- 上榜理由：GitHub Trending 今日 +711 Stars；近 7 天 +1,278 Stars；来自重点官方组织
- 适合谁：适合使用 Gemini API/SDK 构建应用并希望提升 AI 编码助手代码质量的开发者；不适合需要官方支持承诺或非 Gemini 技术栈的团队。
- 留意：许可证为 Apache-2.0，但 README 明确该项目不是 Google 官方支持产品，且不参与 Google 开源软件漏洞奖励计划。Gemini API/SDK 与模型更新较快，采用前需核对技能内容与当前版本是否一致。
- 链接：[仓库](https://github.com/google-gemini/gemini-skills) · [Homepage](https://ai.google.dev/gemini-api/docs)

### 2. nexu-io/opentv

本地优先的开源 AI 短剧/动态漫画工作台，支持 Agent 驱动。

- 指标：⭐ 1,457 · 📈 近 24h +445 · 🍴 300 · TypeScript · Apache-2.0 · 创建于 2026-12-15
- 上榜理由：近 24 小时 +445 Stars；创建仅 4 天的新项目；近 7 天发布 v0.1.4
- 适合谁：适合希望本地掌控素材、用 Coding Agent 编排短剧/动态漫画流程的开发者或小团队；不适合只想开箱即用、不愿配置 Node.js、FFmpeg 与模型接入的非技术创作者。
- 留意：Apache-2.0 许可证较宽松，但项目较新且 README 可能被截断，完整安装、Agent 接入与模型兼容性需自行验证；README 还提到 OpenDesign Go 订阅和模型费用，实际成本取决于所选模型与额度。
- 链接：[仓库](https://github.com/nexu-io/opentv) · [最新 Release](https://github.com/nexu-io/opentv/releases/tag/v0.1.4)

### 3. Leonxlnx/cinetic

面向 coding agent 的动态设计 skill，产出可改代码的发布短片。

- 指标：⭐ 3,953 · 📈 今日 +768 · 🍴 270 · TypeScript · MIT · 创建于 2026-09-29
- 上榜理由：GitHub Trending 今日 +768 Stars；近 7 天发布 v3.0.0
- 适合谁：适合希望用 coding agent 快速制作可编辑宣传片或解释视频的团队；不适合只想用传统剪辑软件、或不愿配置 Python/FFmpeg 与 agent 环境的人。
- 留意：MIT 许可，但 Studio 声音目录中的录音各有条款，需逐项核对许可与署名，launch film 及其第三方素材也独立于 skill 包。本地渲染依赖 Python 3.10+、FFmpeg（libx264/ffprobe）及可选 Python 包，环境配置有成本。
- 链接：[仓库](https://github.com/Leonxlnx/cinetic) · [最新 Release](https://github.com/Leonxlnx/cinetic/releases/tag/v3.0.0)

### 4. tiann/iDroid

Android 普通 App 内原生运行未修改 iOS，无需 root 或刷机

- 指标：⭐ 16,227 · 📈 近 24h +769 · 🍴 1,850 · C++ · GPL-3.0 · 创建于 2026-12-09
- 上榜理由：近 24 小时 +769 Stars；近 7 天 +8,254 Stars；创建 9 天的新项目；近 7 天发布 v0.10
- 适合谁：适合设备满足 arm64、内核、内存、存储和 GPU 要求并愿意按向导折腾的开发者或技术爱好者；不适合普通用户或设备不满足要求的用户。
- 留意：项目仍为 Work in progress，设备与 GPU 兼容性限制严格，需要 6 GB RAM、50 GB 可用空间，并下载约 11 GB 固件；项目采用 GPL-3.0，固件受 Apple 许可约束，合规责任由用户承担。
- 再次上榜：2026-12-15 推荐过，发布新版本 v0.10
- 链接：[仓库](https://github.com/tiann/iDroid) · [最新 Release](https://github.com/tiann/iDroid/releases/tag/v0.10) · [Homepage](https://idroid.run/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 30,463 | 近 24h +4,892 | 2026-12-18 |
| [lymvista/DeskDive](https://github.com/lymvista/DeskDive) | 3,245 | 近 24h +1,032 | 2026-12-17 |
| [saadkamal/opensky](https://github.com/saadkamal/opensky) | 5,652 | 近 24h +916 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 194,390 | 近 24h +2,623 | 2026-12-17 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 32,261 | 近 24h +1,030 | 2026-12-08 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

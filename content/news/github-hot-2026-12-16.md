---
title: "GitHub 热点 2026-12-16｜freefall：macOS 语音与屏幕代理，支持任意模型，边说话边执行操作。"
date: "2026-12-16T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 walidboulanouar/freefall（日均 +6,153 Stars），速览 4 个：tailremote、Decepticon、horizon 等。"
---

> 今日主推 walidboulanouar/freefall（日均 +6,153 Stars），速览 4 个：tailremote、Decepticon、horizon 等。

## 今日主推：[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)

> macOS 语音与屏幕代理，支持任意模型，边说话边执行操作。

⭐ 6,153 · 📈 日均 +6,153 · 🍴 1,062 · Python · MIT · 创建于 2026-12-15

**为什么是今天**

- 创建以来日均 +6,153 Stars
- 创建仅 0 天的新项目
- 近 7 天发布 v0.2.0

**它解决什么问题**

让 AI 代理在 macOS 上通过语音和屏幕理解指令，并直接操作鼠标键盘完成任务；屏幕变化帧和语音部分转写持续送入模型，用户还在说话时就开始执行。

**和同类相比**

用 `vendor:model` 字符串切换 OpenAI、Anthropic、Gemini、OpenRouter、Ollama、LM Studio、vLLM 或任意 OpenAI 兼容服务，并把快速判断交给 decision model、规划交给大模型；代价是主推 macOS 14+ 原生应用，Windows/Linux 仍是 preview。

**适合谁**

适合 macOS 14+ 上希望用语音和屏幕让代理自动操作、并且想自选云端或本地模型的用户；不适合需要已签名分发或 Windows/Linux 正式版的用户。

**最短上手**

```bash
curl -fsSL https://walidboulanouar.github.io/freefall/install.sh | sh
```

**采用前留意**

DMG 尚未用 Apple Developer ID 签名，首次打开需在系统设置中手动放行；Windows/Linux 仅为 preview，Windows MSI 也未签名。使用时屏幕和语音会发送给所选模型提供方，采用前应阅读 README 的“What leaves your computer”并评估隐私影响。

官方描述：The #1 open-source alternative to OpenAI Skydive. Talk, it clicks. Voice + screen agent for macOS that works with any model.

Topics：`ai-agent` `claude` `computer-use` `gemini` `llm` `macos` `mcp` `open-source`

链接：[仓库](https://github.com/walidboulanouar/freefall) · [最新 Release](https://github.com/walidboulanouar/freefall/releases/tag/v0.2.0) · [Homepage](freefall.run)

---

## 速览

### 1. LewisOrton/tailremote

0.5 MB 原生 host 的远程桌面，浏览器直连 Tailscale/LAN

- 指标：⭐ 7,114 · 📈 近 24h +2,248 · 🍴 582 · C · AGPL-3.0 · 创建于 2026-12-02
- 上榜理由：近 24 小时 +2,248 Stars；创建 13 天的新项目；近 7 天发布 v2.1.0
- 适合谁：适合有 Tailscale/LAN/VPN 环境、愿意自托管并需要低延迟浏览器远程桌面的技术用户；不适合需要开箱即用临时协助、HDR/4:4:4/手柄串流或非 Omarchy Linux host 的用户。
- 留意：采用前注意 AGPL-3.0 的源码开放义务，以及需自行配置 Tailscale HTTPS 或 LAN/VPN 并放行 tcp:7443 与 UDP；README 的 #1 基准来自项目方链接，建议自行复测，且 README 未说明安全审计与长期维护情况。
- 链接：[仓库](https://github.com/LewisOrton/tailremote) · [最新 Release](https://github.com/LewisOrton/tailremote/releases/tag/v2.1.0) · [Homepage](https://tailremote.com)

### 2. BitterSecurity/Decepticon

自主红队 Agent，集成 CLI、MCP 与 Docker 服务栈，值得关注。

- 指标：⭐ 15,902 · 📈 今日 +1,689 · 🍴 2,841 · Python · Apache-2.0 · 创建于 2025-06-06
- 上榜理由：GitHub Trending 今日 +1,689 Stars；近 7 天 +6,731 Stars
- 适合谁：适合需要红队自动化、并愿意用 Docker 管理本地服务栈的安全工程师；不适合只想轻量脚本或无授权测试场景的人。
- 留意：采用前需确认授权与合规边界；项目较新，README 称正在向 Rust 移植且桌面应用延期，功能与安装方式可能变化。运行依赖 Docker Compose v2 和模型 provider API key，默认会启动 LiteLLM、PostgreSQL、Neo4j 等服务。
- 链接：[仓库](https://github.com/BitterSecurity/Decepticon) · [最新 Release](https://github.com/BitterSecurity/Decepticon/releases/tag/v2.2.2) · [Homepage](https://decepticon.red)

### 3. horizon-rust/horizon

Rust 重写 Minecraft 26.3，性能更高，兼容现有存档/服务器。

- 指标：⭐ 13,925 · 📈 今日 +1,215 · 🍴 2,549 · Rust · 创建于 2026-10-04
- 上榜理由：GitHub Trending 今日 +1,215 Stars；近 7 天发布 launcher@0.2.110
- 适合谁：适合想用 Rust 客户端/服务端玩现有存档与多人服务器、并愿意尝试新 mod 体系的玩家和开发者；不适合依赖 Java mod 生态或不愿自备 Minecraft Java 版的用户。
- 留意：仓库信息显示 License 未声明，README 却称原创代码为 LGPLv3+（迁移前代码为 MIT），采用前需核对；Horizon 不附带 Minecraft 文件，必须自备 Java Edition 26.3，并只从官方来源下载。
- 链接：[仓库](https://github.com/horizon-rust/horizon) · [最新 Release](https://github.com/horizon-rust/horizon/releases/tag/launcher%400.2.110) · [Homepage](https://playhorizon.dev)

### 4. OpenMontageInc/OpenMontage

开源 agentic 视频生产系统，用自然语言驱动从脚本到渲染

- 指标：⭐ 88,604 · 📈 近 24h +972 · 🍴 12,121 · Python · AGPL-3.0 · 创建于 2026-03-29
- 上榜理由：近 24 小时 +972 Stars；近 7 天 +2,210 Stars
- 适合谁：适合希望用 AI coding assistant 自动化视频生产流程的开发者与创作者；不适合必须依赖成熟商业支持或无法接受 AGPL-3.0 的团队。
- 留意：采用前需评估 AGPL-3.0 的 copyleft 义务；项目较新且 README 未完整展示自托管步骤，并依赖多家 AI provider，可能涉及外部 API 成本。
- 链接：[仓库](https://github.com/OpenMontageInc/OpenMontage) · [Homepage](https://openmontage.video/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 28,241 | 近 24h +2,149 | 2026-12-08 |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 106,613 | 今日 +3,188 | 2026-12-01 |
| [stablyai/orca](https://github.com/stablyai/orca) | 185,897 | 近 24h +3,075 | 2026-11-16 |
| [rokartur/rscode](https://github.com/rokartur/rscode) | 10,782 | 近 24h +2,488 | 2026-12-15 |
| [skuza-oss/vodka](https://github.com/skuza-oss/vodka) | 11,390 | 近 24h +1,494 | 2026-12-13 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

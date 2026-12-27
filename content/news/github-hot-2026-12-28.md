---
title: "GitHub 热点 2026-12-28｜Agent-Reach：一条 CLI 给 AI Agent 加上小红书、B站、Reddit 等平…"
date: "2026-12-28T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 Panniantong/Agent-Reach（今日 +1,925 Stars），速览 4 个：linkedin-skills、-NSFW-AI-Image-Video-Generator、ftlc 等。"
---

> 今日主推 Panniantong/Agent-Reach（今日 +1,925 Stars），速览 4 个：linkedin-skills、-NSFW-AI-Image-Video-Generator、ftlc 等。

## 今日主推：[Panniantong/Agent-Reach](https://github.com/Panniantong/Agent-Reach)

> 一条 CLI 给 AI Agent 加上小红书、B站、Reddit 等平台的读与搜能力

⭐ 126,583 · 📈 今日 +1,925 · 🍴 11,467 · Python · MIT · 创建于 2026-02-24

**为什么是今天**

- GitHub Trending 今日 +1,925 Stars
- 近 7 天发布 v1.6.3

**它解决什么问题**

通用网页搜索难以覆盖需要登录才能看全的内容（小红书笔记与评论、招聘 JD）、视频与播客的字幕，以及中文垂直社区（B站、V2EX、雪球）的结构化信息。Agent Reach 把这些渠道封装成 Agent 可直接调用的本地工具。

**和同类相比**

开源版走本地登录态复用与抓取，不依赖官方 API Key、无 API 费用，覆盖 14 个渠道（默认与可选）；官方云端版由作者团队托管，额外提供 60+ 数据源且不接触用户账号，但按量计费。代价是开源版需要自己维护本机账号登录，实验渠道稳定性有限。

**适合谁**

适合在本机使用 Claude Code、Codex、Cursor、OpenClaw 等 Agent 且不介意复用本地平台账号的开发者；不适合要求免安装、集中托管或账号严格隔离的团队。

**最短上手**

```bash
把下面这句话发给你的 Agent：
帮我安装 Agent Reach：https://raw.githubusercontent.com/Panniantong/Agent-Reach/main/docs/install.md
注意：PyPI 上的 agent-reach 不是本项目，勿从 PyPI 安装。
```

**采用前留意**

依赖各平台页面抓取与本地登录态，实验渠道（Twitter、Facebook、Instagram）可能随时失效，登录过期也需重新处理；项目创建于 2026-02-24 且 README 未说明版本成熟度与长期维护计划，采用前建议先小范围验证。License 为 MIT，但部分可选渠道需自备 Groq/OpenAI Key。

官方描述：Give your AI agent eyes to see the entire internet. Read & search Twitter, Reddit, YouTube, GitHub, Bilibili, XiaoHongShu — one CLI, zero API fees.

Topics：`agent-infrastructure` `ai-agent` `ai-search` `automation` `bilibili` `claude-code` `cli` `cursor`

链接：[仓库](https://github.com/Panniantong/Agent-Reach) · [最新 Release](https://github.com/Panniantong/Agent-Reach/releases/tag/v1.6.3) · [Homepage](https://agent-reach.ai)

---

## 速览

### 1. sergebulaev/linkedin-skills

12 个 LinkedIn skills：写帖、评论、排期，草稿先审核再发布。

- 指标：⭐ 7,997 · 📈 今日 +679 · 🍴 1,150 · Python · MIT · 创建于 2026-04-15
- 上榜理由：GitHub Trending 今日 +679 Stars；近 7 天发布 v1.1.33
- 适合谁：适合使用 Claude Code/Codex 或其他支持 SKILL.md 的 agent、需要人工把关的 LinkedIn 内容创作者和营销人员；不适合想完全无人审核自动发布的人。
- 留意：在 claude.ai/Claude Desktop 使用需要付费 Claude 计划；Windows 上 Claude Code 克隆仓库时 `.claude/skills` 的符号链接可能失效，需按 README 处理。OpenClaw 路线会用到 `lib/apify_client.py`、`lib/publora_client.py` 等外部客户端，README 未说明账号、费用和权限要求。
- 链接：[仓库](https://github.com/sergebulaev/linkedin-skills) · [最新 Release](https://github.com/sergebulaev/linkedin-skills/releases/tag/v1.1.33) · [Homepage](https://cccrafts.ai)

### 2. User-fpj/-NSFW-AI-Image-Video-Generator

只有导流文案和链接的内容型仓库，缺少可运行代码

- 指标：⭐ 2,584 · 📈 日均 +2,584 · 🍴 4 · Unknown · 创建于 2026-12-27
- 上榜理由：创建以来日均 +2,584 Stars；创建仅 1 天的新项目
- 适合谁：适合想找 AI 陪伴或 NSFW 生成服务目录的读者；不适合期待开源代码、可运行工具或本地部署方案的开发者。
- 留意：仓库未声明 License，README 没有代码和文档，2,584 Stars 与内容量不匹配，可能只是用于 SEO 导流或推广；外部站点内容、付费与隐私政策需自行核实，涉 NSFW 内容还需确认当地法律与平台合规要求。
- 链接：[仓库](https://github.com/User-fpj/-NSFW-AI-Image-Video-Generator)

### 3. rysana-os/ftlc

自带运行时与库的 C23/C++23 编译器，零依赖静态可执行，值得尝鲜。

- 指标：⭐ 1,611 · 📈 近 24h +792 · 🍴 98 · C++ · 创建于 2026-12-26
- 上榜理由：近 24 小时 +792 Stars；创建仅 2 天的新项目；近 7 天发布 0.4.28
- 适合谁：适合愿意尝鲜 C23/C++23、需要静态可执行文件或插件扩展的开发者；不适合必须依赖成熟工具链生态或 README 未明确支持平台的用户。
- 留意：README 标注 MIT（含 runtime exception）且部分数学例程为 Apache 2.0，但仓库元数据许可证为“未声明”，采用前应核对 LICENSE。项目创建时间较新，生产成熟度与安全审计 README 未说明，且安装方式为 curl | bash。
- 链接：[仓库](https://github.com/rysana-os/ftlc) · [最新 Release](https://github.com/rysana-os/ftlc/releases/tag/0.4.28) · [Homepage](https://rysana.com/ftlc)

### 4. HeyPuter/everything

以 monorepo 重建多类专有软件的开源应用集合，可在线试用并参与开发。

- 指标：⭐ 14,330 · 📈 今日 +1,465 · 🍴 1,465 · JavaScript · MIT · 创建于 2026-10-14
- 上榜理由：GitHub Trending 今日 +1,465 Stars
- 适合谁：适合想试用开源替代品或参与开发的开发者，不适合需要成熟企业级功能与长期支持承诺的团队。
- 留意：采用前需确认 Node.js 22.12+ 环境；README 未说明测试覆盖、发布节奏和生产部署方案，具体应用的完整度与维护状态需逐项验证。
- 链接：[仓库](https://github.com/HeyPuter/everything)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [fursonek/smooth](https://github.com/fursonek/smooth) | 8,610 | 近 24h +2,506 | 2026-12-27 |
| [anomalyco/blood](https://github.com/anomalyco/blood) | 16,212 | 近 24h +2,584 | 2026-12-24 |
| [anomalyco/bloodshot](https://github.com/anomalyco/bloodshot) | 4,496 | 近 24h +1,684 | 2026-12-27 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 45,369 | 近 24h +889 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 216,967 | 近 24h +1,772 | 2026-12-17 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

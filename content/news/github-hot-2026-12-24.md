---
title: "GitHub 热点 2026-12-24｜crypto-notes：公开密码学研究草稿与工作思路，适合追踪早期想法。"
date: "2026-12-24T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Lean"]
categories: ["日报"]
summary: "今日主推 anthropics/crypto-notes（近 24h +1,401 Stars），速览 4 个：blood、reverse-api-engineer、agentic-awesome-skills 等。"
---

> 今日主推 anthropics/crypto-notes（近 24h +1,401 Stars），速览 4 个：blood、reverse-api-engineer、agentic-awesome-skills 等。

## 今日主推：[anthropics/crypto-notes](https://github.com/anthropics/crypto-notes)

> 公开密码学研究草稿与工作思路，适合追踪早期想法。

⭐ 1,811 · 📈 近 24h +1,401 · 🍴 472 · Lean · CC0-1.0 · 创建于 2026-12-04

**为什么是今天**

- 近 24 小时 +1,401 Stars
- 创建 20 天的新项目
- 来自重点官方组织

**它解决什么问题**

分享密码学研究中未打磨的笔记和阶段性想法，以促进讨论，而非提供成品软件或正式文档。

**和同类相比**

内容以“rough notes and working ideas”为主，并明确说明不接受 Pull requests 和 issues；与维护中的代码仓库或正式论文不同。

**适合谁**

适合密码学研究者或希望了解早期研究思路的开发者，不适合寻找生产可用代码、稳定文档或社区支持的人。

**最短上手**

```bash
README 未提供安装或运行命令。
直接阅读仓库中的密码学笔记。
```

**采用前留意**

内容按“as is”提供且不作任何担保，属于未打磨的工作笔记；第三方材料保留其自身许可证，采用前需单独确认。

链接：[仓库](https://github.com/anthropics/crypto-notes)

---

## 速览

### 1. anomalyco/blood

Blood：编译到原生与 Wasm 的系统语言，增量检查快、所有权安全、内置测试

- 指标：⭐ 7,214 · 📈 近 24h +946 · 🍴 216 · C · MIT · 创建于 2026-12-12
- 上榜理由：近 24 小时 +946 Stars；近 7 天 +4,955 Stars；创建 11 天的新项目；近 7 天发布 v0.0.21
- 适合谁：适合想试验新语言、做原型或研究编译期服务注入与所有权模型的开发者；不适合生产项目、依赖稳定 API 或需要经审计密码学/TLS 的团队。
- 留意：项目处于 early pre-alpha，1.0 前不保证向后兼容，且 README 明确提示所有权检查存在已知缺口、密码学与 TLS 未经审计，请勿用于生产。平台与工具链门槛较高（Linux 需 glibc 2.27+、Clang 16+ 及 Haswell/Zen 以上 CPU，Windows 为实验性支持），代码为 MIT 许可。
- 链接：[仓库](https://github.com/anomalyco/blood) · [最新 Release](https://github.com/anomalyco/blood/releases/tag/v0.0.21) · [Homepage](https://blood-lang.org)

### 2. kalil0321/reverse-api-engineer

抓包网站流量，用 AI 生成多语言类型化 API 客户端

- 指标：⭐ 8,524 · 📈 今日 +851 · 🍴 849 · Python · MIT · 创建于 2025-12-23
- 上榜理由：GitHub Trending 今日 +851 Stars；近 7 天发布 v0.19.0
- 适合谁：适合需要从网站实际网络请求快速生成多语言 API 客户端的开发者，以及希望用 Claude Code、Codex、Cursor、OpenCode 等 agent 驱动流程的人；不适合无法配置 Node.js/Chrome 或模型 SDK、且需要成熟稳定工具链的团队。
- 留意：项目创建于 2025-12-23，仍较新，README 未说明稳定性、安全审计或接口变更策略。默认 chrome-mcp 模式要求 Node.js 20.19+ 与 Chrome 146+（headed 运行需人工确认连接），且不保存 HAR，无法用 engineer <run_id> 重新生成；cryptography 也不支持 Intel macOS 或 32 位 Windows。
- 链接：[仓库](https://github.com/kalil0321/reverse-api-engineer) · [最新 Release](https://github.com/kalil0321/reverse-api-engineer/releases/tag/v0.19.0) · [Homepage](https://reverseapi.dev)

### 3. sickn33/agentic-awesome-skills

3,925+ 个可安装 AI agent skill 库，含 AAS Core

- 指标：⭐ 54,680 · 📈 今日 +539 · 🍴 7,815 · Python · MIT · 创建于 2026-01-15
- 上榜理由：GitHub Trending 今日 +539 Stars；近 4 天 +2,557 Stars；近 7 天发布 v23.2.0
- 适合谁：适合使用上述 AI 编程工具、希望复用现成 skill 的开发者或团队；不适合需要 README 未说明的企业级审计与支持保障的用户。
- 留意：License 为 MIT，但 README 未说明各 skill 的独立许可证、安全审计与维护状态；仓库创建时间较近且技能数量大，采用前需自行筛选核验。
- 再次上榜：2026-12-21 推荐过，发布新版本 v23.2.0
- 链接：[仓库](https://github.com/sickn33/agentic-awesome-skills) · [最新 Release](https://github.com/sickn33/agentic-awesome-skills/releases/tag/v23.2.0) · [Homepage](https://aaskills.tech/)

### 4. Graphify-Labs/graphify

把代码库转成可查询知识图谱的 AI 编程助手 skill，边可解释。

- 指标：⭐ 164,363 · 📈 近 24h +369 · 🍴 15,883 · Python · Apache-2.0 · 创建于 2026-04-03
- 上榜理由：近 24 小时 +369 Stars；近 7 天 +2,600 Stars；近 7 天发布 v0.9.132
- 适合谁：适合需要跨会话代码上下文和依赖追踪的 AI 编程助手用户及工程团队；不适合只做简单全文搜索或要求全流程完全离线的场景。
- 留意：Apache-2.0 许可；项目创建时间较新（2026-04-03），README 未说明生产成熟度与长期维护承诺，采用前需评估稳定性。文档、PDF、图像和视频的语义处理依赖助手模型或 API key，可能带来额外成本或数据外发；代码解析本身为本地执行且不使用 LLM。
- 链接：[仓库](https://github.com/Graphify-Labs/graphify) · [最新 Release](https://github.com/Graphify-Labs/graphify/releases/tag/v0.9.132) · [Homepage](graphify.com)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 41,561 | 近 24h +1,418 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 207,675 | 近 24h +2,876 | 2026-12-17 |
| [NVIDIA/NOCA](https://github.com/NVIDIA/NOCA) | 11,090 | 今日 +2,976 | 2026-12-23 |
| [LewisOrton/tailremote](https://github.com/LewisOrton/tailremote) | 15,010 | 近 24h +1,518 | 2026-12-16 |
| [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | 11,553 | 今日 +1,287 | 2026-12-19 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

---
title: "GitHub 热点 2026-12-22｜OpenHack：本地 AI 安全扫描器，支持源码审计与授权 Web 渗透测试，值得关注。"
date: "2026-12-22T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "TypeScript"]
categories: ["日报"]
summary: "今日主推 openhackai/OpenHack（今日 +1,189 Stars），速览 4 个：GNM、pretrain-index、explainer-video 等。"
---

> 今日主推 openhackai/OpenHack（今日 +1,189 Stars），速览 4 个：GNM、pretrain-index、explainer-video 等。

## 今日主推：[openhackai/OpenHack](https://github.com/openhackai/OpenHack)

> 本地 AI 安全扫描器，支持源码审计与授权 Web 渗透测试，值得关注。

⭐ 4,020 · 📈 今日 +1,189 · 🍴 659 · TypeScript · AGPL-3.0 · 创建于 2026-05-23

**为什么是今天**

- GitHub Trending 今日 +1,189 Stars
- 近 7 天发布 v2.1.1

**它解决什么问题**

它解决源码安全审查和已授权 Web 应用渗透测试的问题：对代码库做聚焦审查并挑战候选发现，对运行中的应用在 Docker 沙箱中从外部测试、复现并生成 PoC。

**和同类相比**

README 未给出与同类方案的直接对比；其特点是扫描历史与发现保存在本地、无需账号，可接入多种 AI provider，并由独立 agent 复现发现、编写并运行 PoC。

**适合谁**

适合需要本地源码审计或获授权 Web 渗透测试的安全工程师与开发者；不适合无法获得测试授权、需要 Windows 原生安装，或想用 Codex/Claude Code 订阅跑 pentest 的用户。

**最短上手**

```bash
curl -fsSL https://install.openhack.com | sh
export PATH="$HOME/.local/bin:$PATH"
openhack
```

**采用前留意**

采用前需评估 AGPL-3.0 的许可证合规；扫描依赖外部 AI provider，源码片段或请求会发送给所选 provider，可能产生 API 费用，且 pentest 需要 Docker、Windows 下载暂未提供。

官方描述：The #1 Open Source Pentest Harness

Topics：`agents` `ai` `cybersecurity` `hacking` `llm` `pentest` `sast` `security`

链接：[仓库](https://github.com/openhackai/OpenHack) · [最新 Release](https://github.com/openhackai/OpenHack/releases/tag/v2.1.1) · [Homepage](https://openhack.com)

---

## 速览

### 1. google/GNM

开源参数化人体模型生态，含头部/身体模型与单目预测栈，Apache-2.0 许可。

- 指标：⭐ 6,507 · 📈 今日 +1,826 · 🍴 580 · Python · Apache-2.0 · 创建于 2026-03-23
- 上榜理由：GitHub Trending 今日 +1,826 Stars；近 2 天 +3,622 Stars
- 适合谁：适合从事 3D 人体建模、计算机视觉/图形学或生成式 AI 的研究者与开发者；不适合需要成熟稳定全身体模型或生产级感知栈的团队。
- 留意：Apache-2.0 许可允许商用，但项目较新，GNM Body 仅为 preview、GNM Prediction 为首个发布；Prediction 渲染依赖 LLVM，视频示例需 ffmpeg，且要求 Python 3.12+。
- 链接：[仓库](https://github.com/google/GNM) · [Homepage](https://google.github.io/GNM/)

### 2. Sudhendra/pretrain-index

面向基础模型预训练的知识库与轻量图谱，Agent 可直接查询。

- 指标：⭐ 1,631 · 📈 日均 +816 · 🍴 441 · TypeScript · 创建于 2026-12-20
- 上榜理由：创建以来日均 +816 Stars；创建仅 2 天的新项目；近 7 天发布 v0.5.1
- 适合谁：适合预训练研究/工程人员及构建 Agent 的开发者；不适合要求明确许可证或成熟稳定维护承诺的团队。
- 留意：License 未声明，复用或分发前需确认授权；README 自述 v0.1 语料由 AI 辅助整理，可能存在错误或过时结论，需自行核验引用。运行依赖 Node.js 22.12+，verify:sources 需联网访问 arXiv/DOI。
- 链接：[仓库](https://github.com/Sudhendra/pretrain-index) · [最新 Release](https://github.com/Sudhendra/pretrain-index/releases/tag/v0.5.1) · [Homepage](https://pretrain-index.pages.dev)

### 3. doorlessai/explainer-video

用 Three.js/Canvas 复刻 100+ YouTube 风格视频

- 指标：⭐ 5,050 · 📈 近 24h +668 · 🍴 804 · HTML · MIT · 创建于 2026-12-06
- 上榜理由：近 24 小时 +668 Stars；创建 15 天的新项目
- 适合谁：适合使用 Claude Code、Codex、Google Antigravity 或 Cursor 制作程序化解说视频的开发者；不适合需要 README 未说明能力或不愿本地渲染的用户。
- 留意：许可证为 MIT；README 未说明本地渲染的依赖、硬件要求和维护状态，采用前需自行验证。项目创建于 2026-12-06，成熟度需结合后续提交评估。
- 链接：[仓库](https://github.com/doorlessai/explainer-video) · [Homepage](https://doorlessai.github.io/explainer-video/)

### 4. 1jehuang/jcode

Rust 终端编码 agent，多会话共享后台进程，主打低内存与并行协作。

- 指标：⭐ 23,411 · 📈 今日 +454 · 🍴 2,757 · Rust · MIT · 创建于 2026-01-05
- 上榜理由：GitHub Trending 今日 +454 Stars；近 7 天发布 v1.11.7
- 适合谁：适合在终端中重度使用 coding agent、需要并行多会话协作的开发者；不适合偏好图形化 IDE 或不愿使用终端安装脚本的用户。
- 留意：MIT 许可证；项目创建于 2026-01-05，仍较新，README 未说明安全审计或长期维护承诺。安装通过 curl | bash 或 PowerShell 脚本执行，且使用模型涉及 OpenAI API key 或 ChatGPT/Codex 登录，费用 README 未说明。
- 链接：[仓库](https://github.com/1jehuang/jcode) · [最新 Release](https://github.com/1jehuang/jcode/releases/tag/v1.11.7) · [Homepage](https://jcode.sh)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [the-shop/mitnc](https://github.com/the-shop/mitnc) | 19,391 | 近 24h +7,527 | 2026-12-21 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 38,457 | 近 24h +2,429 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 201,920 | 近 24h +3,159 | 2026-12-17 |
| [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | 8,738 | 今日 +1,919 | 2026-12-19 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 35,237 | 近 24h +1,217 | 2026-12-08 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

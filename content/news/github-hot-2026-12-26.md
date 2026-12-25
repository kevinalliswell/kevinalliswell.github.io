---
title: "GitHub 热点 2026-12-26｜alma：跨平台 AI agent 聊天客户端，桌面和手机均可查看回复"
date: "2026-12-26T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Go"]
categories: ["日报"]
summary: "今日主推 yetone/alma（近 24h +4,014 Stars），速览 4 个：smooth、Horizon、ECC 等。"
---

> 今日主推 yetone/alma（近 24h +4,014 Stars），速览 4 个：smooth、Horizon、ECC 等。

## 今日主推：[yetone/alma](https://github.com/yetone/alma)

> 跨平台 AI agent 聊天客户端，桌面和手机均可查看回复

⭐ 4,775 · 📈 近 24h +4,014 · 🍴 783 · Go · MIT · 创建于 2026-12-24

**为什么是今天**

- 近 24 小时 +4,014 Stars
- 创建仅 1 天的新项目

**它解决什么问题**

多个 Claude Code、Codex、pi 等 agent 并行时，用户需要频繁切换窗口才能判断谁在等待输入，也无法方便地在手机上处理。Alma 把它们呈现为聊天线程，标出需要用户介入的 agent，并支持从桌面或手机回复。

**和同类相比**

README 未给出与同类方案的直接对比。其特点是同时提供 herdr 的 GUI 客户端和自带 agent，后者包含多家模型提供商、skills、MCP、内置浏览器与本地记忆。

**适合谁**

适合同时使用多个 coding agent、希望在桌面与手机之间接收提醒并回复的开发者；只想要轻量 CLI、不打算用 GUI 或移动端配套的人则不太适合。

**最短上手**

```bash
从 alma.now/#download 安装，或准备 Go、Node.js 22+、pnpm 10 后运行：
pnpm install
pnpm build:server
cd desktop-native && go run .
```

**采用前留意**

MIT 许可较宽松，但捆绑的第三方代码保留各自许可证，采用前需核对 THIRD_PARTY_NOTICES.md 及 vendored 目录中的 LICENSE。项目横跨 Go、Node.js 和原生移动端，server-go 对未移植模块仍以子进程运行 Node 服务，构建和排障依赖链较长；README 未说明版本成熟度或稳定性承诺。

官方描述：AI agent harness and the GUI client for herdr on macOS, Windows, Linux, iPhone and Android

链接：[仓库](https://github.com/yetone/alma) · [Homepage](https://alma.now)

---

## 速览

### 1. fursonek/smooth

原生 Rust Windows 11 桌面外壳，合一任务栏与开始菜单。

- 指标：⭐ 2,561 · 📈 日均 +2,561 · 🍴 223 · Rust · GPL-3.0 · 创建于 2026-12-25
- 上榜理由：创建以来日均 +2,561 Stars；创建仅 1 天的新项目；近 7 天发布 v0.5.0
- 适合谁：适合想深度定制 Windows 11 桌面、能接受早期版本并愿意处理兼容问题的人；不适合追求稳定生产环境或使用非 x64 设备的用户。
- 留意：项目处于 0.5 early，README 称目前只在 Windows 11 build 26300 的一个构建上运行过，且 exe 未签名，首次运行可能触发 Windows 警告；许可证为 GPL-3.0，集成前需评估合规要求。
- 链接：[仓库](https://github.com/fursonek/smooth) · [最新 Release](https://github.com/fursonek/smooth/releases/tag/v0.5.0)

### 2. Thysrael/Horizon

AI 新闻雷达，生成中英文每日简报

- 指标：⭐ 17,966 · 📈 今日 +1,026 · 🍴 2,550 · Python · MIT · 创建于 2026-02-20
- 上榜理由：GitHub Trending 今日 +1,026 Stars；近 7 天发布 v2.0.0
- 适合谁：适合想自建中英文 AI 新闻简报的个人开发者；不适合希望开箱即用、无需自行配置 LLM 的用户。
- 留意：采用前需核实部署与配置细节：提供的 README 片段未包含安装/运行命令；项目创建于 2026-02-20，成熟度和维护情况需评估；接入 LLM 可能产生 API 费用，README 未说明成本。
- 链接：[仓库](https://github.com/Thysrael/Horizon) · [最新 Release](https://github.com/Thysrael/Horizon/releases/tag/v2.0.0) · [Homepage](https://www.horizon1123.top)

### 3. affaan-m/ECC

面向 Claude Code、Codex、Cursor 等 agent harness（智能体运行框架）的技能、instincts、记忆与安全能力增强系统

- 指标：⭐ 328,894 · 📈 近 24h +807 · 🍴 47,933 · JavaScript · MIT · 创建于 2026-01-18
- 上榜理由：近 24 小时 +807 Stars；近 7 天 +4,189 Stars
- 适合谁：适合已在用 Claude Code 等 agent harness、希望增强技能与安全能力的开发者；不适合不愿承担单维护者项目风险，或尚不使用这些 agent 工具的人。
- 留意：README 自述由单一维护者维护，仓库创建于 2026-01-18，成熟度仍待观察；README 明确警告第三方镜像和重传版本可能包含恶意软件，因此不要使用非官方渠道。另外，私有仓库的 ECC Pro 需要按 $19/seat/mo 付费。
- 链接：[仓库](https://github.com/affaan-m/ECC) · [最新 Release](https://github.com/affaan-m/ECC/releases/tag/v2.2.3) · [Homepage](https://ecc.tools)

### 4. alibaba/open-code-review

阿里开源的混合架构 AI 代码审查 CLI，兼顾覆盖与定位精度。

- 指标：⭐ 61,249 · 📈 今日 +455 · 🍴 4,735 · Go · Apache-2.0 · 创建于 2026-05-18
- 上榜理由：GitHub Trending 今日 +455 Stars；近 3 天 +1,283 Stars；近 7 天发布 v1.15.2
- 适合谁：适合希望把 AI 代码审查接入开发或 CI 流程的团队；不适合不能配置 LLM 端点或只需要传统 lint 的用户。
- 留意：Apache-2.0 许可较宽松；但项目创建于 2026-05，README 未说明模型费用、数据合规和 CI 部署细节，接入第三方 LLM 前需评估代码外发与成本。
- 链接：[仓库](https://github.com/alibaba/open-code-review) · [最新 Release](https://github.com/alibaba/open-code-review/releases/tag/v1.15.2) · [Homepage](https://open-codereview.ai)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go) | 77,546 | 今日 +2,386 | 2026-12-21 |
| [stablyai/orca](https://github.com/stablyai/orca) | 213,292 | 近 24h +2,627 | 2026-12-17 |
| [anomalyco/blood](https://github.com/anomalyco/blood) | 11,536 | 近 24h +1,933 | 2026-12-24 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 43,618 | 近 24h +957 | 2026-12-18 |
| [kalil0321/reverse-api-engineer](https://github.com/kalil0321/reverse-api-engineer) | 11,441 | 今日 +1,522 | 2026-12-24 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

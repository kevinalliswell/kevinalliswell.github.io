---
title: "GitHub 热点 2026-12-29｜LiteloaderCC：非官方 Claude Desktop 插件框架，内置设备检查项查看与遥测…"
date: "2026-12-29T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "JavaScript"]
categories: ["日报"]
summary: "今日主推 LiteLoaderCC/LiteloaderCC（近 24h +1,504 Stars），速览 4 个：sculta、canada-one、MinerU 等。"
---

> 今日主推 LiteLoaderCC/LiteloaderCC（近 24h +1,504 Stars），速览 4 个：sculta、canada-one、MinerU 等。

## 今日主推：[LiteLoaderCC/LiteloaderCC](https://github.com/LiteLoaderCC/LiteloaderCC)

> 非官方 Claude Desktop 插件框架，内置设备检查项查看与遥测开关。

⭐ 2,438 · 📈 近 24h +1,504 · 🍴 266 · JavaScript · 创建于 2026-12-23

**为什么是今天**

- 近 24 小时 +1,504 Stars
- 创建仅 5 天的新项目
- 近 7 天发布 v1.3.2

**它解决什么问题**

给 Claude Desktop 提供插件加载与管理的框架，并可查看本机设备检查项原始值、默认关闭 Claude Code 的遥测设置。README 也说明新版 Claude 已移除 umber-finch，单纯为反检测而安装的意义已不大。

**和同类相比**

README 未与同类方案作对比。其特点是提供独立安装器注入、插件宿主和内置 Anti Check，另有 Network Inspector、DevTools 等插件；插件拥有主进程权限。

**适合谁**

适合想审计本机检查项、管理 Claude Desktop 插件或研究其网络行为的用户；不适合期待防封保证或不愿修改本地应用文件的人。

**最短上手**

```bash
下载最新版：https://github.com/LiteLoaderCC/LiteloaderCC/releases/latest
打开 Claude 登录页，点「设置 LiteLoaderCC 插件」
已登录则在 Claude 设置里找「LiteLoaderCC」
首次启动会自动关闭 Claude Code 遥测
```

**采用前留意**

README 声明这是非官方项目，安装器会修改本地应用文件，Windows 版未签名、macOS 版为临时签名且未经公证、Linux 版未签名；插件拥有主进程权限，修改上报可能违反服务条款且不承诺防封。仓库元数据 License 未声明，README 标注 AGPL-3.0 + No-Claude Addendum，并说明部分 Claude 代码片段版权归 Anthropic。

官方描述：轻量简洁的Claude Code桌面端插件框架，内置反检测插件。Fuck Claude! (╬▔皿▔)╯

Topics：`anthropic` `anthropic-claude` `claude` `claude-code` `network` `network-analysis` `network-security` `reverse-enginnering`

链接：[仓库](https://github.com/LiteLoaderCC/LiteloaderCC) · [最新 Release](https://github.com/LiteLoaderCC/LiteloaderCC/releases/tag/v1.3.2) · [Homepage](https://liteloadercc.github.io/LiteloaderCC/)

---

## 速览

### 1. wrong-nebula/sculta

面向 AI agent 的纯 Rust 轻量 3D 建模引擎，免 Blender 与 GPU。

- 指标：⭐ 41,181 · 📈 近 24h +845 · 🍴 3,149 · Rust · MIT · 创建于 2026-12-03
- 上榜理由：近 24 小时 +845 Stars；近 7 天 +5,944 Stars；创建 26 天的新项目；近 7 天发布 v0.6.0
- 适合谁：适合想让 LLM/agent 通过 CLI、MCP 或 JavaScript 生成和校验 3D 模型的开发者；不适合需要开箱即用读取 STEP 或直接写出 .blend 的用户。
- 留意：采用前需注意项目较新，README 中的 95.5% 等成绩来自早期版本测试，且仓库关闭 PR、由维护者单向修改。此外，读取 STEP 需从源码构建 sculta-cad，写出 .fbx/.blend 依赖 Blender；安装脚本与 npm 包应从 README 指定的官方来源获取。
- 再次上榜：2026-12-25 推荐过，发布新版本 v0.6.0
- 链接：[仓库](https://github.com/wrong-nebula/sculta) · [最新 Release](https://github.com/wrong-nebula/sculta/releases/tag/v0.6.0)

### 2. canaone-ca/canada-one

面向加拿大新移民的双语生活指南与九个迷你应用，可离线试用。

- 指标：⭐ 1,960 · 📈 近 24h +929 · 🍴 4 · JavaScript · CC-BY-4.0 · 创建于 2026-12-24
- 上榜理由：近 24 小时 +929 Stars；创建仅 4 天的新项目；近 7 天发布 v1.2.0
- 适合谁：适合计划移居或刚落地加拿大的人、需要俄语信息的长期居民，以及帮助亲友或客户办理事务的人；不适合想直接获取网站源码或通过 GitHub 提交问题的人。
- 留意：仓库仅包含指南和演示应用，网站源码不在其中，且不通过 GitHub 受理问题；演示使用示例数据，部分内容仅俄文。指南为 CC BY 4.0、应用为 MIT，复用需遵守署名与商标说明。
- 链接：[仓库](https://github.com/canaone-ca/canada-one) · [最新 Release](https://github.com/canaone-ca/canada-one/releases/tag/v1.2.0) · [Homepage](https://canaone.ca/demo/)

### 3. opendatalab/MinerU

复杂文档转 LLM 可用 Markdown/JSON，支持 OCR 与引用

- 指标：⭐ 88,264 · 📈 今日 +1,076 · 🍴 7,160 · Python · 创建于 2024-02-29
- 上榜理由：GitHub Trending 今日 +1,076 Stars；近 2 天 +2,003 Stars；近 7 天发布 mineru-4.5.6-released
- 适合谁：适合需要把 PDF、Office 文档或扫描件接入 RAG、LLM 或 Agent 工作流的开发者；不适合仅需简单文本提取或无法接受许可证未声明风险的团队。
- 留意：仓库未声明许可证，商用或再分发前需确认授权；项目创建于 2024 年，尽管 Stars 很高，长期维护与版本稳定性仍需评估。
- 链接：[仓库](https://github.com/opendatalab/MinerU) · [最新 Release](https://github.com/opendatalab/MinerU/releases/tag/mineru-4.5.6-released) · [Homepage](https://opendatalab.github.io/MinerU/)

### 4. thisnick/agent-wechat

无需官方微信的开源客户端，支持桌面、CLI、API 与 AI agent 接入

- 指标：⭐ 3,441 · 📈 今日 +873 · 🍴 1,553 · Rust · MIT · 创建于 2026-02-01
- 上榜理由：GitHub Trending 今日 +873 Stars；近 7 天发布 v4.18.0
- 适合谁：适合需要把微信接入脚本、HTTP API 或 AI agent 的开发者与团队；不适合只需要普通聊天客户端、或依赖付费表情包等未支持功能的用户。
- 留意：采用前需注意：项目创建于 2026-02-01，成熟度需自行评估；使用官方 Linux profile 时需关闭官方客户端且单写者读写，语音/视频依赖 FFmpeg，付费表情包不支持且 OpenClaw 通话仅支持语音。
- 链接：[仓库](https://github.com/thisnick/agent-wechat) · [最新 Release](https://github.com/thisnick/agent-wechat/releases/tag/v4.18.0) · [Homepage](https://thisnick.github.io/agent-wechat/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [anomalyco/blood](https://github.com/anomalyco/blood) | 19,900 | 近 24h +3,688 | 2026-12-24 |
| [stablyai/orca](https://github.com/stablyai/orca) | 219,902 | 近 24h +2,935 | 2026-12-17 |
| [fursonek/smooth](https://github.com/fursonek/smooth) | 10,585 | 近 24h +1,975 | 2026-12-27 |
| [0x0funky/agent-sprite-forge](https://github.com/0x0funky/agent-sprite-forge) | 10,648 | 今日 +1,490 | 2026-12-27 |
| [Panniantong/Agent-Reach](https://github.com/Panniantong/Agent-Reach) | 128,564 | 今日 +2,228 | 2026-12-28 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

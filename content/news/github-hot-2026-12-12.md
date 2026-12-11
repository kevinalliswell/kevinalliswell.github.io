---
title: "GitHub 热点 2026-12-12｜all-uncensored-ai：一条命令检测硬件、选装调优 Ollama uncensored 模型，离…"
date: "2026-12-12T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 51bodila/all-uncensored-ai（近 24h +4,157 Stars），速览 4 个：vodka、tear、ai-money-maker-handbook 等。"
---

> 今日主推 51bodila/all-uncensored-ai（近 24h +4,157 Stars），速览 4 个：vodka、tear、ai-money-maker-handbook 等。

## 今日主推：[51bodila/all-uncensored-ai](https://github.com/51bodila/all-uncensored-ai)

> 一条命令检测硬件、选装调优 Ollama uncensored 模型，离线私有。

⭐ 4,881 · 📈 近 24h +4,157 · 🍴 480 · Python · MIT · 创建于 2026-12-11

**为什么是今天**

- 近 24 小时 +4,157 Stars
- 创建仅 1 天的新项目

**它解决什么问题**

解决用户自行比较上百个本地模型与量化版本、匹配 VRAM，以及 Ollama 默认 4K 上下文导致长对话遗忘的问题。

**和同类相比**

README 对比表称其按 UGI/NatInt 排序，并排展示 uncensored 与原版模型，按空闲内存设置 8K–64K 上下文，并提供 20 题拒绝测试；Ollama 单独使用需自己选模型且默认 4K。

**适合谁**

适合想在 Windows/macOS/Linux 或手机上本地离线运行 uncensored 模型、能接受终端或按文档操作的开发者；不适合不愿用终端/按文档配置，或依赖已测量 Mac/Linux/手机性能数据的人。

**最短上手**

```bash
macOS/Linux:
curl -fsSL https://raw.githubusercontent.com/51bodila/all-uncensored-ai/main/install.sh | bash
Windows PowerShell:
irm https://raw.githubusercontent.com/51bodila/all-uncensored-ai/main/install.ps1 | iex
```

**采用前留意**

项目为 MIT，但 README 仅实测 RTX 3060 12 GB + Windows 11，Mac、Linux 和手机尚未测量，模型许可也未说明；安装脚本通过 curl | bash 或 irm | iex 执行远程脚本，并会安装 Ollama/Python、下载模型，采用前应审查脚本与模型许可。

官方描述：Your own uncensored AI on your computer or phone. One command checks your device, picks the best ranked model, installs and tunes it in Ollama. Free, offline, private.

Topics：`abliterated` `cli` `gguf` `llm` `local-ai` `local-llm` `offline-ai` `ollama`

链接：[仓库](https://github.com/51bodila/all-uncensored-ai) · [Homepage](https://0xcodila.com/uncensored-ai/)

---

## 速览

### 1. skuza-oss/vodka

Xbox Series 游戏的 Windows D3D12 兼容层，主打高帧率。

- 指标：⭐ 3,351 · 📈 近 24h +2,211 · 🍴 318 · HLSL · GPL-3.0 · 创建于 2026-12-07
- 上榜理由：近 24 小时 +2,211 Stars；创建仅 5 天的新项目；近 7 天发布 v0.5.5
- 适合谁：适合有 NVIDIA RTX 显卡、自备 Xbox Series 游戏副本并希望简化配置的 Windows 玩家；不适合 AMD/Intel 显卡用户或没有游戏副本的人。
- 留意：GPL-3.0 项目，分发或修改需遵守许可证条款；仅支持 NVIDIA RTX，AMD/Intel 不在支持范围，且 README 未说明长期维护承诺。mods 拥有完整 PC 访问权限，只应加载可信来源。
- 链接：[仓库](https://github.com/skuza-oss/vodka) · [最新 Release](https://github.com/skuza-oss/vodka/releases/tag/v0.5.5)

### 2. anomalyco/tear

用确定性模拟与基于模型的测试，在真实应用里找并发和协议 bug

- 指标：⭐ 1,485 · 📈 日均 +1,485 · 🍴 36 · TypeScript · MIT · 创建于 2026-12-11
- 上榜理由：创建以来日均 +1,485 Stars；创建仅 1 天的新项目；近 7 天发布 v0.3.1
- 适合谁：适合需要验证并发逻辑、分布式协议或多端状态一致性的团队；不适合只做简单单元测试、或不愿为被测系统编写模型的轻量项目。
- 留意：MIT 许可，采用门槛低；但项目较新（仓库创建于 2026-12-10），Kotlin host 尚未发布、需要本地 source checkout，iOS 真机的反向隧道 README 也标明没有经过测试的命令，API 可能仍会变动。
- 链接：[仓库](https://github.com/anomalyco/tear) · [最新 Release](https://github.com/anomalyco/tear/releases/tag/v0.3.1)

### 3. XiaomingX/ai-money-maker-handbook

AI副业赚钱案例与思路合集，覆盖技术、自媒体与内容变现，可快速扫方向。

- 指标：⭐ 12,092 · 📈 今日 +1,312 · 🍴 1,134 · CSS · Apache-2.0 · 创建于 2024-11-12
- 上榜理由：GitHub Trending 今日 +1,312 Stars；近 2 天 +2,439 Stars
- 适合谁：适合想快速了解AI副业方向、需要案例清单的中文开发者和独立开发者；不适合期待开箱即用工具或系统课程的人。
- 留意：项目以内容合集为主，README 未说明案例可验证性、更新频率与维护机制；采用前需自行判断副业项目的合规与平台政策风险。许可证为 Apache-2.0。
- 链接：[仓库](https://github.com/XiaomingX/ai-money-maker-handbook) · [Homepage](https://mp.jobleap4u.com/)

### 4. mksglu/context-mode

把工具输出移出 agent 上下文窗口的本地插件，省 token 且零遥测

- 指标：⭐ 36,736 · 📈 今日 +469 · 🍴 2,487 · JavaScript · 创建于 2026-02-23
- 上榜理由：GitHub Trending 今日 +469 Stars；近 2 天 +1,370 Stars；近 7 天发布 v2.2.14
- 适合谁：适合经常使用 Claude Code、Codex、Gemini CLI 等 CLI agent，且上下文经常被工具输出占满的开发者；不适合无法安装 Node 24 和本地 hook，或需要托管式跨会话记忆的人。
- 留意：仓库元数据未声明 License，README 标注 ELv2，属于 source-available 而非 OSI 开源，商用或再分发前需自行确认条款；运行要求 Node 24.15.0+，Windows 需 Git for Windows，且 README 中 agent 数量与 MCP 工具数的表述不完全一致，涉及 10 个或 11 个 agent、9 个 MCP tools。
- 链接：[仓库](https://github.com/mksglu/context-mode) · [最新 Release](https://github.com/mksglu/context-mode/releases/tag/v2.2.14) · [Homepage](https://contextmode.ai)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [tiann/iDroid](https://github.com/tiann/iDroid) | 7,973 | 近 24h +3,289 | 2026-12-11 |
| [langbot-app/LangBot](https://github.com/langbot-app/LangBot) | 22,995 | 今日 +1,555 | 2026-12-11 |
| [stablyai/orca](https://github.com/stablyai/orca) | 175,687 | 近 24h +3,101 | 2026-11-16 |
| [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go) | 46,800 | 近 24h +1,978 | 2026-11-15 |
| [Misakago/langcore-live2d-studio](https://github.com/Misakago/langcore-live2d-studio) | 2,614 | 近 24h +1,022 | 2026-12-11 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

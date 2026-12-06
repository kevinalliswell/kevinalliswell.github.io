---
title: "GitHub 热点 2026-12-07｜blender-ai-mcp-addon：Blender 的 AI 助手与 MCP 服务器，内置可视化聊天和 21…"
date: "2026-12-07T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报"]
categories: ["日报"]
summary: "今日主推 okimesem1983/blender-ai-mcp-addon（近 24h +668 Stars），速览 4 个：icm-architect、Strata、freebie-radar 等。"
---

> 今日主推 okimesem1983/blender-ai-mcp-addon（近 24h +668 Stars），速览 4 个：icm-architect、Strata、freebie-radar 等。

## 今日主推：[okimesem1983/blender-ai-mcp-addon](https://github.com/okimesem1983/blender-ai-mcp-addon)

> Blender 的 AI 助手与 MCP 服务器，内置可视化聊天和 21 个场景工具。

⭐ 1,574 · 📈 近 24h +668 · 🍴 4 · Unknown · MIT · 创建于 2026-12-04

**为什么是今天**

- 近 24 小时 +668 Stars
- 创建仅 2 天的新项目
- 近 7 天发布 v1.0.0

**它解决什么问题**

它解决在 Blender 内借助 AI 检查场景、创建和编辑对象、设置材质、搜索资产并执行多步工作流的问题。

**和同类相比**

README 未说明与同类方案的直接对比；其特点是内置 MCP server、21 个场景工具，并支持单助手或 manager/worker/reviewer 团队链。

**适合谁**

适合希望用 AI 加速 Blender 场景迭代的艺术家、技术美术和开发者；不适合无法使用 Windows x64 发布包、Blender 4.2+ 或不愿配置 AI 服务连接的人。

**最短上手**

```bash
下载 mcp-for-blender-pro.zip
Blender → Preferences → Get Extensions → Install from Disk
启用 mcp-for-blender-pro，打开 3D Viewport → N → MCP Pro
选择 provider、填写连接信息并选择模型
```

**采用前留意**

项目版本为 1.0.0，发布包面向 Windows x64 与 Blender 4.2+；Python 工具校验并非安全沙箱，外部 MCP 客户端自行管理审批策略，采用前需评估代码执行和凭据存储风险。

官方描述：AI assistant and MCP server for Blender: visual chat, scene tools, multi-agent workflows. Works with ChatGPT/GPT, Claude, Gemini, Ollama, OpenCode. Blender AI addon, copilot for 3D, bpy Python scripting, MCP integration.

Topics：`ai-agents` `ai-assistant` `blender` `blender-addon` `blender-ai` `blender-automation` `blender-mcp` `blender-plugin`

链接：[仓库](https://github.com/okimesem1983/blender-ai-mcp-addon) · [最新 Release](https://github.com/okimesem1983/blender-ai-mcp-addon/releases/tag/v1.0.0)

---

## 速览

### 1. RinDig/icm-architect

把流程设计成编号文件夹结构的 Agent skill，让上下文可读可查

- 指标：⭐ 7,214 · 📈 今日 +2,810 · 🍴 633 · Python · MIT · 创建于 2026-07-18
- 上榜理由：GitHub Trending 今日 +2,810 Stars
- 适合谁：适合希望 agent 工作流可读、可审计、不绑定单一厂商的团队；不适合需要强运行时调度、复杂并发或动态编排的场景。
- 留意：MIT 许可，采用门槛低；但仓库创建于 2026-07-18，属较新项目，README 未说明测试覆盖与长期维护情况，scripts 为可选的标准库 Python 3，无 shell 的 agent 需跳过。
- 链接：[仓库](https://github.com/RinDig/icm-architect)

### 2. Niko1221/Strata

本地大模型推理引擎，支持多厂商消费级硬件并一键安装。

- 指标：⭐ 53,702 · 📈 今日 +1,171 · 🍴 6,197 · C++ · MIT · 创建于 2026-09-25
- 上榜理由：GitHub Trending 今日 +1,171 Stars；近 7 天发布 v0.2.28
- 适合谁：适合想在 Windows/Linux/macOS 本地运行模型并连接编码工具的开发者；不适合只依赖云端服务或需要 README 未说明的企业级支持与性能基准的用户。
- 留意：许可证为 MIT，但版本仍为 0.2.28，README 未说明稳定性、安全审计和长期维护承诺；首次启动需下载匹配显卡的引擎，模型包体积可达数十 GB。
- 链接：[仓库](https://github.com/Niko1221/Strata) · [最新 Release](https://github.com/Niko1221/Strata/releases/tag/v0.2.28)

### 3. ZiChuanLan/freebie-radar

自托管的多源福利资讯聚合雷达，先用规则初筛，再由 AI 定级，并按路由分流推送

- 指标：⭐ 4,824 · 📈 近 24h +642 · 🍴 619 · TypeScript · MIT · 创建于 2026-11-12
- 上榜理由：近 24 小时 +642 Stars；近 3 天 +1,304 Stars；创建 24 天的新项目；近 7 天发布 v1.4.0
- 适合谁：适合愿意用 Docker 自托管、能配置 AI API Key 的开发者；不适合不想运维或需要纯 SaaS 开箱即用的人。
- 留意：采用前需评估：AI 审核依赖外部模型 API（产生调用成本），采集 Cloudflare 站点需额外部署 FlareSolverr；项目创建于 2026-11-12、较新，长期维护情况与各源可达性 README 未说明，抓取也需遵守目标站点条款。
- 链接：[仓库](https://github.com/ZiChuanLan/freebie-radar) · [最新 Release](https://github.com/ZiChuanLan/freebie-radar/releases/tag/v1.4.0) · [Homepage](https://radar.zichuanlan.top)

### 4. Infisical/infisical

开源安全基础设施平台，集中管理密钥、证书、特权访问和 AI Agent 访问。

- 指标：⭐ 32,552 · 📈 今日 +702 · 🍴 2,792 · TypeScript · 创建于 2022-08-05
- 上榜理由：GitHub Trending 今日 +702 Stars；近 3 天 +1,486 Stars；近 7 天发布 v0.167.23
- 适合谁：适合需要集中管理 secrets、证书并希望 self-hosting 的开发、平台和安全团队；不适合只需极轻量环境变量管理或不愿维护自托管组件的小团队。
- 留意：仓库信息显示 License 未声明，但 README badge 标注 MIT，采用前应核对 LICENSE；README 未说明项目成熟度、依赖与成本，self-hosting 还需自行评估运维和安全责任。
- 链接：[仓库](https://github.com/Infisical/infisical) · [最新 Release](https://github.com/Infisical/infisical/releases/tag/v0.167.23) · [Homepage](https://infisical.com)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [gamingwithhomie/larp](https://github.com/gamingwithhomie/larp) | 5,582 | 近 24h +4,013 | 2026-12-06 |
| [wrong-nebula/forma](https://github.com/wrong-nebula/forma) | 11,152 | 近 24h +1,495 | 2026-12-04 |
| [microsoft/FreeHand](https://github.com/microsoft/FreeHand) | 3,429 | 近 24h +942 | 2026-12-06 |
| [stablyai/orca](https://github.com/stablyai/orca) | 160,088 | 近 24h +1,900 | 2026-11-16 |
| [openai/mcpfs](https://github.com/openai/mcpfs) | 2,533 | 近 24h +993 | 2026-12-06 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

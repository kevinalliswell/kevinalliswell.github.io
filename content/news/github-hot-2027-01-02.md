---
title: "GitHub 热点 2027-01-02｜Trapman：面向 AI 攻击 agent 的无尽蜜罐迷宫，靠线索持续消耗其时间与 t…"
date: "2027-01-02T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "JavaScript"]
categories: ["日报"]
summary: "今日主推 colombo-77/Trapman（近 24h +1,016 Stars），速览 4 个：PocketNT、bleed、Decepticon 等。"
---

> 今日主推 colombo-77/Trapman（近 24h +1,016 Stars），速览 4 个：PocketNT、bleed、Decepticon 等。

## 今日主推：[colombo-77/Trapman](https://github.com/colombo-77/Trapman)

> 面向 AI 攻击 agent 的无尽蜜罐迷宫，靠线索持续消耗其时间与 token。

⭐ 2,318 · 📈 近 24h +1,016 · 🍴 317 · JavaScript · Apache-2.0 · 创建于 2026-12-29

**为什么是今天**

- 近 24 小时 +1,016 Stars
- 创建仅 4 天的新项目
- 近 7 天发布 v1.0.5

**它解决什么问题**

它用于拖延和消耗自动化 AI 攻击 agent 的侦察与攻击流程：访客没有 shell 和真实系统可用，每拿到一条线索就会被引向另一个服务，形成无尽迷宫。

**和同类相比**

它是一个确定性、低交互的 honeynet/tarpit：无依赖、无出站连接，只需 Node 20+；代价是没有真实系统或 shell，也没有最终奖品，目标是把访客留在持续生成的线索链中。

**适合谁**

适合希望以低成本、可控诱饵研究或消耗 AI 攻击 agent 的安全团队；不适合需要高交互真实主机、shell 或可拿 flag 靶场的人。

**最短上手**

```bash
git clone https://github.com/colombo-77/trapman.git && cd trapman
npm start
npm run sim
```

**采用前留意**

采用前需评估日志与可选捕获数据的隐私和合规风险：系统会记录请求路径、参数名、User-Agent 等，TRAP_CAPTURE=1 时可保存更多内容。项目创建时间较新，长期维护和成熟度仍需观察；许可证为 Apache-2.0。

官方描述：Endless honeypot maze for AI attack agents

Topics：`ai-agents` `ai-security` `cyber-deception` `cybersecurity` `deception` `honeynet` `honeypot` `nodejs`

链接：[仓库](https://github.com/colombo-77/Trapman) · [最新 Release](https://github.com/colombo-77/Trapman/releases/tag/v1.0.5)

---

## 速览

### 1. everettjf/PocketNT

用用户态 NT 内核在 Android 直接运行 Windows 程序，无需虚拟机

- 指标：⭐ 5,197 · 📈 近 24h +919 · 🍴 387 · C++ · GPL-3.0 · 创建于 2026-12-26
- 上榜理由：近 24 小时 +919 Stars；近 5 天 +3,944 Stars；创建仅 6 天的新项目；近 7 天发布 v0.6.3
- 适合谁：适合希望在 ARM64 Android 设备上运行 Windows 程序的用户；不适合需要 Store 打包应用、打印或稳定广泛兼容性的用户。
- 留意：项目仍年轻，README 说明许多程序尚无法启动，且仅在 Pixel 10 Pro 和 Pixel 6 上测试；不支持 Store 打包应用、打印、AAC 等。许可证为 GPL-3.0，程序以宿主 Android 应用权限运行，PocketNT 内部不执行 Windows 自身边界，采用前需评估兼容性与安全边界。
- 再次上榜：2026-12-31 推荐过，发布新版本 v0.6.3
- 链接：[仓库](https://github.com/everettjf/PocketNT) · [最新 Release](https://github.com/everettjf/PocketNT/releases/tag/v0.6.3) · [Homepage](https://pocketnt.com)

### 2. anomalyco/bleed

浏览器内设计工具，布局、修图、实时 shader 与代码共用画布，免费免账号

- 指标：⭐ 2,057 · 📈 近 24h +1,114 · 🍴 115 · Unknown · MIT · 创建于 2026-12-29
- 上榜理由：近 24 小时 +1,114 Stars；创建仅 3 天的新项目
- 适合谁：适合愿意在浏览器中完成多类型设计、让 agent 参与并接受本地文件与 MCP/CLI 工作流的个人或团队；不适合必须使用成熟稳定桌面版或依赖中心化账号与云存储的用户。
- 留意：桌面端仍是 alpha、PDF/X 为 beta，核心约 88% 由 Blood 编写；采用前需评估该技术栈、WebGPU/WebGL2 依赖以及自托管公网部署所需的 HTTPS 反向代理与 BLEED_ALLOWED_ORIGINS 配置。另需注意，托管 MCP 入口会在服务端内存中代做加密并可读取请求，敏感项目应改用本地 bleed mcp。
- 链接：[仓库](https://github.com/anomalyco/bleed) · [Homepage](https://bleed.build)

### 3. BitterSecurity/Decepticon

自主红队 agent，终端运行，可接入 Claude Code/Codex

- 指标：⭐ 34,147 · 📈 近 24h +1,019 · 🍴 6,046 · Python · Apache-2.0 · 创建于 2025-06-06
- 上榜理由：近 24 小时 +1,019 Stars；近 7 天 +10,201 Stars；近 7 天发布 v3.0.0
- 适合谁：适合拥有系统所有者书面授权、愿意自备 Docker 与模型 API key 的红队和安全测试人员；不适合无授权测试需求，或想零依赖、零成本开箱即用的人（Desktop 版仍在 waitlist）。
- 留意：需预先运行 Docker 与 Compose v2，并配置模型和 API key，模型调用成本 README 未说明；项目 2025 年 6 月创建、仍在演进，且旧 OSS Web dashboard 支持已终止。Apache-2.0 许可证本身宽松，但该 agent 具备对真实目标发起攻击的能力，只能对已获明确书面授权的系统使用。
- 再次上榜：2026-12-16 推荐过，发布新版本 v3.0.0
- 链接：[仓库](https://github.com/BitterSecurity/Decepticon) · [最新 Release](https://github.com/BitterSecurity/Decepticon/releases/tag/v3.0.0) · [Homepage](https://decepticon.red)

### 4. mino-minomushi/NatuPy

纯 Python 轻量模型，约 1 ms/帧复现 3D 角色乳房自然晃动

- 指标：⭐ 2,467 · 📈 近 24h +1,186 · 🍴 233 · Python · MIT · 创建于 2026-12-29
- 上榜理由：近 24 小时 +1,186 Stars；创建仅 3 天的新项目
- 适合谁：适合需要实时或播放中驱动成人 3D 角色乳房晃动的开发者与技术美术；不适合用于医疗决策、服装性能宣称或高精度生物力学研究。
- 留意：项目仍为 experimental（0.1.0），仅与 FEM 而非人体实测对比，sports 条件在跑步中偏小，且尺寸离散、只支持成人；输入包含二阶导数，需先平滑运动并建议使用 60 fps 以上。代码采用 MIT 许可证，作者请求仅用于成人角色。
- 链接：[仓库](https://github.com/mino-minomushi/NatuPy)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [anomalyco/blood](https://github.com/anomalyco/blood) | 35,537 | 近 24h +3,169 | 2026-12-24 |
| [DeadInternetStudios/wet-pixels](https://github.com/DeadInternetStudios/wet-pixels) | 5,207 | 近 24h +1,414 | 2026-12-31 |
| [stablyai/orca](https://github.com/stablyai/orca) | 229,824 | 近 24h +1,591 | 2026-12-17 |
| [zhinea/tinydroid](https://github.com/zhinea/tinydroid) | 5,297 | 近 24h +948 | 2026-12-30 |
| [fursonek/smooth](https://github.com/fursonek/smooth) | 15,336 | 近 24h +1,124 | 2026-12-30 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

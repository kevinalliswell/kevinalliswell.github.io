---
title: "GitHub 热点 2026-12-23｜NOCA：NVIDIA 开源 computer-use agent，隔离环境跑桌面…"
date: "2026-12-23T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 NVIDIA/NOCA（今日 +2,494 Stars），速览 4 个：OPPO-Pad-Mini-macOS-Release、Vibe-Trading、Skills 等。"
---

> 今日主推 NVIDIA/NOCA（今日 +2,494 Stars），速览 4 个：OPPO-Pad-Mini-macOS-Release、Vibe-Trading、Skills 等。

## 今日主推：[NVIDIA/NOCA](https://github.com/NVIDIA/NOCA)

> NVIDIA 开源 computer-use agent，隔离环境跑桌面、浏览器和终端任务。

⭐ 8,583 · 📈 今日 +2,494 · 🍴 769 · Python · Apache-2.0 · 创建于 2026-07-22

**为什么是今天**

- GitHub Trending 今日 +2,494 Stars
- 近 7 天发布 v0.0.1

**它解决什么问题**

它解决在隔离目标机器上运行和评估 computer-use agent 的问题，让 agent 操作桌面应用、浏览器和终端，并记录工具审批、动作与结果供研究。

**和同类相比**

README 未说明与同类方案的直接对比；其设计特点是将 agent 放在 OpenShell 沙箱中，通过 HTTPS 控制独立目标 VM，并由 CLI 路由器隔离模型凭据。

**适合谁**

适合研究 computer-use agent 安全控制、规划执行与基准评测的研究者；不适合希望开箱即用、无需配置 VM、沙箱和模型端点的普通用户。

**最短上手**

```bash
README 未给出可直接复制的安装/运行命令
按 Quick Start 文档完成配置并运行首个桌面观察任务
```

**采用前留意**

项目明确为 experimental toolkit，成熟度有限；运行依赖 OpenShell 沙箱、目标 VM（Multipass 或 SSH）及 OpenAI-compatible 模型端点，且不捆绑模型权重。Apache-2.0 许可证较宽松，但安全控制与基准结果需自行验证。

官方描述：NVIDIA Open Computer Agent (NOCA): a computer-use agent and CLI for desktop, browser, and terminal workflows on isolated target machines.

链接：[仓库](https://github.com/NVIDIA/NOCA) · [最新 Release](https://github.com/NVIDIA/NOCA/releases/tag/v0.0.1) · [Homepage](https://docs.nvidia.com/noca/docs/overview)

---

## 速览

### 1. GuangYiDing/OPPO-Pad-Mini-macOS-Release

OPPO Pad Mini 裸机运行 macOS 27.3 的触控移植方案

- 指标：⭐ 3,282 · 📈 近 24h +703 · 🍴 494 · C++ · 创建于 2026-12-16
- 上榜理由：近 24 小时 +703 Stars；创建仅 6 天的新项目；近 7 天发布 v0.5.1
- 适合谁：适合愿意折腾 OPPO Pad Mini、能接受刷机与分区操作风险的高级用户；不适合需要开箱即用或不愿承担变砖风险的用户。
- 留意：License 未声明，且项目涉及解锁、Root、分区写入与双系统部署，存在变砖、数据丢失和兼容性风险；README 虽提供备份与回滚指引，但项目版本较新，成熟度与长期维护情况需自行评估。
- 链接：[仓库](https://github.com/GuangYiDing/OPPO-Pad-Mini-macOS-Release) · [最新 Release](https://github.com/GuangYiDing/OPPO-Pad-Mini-macOS-Release/releases/tag/v0.5.1)

### 2. HKUDS/Vibe-Trading

用一条命令为 agent 接入回测、模拟交易和组合管理的个人交易工具。

- 指标：⭐ 42,372 · 📈 今日 +829 · 🍴 6,746 · Python · MIT · 创建于 2026-04-01
- 上榜理由：GitHub Trending 今日 +829 Stars；近 3 天 +1,707 Stars；近 7 天发布 v0.1.21
- 适合谁：适合希望用 LLM/agent 做量化研究、回测和模拟交易的个人开发者；不适合不愿自行配置 Python 3.11+ 环境，或需要 README 未说明的托管式合规服务的用户。
- 留意：项目版本仍为 0.1.x，README 显示近期仍在重构研究/交易引擎；涉及交易连接器与金融数据，采用前需自行评估数据、模型和交易风险。许可证为 MIT。
- 链接：[仓库](https://github.com/HKUDS/Vibe-Trading) · [最新 Release](https://github.com/HKUDS/Vibe-Trading/releases/tag/v0.1.21) · [Homepage](https://vibetrading.wiki/)

### 3. MengTo/Skills

开源 agent skills 合集，含 3D、游戏与网页可复用示例。

- 指标：⭐ 13,126 · 📈 今日 +918 · 🍴 1,396 · HTML · MIT · 创建于 2026-02-03
- 上榜理由：GitHub Trending 今日 +918 Stars
- 适合谁：适合用 AI coding agents 做前端、3D 或游戏原型的设计师和开发者；不适合期待统一安装流程或生产级支持的用户。
- 留意：项目创建于 2026-02-03，README 未给出统一安装命令或版本兼容说明；部分 skill 依赖 Three.js 及文中提到的外部模型/工具，采用前需自行验证。
- 链接：[仓库](https://github.com/MengTo/Skills) · [最新 Release](https://github.com/MengTo/Skills/releases/tag/bw) · [Homepage](https://designcode.io)

### 4. tiann/iDroid

在普通 Android 应用内原生运行未修改 iOS，无需 root 或模拟。

- 指标：⭐ 18,894 · 📈 近 24h +666 · 🍴 2,134 · C++ · GPL-3.0 · 创建于 2026-12-09
- 上榜理由：近 24 小时 +666 Stars；近 7 天 +4,964 Stars；创建 13 天的新项目；近 7 天发布 v0.12.0
- 适合谁：适合有兼容 arm64 Android 设备、充足内存与存储，并愿意测试早期项目的开发者；不适合依赖稳定生产环境、设备 GPU/内核不受支持或存储不足的用户。
- 留意：项目为 Work in progress，README 明确提示粗糙边缘和缺失功能；iOS 需约 50 GB 空闲存储、6 GB RAM（推荐 8 GB）、Android 11+ 及受支持 GPU，App Store 加密下载无法运行。许可证为 GPL-3.0；固件由应用从 Apple 服务器下载，属 Apple 软件并受其许可约束，合规责任在使用者。
- 再次上榜：2026-12-19 推荐过，发布新版本 v0.12.0
- 链接：[仓库](https://github.com/tiann/iDroid) · [最新 Release](https://github.com/tiann/iDroid/releases/tag/v0.12.0) · [Homepage](https://idroid.run/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 40,143 | 近 24h +1,686 | 2026-12-18 |
| [the-shop/mitnc](https://github.com/the-shop/mitnc) | 21,928 | 近 24h +2,537 | 2026-12-21 |
| [stablyai/orca](https://github.com/stablyai/orca) | 204,799 | 近 24h +2,879 | 2026-12-17 |
| [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | 10,373 | 今日 +1,932 | 2026-12-19 |
| [google/GNM](https://github.com/google/GNM) | 8,159 | 今日 +2,300 | 2026-12-22 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

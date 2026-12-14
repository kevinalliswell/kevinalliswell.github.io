---
title: "GitHub 热点 2026-12-15｜rscode：Rust/GPUI 原生重写 VS Code，兼容扩展，启动与内存优于上…"
date: "2026-12-15T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 rokartur/rscode（近 24h +3,728 Stars），速览 4 个：iDroid、llmfit、free-claude-code 等。"
---

> 今日主推 rokartur/rscode（近 24h +3,728 Stars），速览 4 个：iDroid、llmfit、free-claude-code 等。

## 今日主推：[rokartur/rscode](https://github.com/rokartur/rscode)

> Rust/GPUI 原生重写 VS Code，兼容扩展，启动与内存优于上游。

⭐ 8,294 · 📈 近 24h +3,728 · 🍴 457 · Rust · Apache-2.0 · 创建于 2026-11-25

**为什么是今天**

- 近 24 小时 +3,728 Stars
- 创建 19 天的新项目
- 近 7 天发布 v1.150.0.1

**它解决什么问题**

把 VS Code 1.150.0 的工作台、编辑器和服务用 Rust/GPUI 原生重写，替换 Electron 进程、IPC 与 DOM 层，以降低启动时间和内存占用，同时保持扩展兼容。

**和同类相比**

不是 fork：VS Code 按 release tag 检出且构建不修改，移植代码单独维护；扩展在 VS Code 原扩展宿主中通过 Bun 运行，并从 Open VSX 获取。取舍是主动去掉 AI、Microsoft 服务、Remote/tunnels 和遥测，UI 翻译目前约 48%。

**适合谁**

适合想保留 VS Code 交互与扩展、又在意启动和内存的开发者；不适合依赖 AI 功能、Remote/tunnels 或完整中文 UI 的用户。

**最短上手**

```bash
安装：从 Releases 下载对应平台安装包
https://github.com/rokartur/rscode/releases/latest
构建：README 的 Build 章节（当前提供内容未包含具体命令）
```

**采用前留意**

项目创建于 2026-11-25，README 自述由 AI agents 在约三周内完成，成熟度与长期维护需观察；Apache-2.0 许可较宽松，但有意缺少 AI、Microsoft 服务、Remote/tunnels、遥测，UI 翻译仅 48%，且扩展依赖 Open VSX/Bun 扩展宿主，采用前应验证关键扩展。

官方描述：Visual Studio Code, rebuilt in Rust

链接：[仓库](https://github.com/rokartur/rscode) · [最新 Release](https://github.com/rokartur/rscode/releases/tag/v1.150.0.1) · [Homepage](rscode.app)

---

## 速览

### 1. tiann/iDroid

在 Android 普通 App 内原生运行未修改 iOS，核心看点是 ikernel 替代 XNU。

- 指标：⭐ 12,935 · 📈 近 24h +1,471 · 🍴 1,414 · C++ · GPL-3.0 · 创建于 2026-12-09
- 上榜理由：近 24 小时 +1,471 Stars；近 4 天 +8,251 Stars；创建仅 5 天的新项目；近 7 天发布 v0.8
- 适合谁：适合想尝鲜或研究 iOS 内核兼容层、图形转译的开发者；不适合需要稳定日用、存储不足或设备不满足 arm64/内核要求的人。
- 留意：README 明确标注 Work in progress，存在粗糙边缘和缺失功能；需要 arm64 LSE、Linux 4.19+/5.13+、6–8 GB RAM、50 GB 空闲存储，并自行遵守 Apple 固件许可。GPL-3.0 采用前需确认分发与修改合规。
- 再次上榜：2026-12-13 推荐过，发布新版本 v0.8
- 链接：[仓库](https://github.com/tiann/iDroid) · [最新 Release](https://github.com/tiann/iDroid/releases/tag/v0.8) · [Homepage](https://idroid.run/)

### 2. AlexsJones/llmfit

一条命令检测硬件并推荐可运行的本地 LLM，还能规划 GPU 集群。

- 指标：⭐ 40,723 · 📈 今日 +553 · 🍴 2,930 · Rust · MIT · 创建于 2026-02-16
- 上榜理由：GitHub Trending 今日 +553 Stars；近 7 天发布 v1.1.26
- 适合谁：适合需要在本地、多 GPU 或 Kubernetes 环境做 LLM 选型与部署规划的开发者；不适合只想要推理框架、无需硬件适配评估的用户。
- 留意：项目创建于 2026-02-15，README 未说明长期维护承诺；cluster 规划依赖 Kubernetes/Ray 或 cluster.toml，benchmark 需下载并 serve 模型，注意资源开销。许可证为 MIT。
- 链接：[仓库](https://github.com/AlexsJones/llmfit) · [最新 Release](https://github.com/AlexsJones/llmfit/releases/tag/v1.1.26)

### 3. Alishahryar1/free-claude-code

统一路由 12 种 coding harness 与 61 个模型 provider，聚合免费额度。

- 指标：⭐ 79,977 · 📈 今日 +500 · 🍴 12,453 · Python · 创建于 2026-01-29
- 上榜理由：GitHub Trending 今日 +500 Stars；近 7 天发布 v6.19.80
- 适合谁：适合想用现有 coding agent 接入多模型或免费额度、并愿意自行管理密钥与 TOS 的开发者；不适合需要商业 SLA 或不愿处理 provider 限制的人。
- 留意：仓库元数据 License 未声明，README 徽章标为 AGPL v3，采用前需核实许可证；项目创建时间较新，且免费额度、限流与 TOS 由各 provider 控制，可能变化。
- 链接：[仓库](https://github.com/Alishahryar1/free-claude-code) · [最新 Release](https://github.com/Alishahryar1/free-claude-code/releases/tag/v6.19.80)

### 4. Lemxy/WinRust

用 Rust 重写 Windows 外壳：任务栏、文件管理器、搜索一体，可一键还原。

- 指标：⭐ 5,106 · 📈 近 24h +421 · 🍴 329 · Rust · Apache-2.0 · 创建于 2026-11-17
- 上榜理由：近 24 小时 +421 Stars；近 4 天 +1,158 Stars；创建 27 天的新项目；近 7 天发布 v0.8.3
- 适合谁：适合愿意在备用机或虚拟机上折腾、追求轻量原生 shell 的 Windows 10/11 x64 高级用户；不适合在主力生产机上使用，也不适合不愿承担系统级改动风险的用户。
- 留意：exe 未做代码签名，SmartScreen 会警告；安装会关闭 Windows Search、隐藏任务栏，并可选替换 Explorer，README 建议先在虚拟机或备用机试用。仓库元数据写 Apache-2.0，README 徽章写 MIT | Apache-2.0，许可证需自行确认；自动更新以 SYSTEM 计划任务运行。
- 链接：[仓库](https://github.com/Lemxy/WinRust) · [最新 Release](https://github.com/Lemxy/WinRust/releases/tag/v0.8.3)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 26,092 | 近 24h +2,743 | 2026-12-08 |
| [stablyai/orca](https://github.com/stablyai/orca) | 182,822 | 近 24h +3,265 | 2026-11-16 |
| [mksglu/context-mode](https://github.com/mksglu/context-mode) | 40,273 | 今日 +1,524 | 2026-12-12 |
| [skuza-oss/vodka](https://github.com/skuza-oss/vodka) | 9,896 | 近 24h +1,862 | 2026-12-13 |
| [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go) | 54,078 | 近 24h +2,309 | 2026-11-15 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

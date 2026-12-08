---
title: "GitHub 热点 2026-12-09｜pixelcore：Agent Skill 用 WebGL2 引擎计算光照，做分层像素动画与…"
date: "2026-12-09T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "JavaScript"]
categories: ["日报"]
summary: "今日主推 xikhar/pixelcore（近 24h +488 Stars），速览 4 个：rust-blender-mcp、unsloth、hermes-agent 等。"
---

> 今日主推 xikhar/pixelcore（近 24h +488 Stars），速览 4 个：rust-blender-mcp、unsloth、hermes-agent 等。

## 今日主推：[xikhar/pixelcore](https://github.com/xikhar/pixelcore)

> Agent Skill 用 WebGL2 引擎计算光照，做分层像素动画与游戏

⭐ 1,929 · 📈 近 24h +488 · 🍴 166 · JavaScript · MIT · 创建于 2026-12-04

**为什么是今天**

- 近 24 小时 +488 Stars
- 近 2 天 +1,141 Stars
- 创建仅 4 天的新项目
- 近 7 天发布 v0.2.0

**它解决什么问题**

它解决从自然语言、照片、草图等输入到像素画游戏/动画的生成问题：Agent 先规划，再由 WebGL2 引擎组合分层、光照与运动，输出 still、loop、game、character、UI 等页面。

**和同类相比**

它不靠 sprite sheet，也不把光画进像素，而是用通用 primitives 组合并由 zero-dependency WebGL2 引擎计算光照、snap 调色板，同时附带 headless 录制与检查工具。

**适合谁**

适合使用 Claude Code 等 Agent、需要快速做像素游戏/动画/UI 的开发者与美术；不适合必须沿用传统 sprite sheet 管线或不需要 Agent 的团队。

**最短上手**

```bash
npx skills add xikhar/pixelcore
```

**采用前留意**

MIT 许可；项目成熟度和已知限制需查 CHANGELOG。工具链涉及 Node、WebGL2 与 headless Chrome，升级项目时还需处理项目内 engine 副本。

官方描述：An Agent Skill for making pixel art games and animations

链接：[仓库](https://github.com/xikhar/pixelcore) · [最新 Release](https://github.com/xikhar/pixelcore/releases/tag/v0.2.0)

---

## 速览

### 1. EL4CTEO/rust-blender-mcp

Rust 实现的 Blender MCP 服务器，21 个类型化工具，改动即以事务方式撤销

- 指标：⭐ 999 · 📈 近 24h +287 · 🍴 70 · Rust · Apache-2.0 · 创建于 2026-12-04
- 上榜理由：近 24 小时 +287 Stars；创建仅 5 天的新项目；近 7 天发布 v0.5.5
- 适合谁：适合已经在 Blender 4.2+ 与 Claude Code、MCP 客户端之间搭建 3D 工作流的开发者；不适合需要图形化引导，或无法接受自行验证性能数据的用户。
- 留意：性能数字由作者在特定环境自测，且仓库描述写 20x、README 写 30x，采用前建议用 docs/bench.mjs 自行复现；远程 TCP bridge 只用 token 保护且明文传输，必须走 loopback 或 SSH 隧道。项目创建于 2026-12-03，长期维护情况 README 未说明。
- 链接：[仓库](https://github.com/EL4CTEO/rust-blender-mcp) · [最新 Release](https://github.com/EL4CTEO/rust-blender-mcp/releases/tag/v0.5.5)

### 2. unslothai/unsloth

本地桌面应用，运行并训练 LLM/扩散模型，支持低显存高效微调与多格式部署。

- 指标：⭐ 82,517 · 📈 今日 +464 · 🍴 7,944 · Python · Apache-2.0 · 创建于 2023-11-30
- 上榜理由：GitHub Trending 今日 +464 Stars；近 7 天 +1,915 Stars；近 7 天发布 v0.1.931-beta
- 适合谁：适合希望在本地或自有硬件上运行、微调并部署多类模型，且需要 UI、OpenAI 兼容 API 或 Agent 接入的开发者；不适合只需要极简推理脚本或没有本地算力与安装条件的用户。
- 留意：Apache-2.0 许可较宽松，但 README 宣称的 2× 训练速度与 70% 显存节省需在目标硬件上验证；安装脚本通过 curl/irm 直接执行，且本地模型下载、存储和 GPU 资源会带来成本。
- 链接：[仓库](https://github.com/unslothai/unsloth) · [最新 Release](https://github.com/unslothai/unsloth/releases/tag/v0.1.931-beta) · [Homepage](https://unsloth.ai)

### 3. NousResearch/hermes-agent

自带学习闭环、可云端常驻的开源 AI agent，值得看它的技能自建与跨平台接入

- 指标：⭐ 269,330 · 📈 近 24h +321 · 🍴 61,443 · Python · 创建于 2025-07-23
- 上榜理由：近 24 小时 +321 Stars；近 7 天 +1,810 Stars；近 7 天发布 v1.0.0
- 适合谁：适合希望在 VPS 或云端长期常驻、通过 IM 使用并积累长期记忆与技能的开发者；不适合只想跑一个轻量本地脚本式 agent、或要求许可证与稳定 API 契约明确的团队。
- 留意：仓库 License 字段显示未声明，而 README 徽章标为 MIT，采用前需核实实际许可证；安装方式是管道执行远程脚本并授予工具执行权限，且依赖较多、项目创建于 2025-07 属早期阶段，成熟度与长期维护需自行评估。
- 再次上榜：2026-11-20 推荐过，发布新版本 v1.0.0
- 链接：[仓库](https://github.com/NousResearch/hermes-agent) · [最新 Release](https://github.com/NousResearch/hermes-agent/releases/tag/v1.0.0) · [Homepage](https://hermes-agent.nousresearch.com)

### 4. jesdga95/basalt

Blackwell 本地 LLM 推理引擎，支持 MoE 卸载与双 API。

- 指标：⭐ 4,564 · 📈 今日 +616 · 🍴 914 · C++ · MIT · 创建于 2026-10-07
- 上榜理由：GitHub Trending 今日 +616 Stars；近 2 天 +1,185 Stars；近 7 天发布 v0.7.1
- 适合谁：适合拥有 Blackwell GPU 或 DGX Spark/RTX Spark、希望本地运行所列模型并复用 OpenAI/Anthropic 客户端的用户；不适合非 Blackwell 硬件或系统内存不足的用户。
- 留意：仅支持 NVIDIA Blackwell、CUDA 13 和特定 Linux/Windows 环境，预编译 Linux 包要求 glibc 2.38；项目创建时间较新，且需另下模型包并为 experts 预留系统 RAM。
- 链接：[仓库](https://github.com/jesdga95/basalt) · [最新 Release](https://github.com/jesdga95/basalt/releases/tag/v0.7.1) · [Homepage](https://basalt.jgulfo.com)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [microsoft/FreeHand](https://github.com/microsoft/FreeHand) | 8,119 | 近 24h +2,312 | 2026-12-06 |
| [larpcity/larp](https://github.com/larpcity/larp) | 11,895 | 近 24h +2,744 | 2026-12-08 |
| [stablyai/orca](https://github.com/stablyai/orca) | 166,333 | 近 24h +3,212 | 2026-11-16 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 13,906 | 近 24h +1,254 | 2026-12-08 |
| [magnitudedev/magnitude](https://github.com/magnitudedev/magnitude) | 12,992 | 今日 +1,416 | 2026-12-08 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

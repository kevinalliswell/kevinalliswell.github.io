---
title: "GitHub 热点 2026-12-05｜Lyra：单卡 RTX 3060 Ti 从零训练的 326M 模型，附完整训练推理…"
date: "2026-12-05T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 luka0x12/Lyra（近 24h +887 Stars），速览 4 个：cpui、skills、paperclip 等。"
---

> 今日主推 luka0x12/Lyra（近 24h +887 Stars），速览 4 个：cpui、skills、paperclip 等。

## 今日主推：[luka0x12/Lyra](https://github.com/luka0x12/Lyra)

> 单卡 RTX 3060 Ti 从零训练的 326M 模型，附完整训练推理流水线。

⭐ 1,371 · 📈 近 24h +887 · 🍴 141 · Python · Apache-2.0 · 创建于 2026-12-03

**为什么是今天**

- 近 24 小时 +887 Stars
- 创建仅 2 天的新项目

**它解决什么问题**

为算力有限的个人开发者提供从零训练小型 decoder-only LLM 的完整可复现路径，覆盖数据流式处理、预训练、SFT 与终端推理。

**和同类相比**

在单张 8GB RTX 3060 Ti 上完成 326M 模型训练，并公开 9 个训练故障记录；取舍是模型规模与 token 量较小，README 未说明与同类方案的直接对比。

**适合谁**

适合想学习或复现小型 LLM 全流程的个人开发者；不适合需要商用权重或更强通用能力的生产场景。

**最短上手**

```bash
git clone https://huggingface.co/luka0x12/Lyra-326M-Instruct
cd Lyra-326M-Instruct
pip install torch sentencepiece safetensors numpy
python chat.py
```

**采用前留意**

代码为 Apache-2.0，但模型权重为 CC-BY-NC-4.0 且 SFT 混入非商业数据，不能直接商用；项目较新，README 未说明长期维护与生产稳定性。

官方描述：A 326M-parameter decoder-only Transformer trained from scratch on 6.4B tokens using a single RTX 3060 Ti. Includes the full pretraining, SFT, and inference pipeline.

链接：[仓库](https://github.com/luka0x12/Lyra)

---

## 速览

### 1. DEEIX-AI/cpui

Rust 原生桌面 UI 框架，CPU 渲染无需 GPU，轻量且组件丰富。

- 指标：⭐ 979 · 📈 近 24h +427 · 🍴 51 · Rust · Apache-2.0 · 创建于 2026-11-28
- 上榜理由：近 24 小时 +427 Stars；创建仅 6 天的新项目；近 7 天发布 v0.1.3
- 适合谁：适合需要 Rust 原生、无 GPU 依赖和即时模式 UI 的桌面应用开发者；不适合要求成熟稳定 API 或 README 未覆盖能力的项目。
- 留意：CPUI 0.1 是首个发布系列，API 与兼容性需按版本说明评估；iOS/Android 仍为 Experimental，且要求 Rust 1.89+。
- 链接：[仓库](https://github.com/DEEIX-AI/cpui) · [最新 Release](https://github.com/DEEIX-AI/cpui/releases/tag/v0.1.3) · [Homepage](https://cpui.io)

### 2. mattpocock/skills

面向真实工程的可组合 agent skills，强调控制权与可改造。

- 指标：⭐ 339,487 · 📈 今日 +743 · 🍴 28,677 · Shell · MIT · 创建于 2026-02-03
- 上榜理由：GitHub Trending 今日 +743 Stars
- 适合谁：适合希望用 agent 做真实工程并保留流程控制权的开发者；不适合想要全流程托管方案的人。
- 留意：MIT 许可证；项目创建于 2026-02-03，README 未说明成熟度与完整技能清单。安装方式因 agent 而异，部分需手动更新，且不要同时安装 plugin 与 skills.sh 版本以免技能重复。
- 链接：[仓库](https://github.com/mattpocock/skills) · [最新 Release](https://github.com/mattpocock/skills/releases/tag/v1.3.2) · [Homepage](https://aihero.dev/skills)

### 3. paperclipai/paperclip

开源 AI agent 团队编排工作台，用任务管理器方式管目标、预算与权限。

- 指标：⭐ 119,509 · 📈 近 24h +264 · 🍴 19,920 · TypeScript · MIT · 创建于 2026-03-02
- 上榜理由：近 24 小时 +264 Stars；近 4 天 +1,036 Stars；近 7 天发布 v2026.1202.0
- 适合谁：适合需要协调多种 agent、监控成本并保留审批与审计的团队；不适合只想运行单个简单 agent 或不愿配置治理流程的个人。
- 留意：MIT 许可证；README 未说明版本稳定性、生产部署要求与安全模型，采用前需评估 agent 权限、密钥管理和模型调用成本。
- 链接：[仓库](https://github.com/paperclipai/paperclip) · [最新 Release](https://github.com/paperclipai/paperclip/releases/tag/v2026.1202.0) · [Homepage](https://paperclip.ing)

### 4. WhiteBr1ck/agy-powertools

Antigravity 2.0 界面增强插件，含汉化、用量监控与会话分支。

- 指标：⭐ 4,643 · 📈 近 24h +335 · 🍴 226 · JavaScript · MIT · 创建于 2026-11-17
- 上榜理由：近 24 小时 +335 Stars；近 2 天 +643 Stars；创建 18 天的新项目；近 7 天发布 v2.19.15
- 适合谁：适合使用 Antigravity 2.0 并需要中文界面、用量监控和会话管理的开发者；不适合不希望插件通过本机调试接口读取本地会话记录的用户。
- 留意：License MIT；项目创建于 2026-11-16，部分 AI 功能为 Beta/默认关闭，采用前需确认 Antigravity 2.35.x 兼容性，并评估本机调试接口与系统凭据管理的安全边界。
- 链接：[仓库](https://github.com/WhiteBr1ck/agy-powertools) · [最新 Release](https://github.com/WhiteBr1ck/agy-powertools/releases/tag/v2.19.15)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [wrong-nebula/forma](https://github.com/wrong-nebula/forma) | 7,634 | 近 24h +2,748 | 2026-12-04 |
| [stablyai/orca](https://github.com/stablyai/orca) | 156,396 | 近 24h +2,256 | 2026-11-16 |
| [EL4CTEO/fast-anything](https://github.com/EL4CTEO/fast-anything) | 6,438 | 近 24h +675 | 2026-12-04 |
| [mxhm11cr/WSM](https://github.com/mxhm11cr/WSM) | 3,143 | 近 24h +1,006 | 2026-12-03 |
| [ersinkoc/phonebox](https://github.com/ersinkoc/phonebox) | 11,978 | 近 24h +595 | 2026-11-30 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

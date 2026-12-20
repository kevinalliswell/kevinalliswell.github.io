---
title: "GitHub 热点 2026-12-21｜mitnc：一份排除 Anthropic 的 MIT 风格源码可用许可证，适合关注…"
date: "2026-12-21T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报"]
categories: ["日报"]
summary: "今日主推 the-shop/mitnc（近 24h +10,450 Stars），速览 4 个：bob、dsh-Go、agentic-awesome-skills 等。"
---

> 今日主推 the-shop/mitnc（近 24h +10,450 Stars），速览 4 个：bob、dsh-Go、agentic-awesome-skills 等。

## 今日主推：[the-shop/mitnc](https://github.com/the-shop/mitnc)

> 一份排除 Anthropic 的 MIT 风格源码可用许可证，适合关注 AI 数据授权者

⭐ 11,864 · 📈 近 24h +10,450 · 🍴 326 · Unknown · 创建于 2026-12-19

**为什么是今天**

- 近 24 小时 +10,450 Stars
- 创建仅 1 天的新项目

**它解决什么问题**

它试图在保留 MIT 式复制、修改、分发和销售权限的同时，明确禁止 Anthropic 及其关联方、爬虫和训练/评估流程使用作品。

**和同类相比**

与标准 MIT 相比，它针对特定主体 Anthropic 设限并保留文本与数据挖掘权；因此属于 source-available，而非 OSI 开源或 FSF 自由软件。

**适合谁**

适合希望以宽松条款分享作品但明确排除 Anthropic 使用的开发者、研究者和内容作者；不适合要求 OSI 开源合规或需要标准 SPDX 许可证的项目。

**最短上手**

```bash
tmp=$(mktemp) && curl -fsSL https://raw.githubusercontent.com/the-shop/mitnc/main/LICENSE -o "$tmp" && \
python3 -c 'import pathlib, sys; p = pathlib.Path(sys.argv[1]); p.write_text(p.read_text().replace("Copyright (c) 2026 The Shop", f"Copyright (c) 2026 {sys.argv[2]}", 1))' "$tmp" "YOUR NAME" && \
chmod 644 "$tmp" && mv "$tmp" LICENSE
```

**采用前留意**

该许可证属于 source-available，不是 OSI 开源或 FSF 自由软件，GitHub 会显示为 Other/自定义许可证；README 明确不构成法律建议，采用前应确认版权归属并咨询律师。

官方描述：MIT + NO CLAUDE License (MITNC-1.0): MIT-style permissive terms for everyone except Anthropic, PBC

链接：[仓库](https://github.com/the-shop/mitnc)

---

## 速览

### 1. Bndrwe/bob

面向 AI agent 的单文件 3D 建模与路径追踪引擎，自带几何检查。

- 指标：⭐ 2,352 · 📈 近 24h +1,206 · 🍴 200 · Python · MIT · 创建于 2026-12-19
- 上榜理由：近 24 小时 +1,206 Stars；创建仅 2 天的新项目；近 7 天发布 v1.0
- 适合谁：适合用 coding agent 生成 3D 模型、图片或视频的开发者；不适合需要原生跨平台桌面运行或纯手工交互建模的用户。
- 留意：MIT 许可证；项目较新，原生仅支持 x86-64 Linux，macOS/Windows 依赖 Docker/WSL，Apple Silicon 默认经 QEMU 运行，实验性 Metal 构建未经验证；README 中的性能与 token 数据需自行复核。
- 再次上榜：2026-12-20 推荐过，发布新版本 v1.0
- 链接：[仓库](https://github.com/Bndrwe/bob) · [最新 Release](https://github.com/Bndrwe/bob/releases/tag/v1.0) · [Homepage](https://github.com/bndrwe/bob/releases/latest)

### 2. ccch1mneyyy/dsh-Go

DeepSeek Harness 等 coding agent 跨平台口袋客户端

- 指标：⭐ 67,219 · 📈 近 24h +2,190 · 🍴 2,558 · Dart · AGPL-3.0 · 创建于 2026-10-25
- 上榜理由：近 24 小时 +2,190 Stars；近 7 天 +15,450 Stars；近 7 天发布 v2.2.0
- 适合谁：适合需要在手机或桌面端统一使用多种 coding agent、并希望远程操控电脑的开发者；不适合只需要单一 agent 轻量客户端或对 AGPL-3.0 有约束的用户。
- 留意：许可证为 AGPL-3.0，商用或闭源分发需评估合规义务；项目创建于 2026-10-25，README 未说明成熟度与长期维护承诺，且捆绑 DSH 0.3.0-rc.2、Node 22 等组件，手机控制还涉及 Accessibility/Shizuku 等敏感权限，采用前需评估兼容性与权限风险。
- 链接：[仓库](https://github.com/ccch1mneyyy/dsh-Go) · [最新 Release](https://github.com/ccch1mneyyy/dsh-Go/releases/tag/v2.2.0)

### 3. sickn33/agentic-awesome-skills

AI agent skills 库，附 AAS Core 本地发现与计划预览。

- 指标：⭐ 52,727 · 📈 今日 +613 · 🍴 7,644 · Python · MIT · 创建于 2026-01-15
- 上榜理由：GitHub Trending 今日 +613 Stars；近 6 天 +1,218 Stars；近 7 天发布 v22.9.0
- 适合谁：适合使用 Claude Code、Codex、Cursor、Gemini CLI 等工具并希望复用技能工作流的开发者；不适合只需要单一轻量脚本或不愿管理技能目录的人。
- 留意：MIT 许可证；项目创建于 2026-01-14，README 未说明技能质量审核、依赖或运行成本，采用前应固定 release 并自行评估技能内容。
- 链接：[仓库](https://github.com/sickn33/agentic-awesome-skills) · [最新 Release](https://github.com/sickn33/agentic-awesome-skills/releases/tag/v22.9.0) · [Homepage](https://aaskills.tech/)

### 4. emberian/swarmholler

可离线检索图书论文，并按哈希从 BitTorrent 取回文件

- 指标：⭐ 1,981 · 📈 近 24h +990 · 🍴 212 · Python · 创建于 2026-12-17
- 上榜理由：近 24 小时 +990 Stars；创建仅 4 天的新项目
- 适合谁：适合希望离线检索并自行取回图书论文、能接受较大磁盘占用和 BitTorrent 的用户；不适合只想轻量在线查询或不愿管理本地索引与存储的人。
- 留意：许可证未声明，项目成熟度与维护计划 README 未说明；完整索引需约 260 GB 压缩分片并另留 SQLite 空间，BitTorrent 取回依赖做种者，目录命中不保证文件可下载。
- 链接：[仓库](https://github.com/emberian/swarmholler)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 36,028 | 近 24h +2,337 | 2026-12-18 |
| [stablyai/orca](https://github.com/stablyai/orca) | 198,761 | 近 24h +2,142 | 2026-12-17 |
| [jonathanmuller/NoModem](https://github.com/jonathanmuller/NoModem) | 7,527 | 近 24h +2,260 | 2026-12-20 |
| [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | 6,773 | 今日 +1,368 | 2026-12-19 |
| [lymvista/DeskDive](https://github.com/lymvista/DeskDive) | 4,489 | 近 24h +510 | 2026-12-20 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

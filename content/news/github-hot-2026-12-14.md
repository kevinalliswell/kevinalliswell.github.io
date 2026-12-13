---
title: "GitHub 热点 2026-12-14｜ACE-Music-V1-Flash：本地运行的文本生成整首歌模型，可边生成边播放，适合关注本地音乐生成。"
date: "2026-12-14T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 ACE-Music/ACE-Music-V1-Flash（近 24h +726 Stars），速览 4 个：worldmonitor、sleepytoken、cpp-3d-styles 等。"
---

> 今日主推 ACE-Music/ACE-Music-V1-Flash（近 24h +726 Stars），速览 4 个：worldmonitor、sleepytoken、cpp-3d-styles 等。

## 今日主推：[ACE-Music/ACE-Music-V1-Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash)

> 本地运行的文本生成整首歌模型，可边生成边播放，适合关注本地音乐生成。

⭐ 1,948 · 📈 近 24h +726 · 🍴 156 · Python · Apache-2.0 · 创建于 2026-12-11

**为什么是今天**

- 近 24 小时 +726 Stars
- 创建仅 2 天的新项目
- 近 7 天发布 v0.1.2

**它解决什么问题**

解决在个人电脑上从文本描述和可选歌词生成完整歌曲的需求，并支持边生成边播放，减少对在线生成服务的依赖。

**和同类相比**

基于 Qwen3.5 2B 改造的 looped transformer，结合 DiT 和音频解码器，支持 MLX、PyTorch/vLLM、C++ 等后端；README 的对比结果显示其在对比的开放权重模型中兼顾质量、提示遵循与首音频速度。

**适合谁**

适合希望在本地 GPU 上生成整首歌并流式试听的开发者和音乐创作者；不适合只想要在线托管服务或硬件低于 README 最低要求的用户。

**最短上手**

```bash
curl -fsSL https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/latest/download/install.sh | sh
acemusic run --example 009 -o duet.flac
```

**采用前留意**

仓库许可证为 Apache-2.0，但模型权重许可 README 未说明；首次运行需下载模型，约 13 GB 磁盘和至少 8 GB GPU 显存，macOS 应用尚未签名。

官方描述：ACE Music V1 Flash: text to whole songs on your own computer, streamed faster than they play. A looped 2B language model, a DiT and an audio decoder for MLX, PyTorch/vLLM and C++.

Topics：`llama-cpp` `local-ai` `looped-transformer` `mlx` `music-generation` `song-generation` `text-to-audio` `text-to-music`

链接：[仓库](https://github.com/ACE-Music/ACE-Music-V1-Flash) · [最新 Release](https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/tag/v0.1.2) · [Homepage](https://acemusic.ai)

---

## 速览

### 1. koala73/worldmonitor

实时全球情报仪表盘，聚合新闻、冲突、市场与国家风险，并提供API/MCP接入。

- 指标：⭐ 94,117 · 📈 今日 +606 · 🍴 14,929 · TypeScript · AGPL-3.0 · 创建于 2026-01-09
- 上榜理由：GitHub Trending 今日 +606 Stars；近 3 天 +1,873 Stars；近 7 天发布 v2.11.11
- 适合谁：适合关注地缘政治、OSINT、市场与基础设施监控的开发者或分析人员；不适合只需要轻量新闻阅读、或无法接受 AGPL-3.0 合规要求的商用集成。
- 留意：License 为 AGPL-3.0，网络服务或分发场景需评估合规义务；项目创建于 2026-01-08，且 README 的 Support Status 表格在提供内容中被截断，部分 surface 的维护状态与数据源授权/成本 README 未完整说明。
- 链接：[仓库](https://github.com/koala73/worldmonitor) · [最新 Release](https://github.com/koala73/worldmonitor/releases/tag/v2.11.11) · [Homepage](https://www.worldmonitor.app)

### 2. erkamyaman/sleepytoken

夜间用剩余 AI 额度驱动现有 coding agents，推进笔记里的想法。

- 指标：⭐ 1,210 · 📈 近 24h +152 · 🍴 116 · Rust · MIT · 创建于 2026-12-08
- 上榜理由：近 24 小时 +152 Stars；近 3 天 +485 Stars；创建仅 5 天的新项目；近 7 天发布 v1.0.4
- 适合谁：适合已安装并登录 Claude Code、Codex、Gemini CLI 等 coding agents、想用夜间剩余额度推进个人任务的开发者；不适合没有这些订阅或不能让 agent 自动编辑文件的人。
- 留意：MIT 许可，但项目较新；它会让 agents 自动编辑文件并执行命令，采用前应确认各 CLI 的沙箱/权限设置、关闭 paid overage，并注意运行时机器需保持唤醒。
- 链接：[仓库](https://github.com/erkamyaman/sleepytoken) · [最新 Release](https://github.com/erkamyaman/sleepytoken/releases/tag/v1.0.4)

### 3. petergpt/cpp-3d-styles

630 个 C++ 3D 动画风格与 15 部短片，供 agent 改写成新场景。

- 指标：⭐ 1,235 · 📈 日均 +618 · 🍴 135 · C++ · MIT · 创建于 2026-12-12
- 上榜理由：创建以来日均 +618 Stars；创建仅 2 天的新项目；近 7 天发布 v1.0.0
- 适合谁：适合想让 coding agent 快速产出可编辑 C++ 3D 短片、并愿意按风格库改代码的开发者；不适合只想用传统 3D 软件拖拽制作或需要成熟生产支持的人。
- 留意：MIT 覆盖代码、viewer、skill、recipes、示例、文档和原创影片/帧/音轨，但不覆盖第三方素材（如 Apple 的 footage 和 audio）；README 未说明维护状态与兼容性，离线库 1.1 GB、skill 33 MB 也有下载成本。
- 链接：[仓库](https://github.com/petergpt/cpp-3d-styles) · [最新 Release](https://github.com/petergpt/cpp-3d-styles/releases/tag/v1.0.0) · [Homepage](https://cpp-3d-styles.petergostev.chatgpt.site/)

### 4. nightly-labs/openbot

本地优先的桌面工作区，把 Codex、Claude Code 等多个 AI agent 编队协作。

- 指标：⭐ 16,706 · 📈 近 24h +242 · 🍴 1,645 · TypeScript · 创建于 2026-08-13
- 上榜理由：近 24 小时 +242 Stars；近 6 天 +1,615 Stars；近 7 天发布 v0.89.0
- 适合谁：适合已在本地使用多个 CLI agent、希望让它们协作，并能接受高风险权限模型的重度用户；不适合需要严格权限隔离或完全离线运行的团队。
- 留意：License 未声明，采用前需确认授权；README 明确 agent 以 danger-full-access 和 approvalPolicy: never 运行，可读写文件、执行命令、联网并操控内嵌浏览器，仅首次启动时确认一次，需自备份并先读 Security 章节。此外，README 自称 ready for production、几乎每日发版，成熟度与升级风险需自行评估。
- 再次上榜：2026-12-03 推荐过，发布新版本 v0.89.0
- 链接：[仓库](https://github.com/nightly-labs/openbot) · [最新 Release](https://github.com/nightly-labs/openbot/releases/tag/v0.89.0) · [Homepage](https://openbot.run/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 23,349 | 近 24h +3,869 | 2026-12-08 |
| [skuza-oss/vodka](https://github.com/skuza-oss/vodka) | 8,034 | 近 24h +2,318 | 2026-12-13 |
| [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go) | 51,769 | 近 24h +2,484 | 2026-11-15 |
| [tiann/iDroid](https://github.com/tiann/iDroid) | 11,464 | 近 24h +1,460 | 2026-12-13 |
| [stablyai/orca](https://github.com/stablyai/orca) | 179,557 | 近 24h +1,880 | 2026-11-16 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

---
title: "GitHub 热点 2026-11-29｜Reloc：本机虚拟外设定位模拟工具，基于 iAP2/MFi-v3/NMEA 注入坐…"
date: "2026-11-29T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Swift"]
categories: ["日报"]
summary: "今日主推 Reukix/Reloc（近 24h +1,036 Stars），速览 4 个：MROffice、demolab、opengame 等。"
---

> 今日主推 Reukix/Reloc（近 24h +1,036 Stars），速览 4 个：MROffice、demolab、opengame 等。

## 今日主推：[Reukix/Reloc](https://github.com/Reukix/Reloc)

> 本机虚拟外设定位模拟工具，基于 iAP2/MFi-v3/NMEA 注入坐标。

⭐ 2,588 · 📈 近 24h +1,036 · 🍴 552 · Swift · AGPL-3.0 · 创建于 2026-11-26

**为什么是今天**

- 近 24 小时 +1,036 Stars
- 创建仅 3 天的新项目
- 近 7 天发布 v1.0.6

**它解决什么问题**

解决在 iPhone 与 iPad 上无需实体外设、电脑、配对文件、代理回环、VPN 或 Wi-Fi，也能通过本机虚拟外设向系统注入定位的问题。

**和同类相比**

通过 CoreAccessories 创建虚拟外设连接，并完成 iAP2 链路同步、MFi-v3 鉴权与 NMEA 报文下发，而非依赖代理回环；但使用前需要有效的 MFi-v3 凭据。

**适合谁**

适合做外设定位通信协议研究、应用开发调试与自动化测试的 iOS 开发者；不适合需要开箱即用、没有 MFi-v3 凭据或无法接受 AGPL-3.0 的用户。

**最短上手**

```bash
将 MFi-v3 的 certificate.p7b 与 identity.pk8 放入 Reloc/Resources/MFi/
brew install xcodegen
xcodegen generate
xcodebuild build -project Reloc.xcodeproj -scheme Reloc -configuration Release -sdk iphoneos -derivedDataPath build/DerivedData CODE_SIGNING_ALLOWED=NO
```

**采用前留意**

AGPL-3.0 要求修改版本在分发或通过网络提供交互服务时公开完整对应源代码；项目依赖有效 MFi-v3 凭据，且非越狱后台运行受 Jetsam、低电量模式及系统定位缓存与回弹机制影响，长时挂机可能中断。

官方描述：iOS accessory-level location simulator over local loopback (iAP2 / MFi-v3 / NMEA)

链接：[仓库](https://github.com/Reukix/Reloc) · [最新 Release](https://github.com/Reukix/Reloc/releases/tag/v1.0.6)

---

## 速览

### 1. XinaTian/MROffice

浏览器 Office 编辑器，支持 AI 与 MCP 直接编辑真实文件。

- 指标：⭐ 5,481 · 📈 近 24h +466 · 🍴 436 · TypeScript · AGPL-3.0 · 创建于 2026-11-11
- 上榜理由：近 24 小时 +466 Stars；创建 18 天的新项目；近 7 天发布 v0.1.9
- 适合谁：适合需要在 Web 应用中嵌入 Office 编辑器或接入 MCP/AI 文件编辑的开发者与小团队；不适合无法接受 AGPL-3.0 或依赖托管额度与账号体系的场景。
- 留意：许可证为 AGPL-3.0，采用前需评估 copyleft 义务；项目创建于 2026-11-10，成熟度与长期维护 README 未说明，托管和 AI 用量还涉及账号、额度与付费计划。
- 链接：[仓库](https://github.com/XinaTian/MROffice) · [最新 Release](https://github.com/XinaTian/MROffice/releases/tag/v0.1.9) · [Homepage](https://mroffice.ai)

### 2. google-gemini/demolab

Gemini 团队开源 Agent Skills 库，含深度研究与前端设计技能。

- 指标：⭐ 1,749 · 📈 近 24h +807 · 🍴 87 · Unknown · Apache-2.0 · 创建于 2026-10-20
- 上榜理由：近 24 小时 +807 Stars；来自重点官方组织
- 适合谁：适合使用支持 skills/plugin 的 AI coding assistant、希望复用 Gemini 团队研究与前端设计工作流的开发者；不适合需要 Google 官方支持或所用工具不支持 skills 机制的团队。
- 留意：Apache-2.0；README 明确这不是 Google 官方支持产品，且不参与 Google OSS 漏洞奖励计划。仓库创建于 2026-10-20，效果数据为 README 自述评估，依赖与成本 README 未说明，采用前应自行核验兼容性与维护状态。
- 链接：[仓库](https://github.com/google-gemini/demolab)

### 3. nexu-io/opengame

将本地 coding agent 接入开源 AI 游戏工作室，内置 25 个可 remix 模板。

- 指标：⭐ 2,941 · 📈 近 24h +739 · 🍴 451 · TypeScript · Apache-2.0 · 创建于 2026-11-25
- 上榜理由：近 24 小时 +739 Stars；创建仅 3 天的新项目
- 适合谁：适合已有本地 coding agent、想快速 remix 并发布 3D 或 9:16 mini-game 的开发者；不适合只想使用传统 Unity/Unreal 编辑器或需要 README 未说明的成熟商业支持的人。
- 留意：Apache-2.0 许可证较宽松；但本地运行依赖 Node.js 22.18+、Git LFS 和 npm，首次播放/remix 模板会下载资源，发布变现限制与模型/API 成本 README 未说明，采用前需评估项目成熟度。
- 链接：[仓库](https://github.com/nexu-io/opengame)

### 4. nightly-labs/openbot

本地优先的桌面工作台，让多个 AI agent 各占工作区并互相协作。

- 指标：⭐ 12,203 · 📈 近 24h +480 · 🍴 1,182 · TypeScript · 创建于 2026-08-13
- 上榜理由：近 24 小时 +480 Stars；近 6 天 +2,376 Stars；近 7 天发布 v0.81.1
- 适合谁：适合需要长期并行运行多个 CLI agent、并能接受本地全权限执行的开发者；不适合要求逐动作审批、完全离线或非商业授权受限场景的用户。
- 留意：仓库信息中 License 未声明，README 徽章显示为 PolyForm Noncommercial 1.0.0，商用前需先确认授权；项目自称可用于生产但几乎每日发版，且 agent 无审批即可读写文件、执行命令和联网，需做好备份并先阅读 Security 章节。另外它只是 local-first 而非离线可用，各 agent 仍会连接对应厂商服务。
- 再次上榜：2026-11-27 推荐过，发布新版本 v0.81.1
- 链接：[仓库](https://github.com/nightly-labs/openbot) · [最新 Release](https://github.com/nightly-labs/openbot/releases/tag/v0.81.1) · [Homepage](https://openbot.run/)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [trustno1-coder/VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA) | 6,792 | 近 24h +3,852 | 2026-11-28 |
| [mjmirza/app-store-compliance](https://github.com/mjmirza/app-store-compliance) | 8,562 | 今日 +907 | 2026-11-20 |
| [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX) | 24,616 | 近 24h +1,202 | 2026-11-24 |
| [stablyai/orca](https://github.com/stablyai/orca) | 143,696 | 近 24h +1,283 | 2026-11-16 |
| [ersinkoc/phonebox](https://github.com/ersinkoc/phonebox) | 8,320 | 近 24h +647 | 2026-11-25 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

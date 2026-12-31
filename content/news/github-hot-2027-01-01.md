---
title: "GitHub 热点 2027-01-01｜nv-uefi-unlocker：UEFI 预驱动解锁 NVIDIA 显卡算力，无需刷 VBIOS。"
date: "2027-01-01T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 physicsdolphin/nv-uefi-unlocker（今日 +1,777 Stars），速览 4 个：iDroid、firecrawl、magpie 等。"
---

> 今日主推 physicsdolphin/nv-uefi-unlocker（今日 +1,777 Stars），速览 4 个：iDroid、firecrawl、magpie 等。

## 今日主推：[physicsdolphin/nv-uefi-unlocker](https://github.com/physicsdolphin/nv-uefi-unlocker)

> UEFI 预驱动解锁 NVIDIA 显卡算力，无需刷 VBIOS。

⭐ 7,702 · 📈 今日 +1,777 · 🍴 552 · Rust · GPL-2.0 · 创建于 2026-10-26

**为什么是今天**

- GitHub Trending 今日 +1,777 Stars

**它解决什么问题**

它解决 NVIDIA GeForce 显卡出厂 Tensor 路径半速、TPC/GPC 等资源被关闭以及 ReBAR/大 BAR1 等限制，在驱动加载前完成解锁。

**和同类相比**

README 未说明与同类方案的直接对比；其特点是走 UEFI 预驱动链路、从 U 盘启动，不刷 VBIOS，解锁状态在断电后复原，并覆盖 Windows/Linux/Hackintosh 等 EFI 启动系统。

**适合谁**

适合拥有受支持 GTX 16/RTX 20/30/40 显卡、愿意按兼容矩阵尝试的 Windows/Linux/Hackintosh 用户；不适合 Pascal 及更早、GA100、Hopper、RTX 50 等不支持平台或需要永久解锁的用户。

**最短上手**

```bash
README 未说明具体安装/运行命令；需从 U 盘启动，并先查阅 docs/faq.md 与 docs/compatibility.md。
```

**采用前留意**

项目为 GPL-2.0 许可、当前版本 2.3.0-rc7，采用前需核对逐卡兼容矩阵；解锁状态易失且每次引导重放，TPC/GPC 与 ReBAR 等拓扑改动不兼容 S3，部分型号仅支持特定 [REC]/[OFF] 回收。

官方描述：UEFI pre-driver NVIDIA GPU unlocker ( SS+rebar+GPC/TPC etc.) for Windows Linux Hackintosh and all EFI-bootable system (Rust): SEC2 scrubber -> FWSEC/WPR2 -> signed Booter -> general-purpose arbitrary-PLM-attack falcgen-payload. Verified on most RTX 20 30 40 & GTX 16 Series.

Topics：`ad10x` `ada` `ampere` `ga10x` `gpc` `gpu-unlock` `linux` `nv-uefi-unlocker`

链接：[仓库](https://github.com/physicsdolphin/nv-uefi-unlocker) · [最新 Release](https://github.com/physicsdolphin/nv-uefi-unlocker/releases/tag/v2.2.1) · [Homepage](https://physicsdolphin.github.io/nv-uefi-unlocker/tools/tflops-ceiling.html)

---

## 速览

### 1. tiann/iDroid

在 Android 普通应用内原生运行 iOS，无需 root 或刷机，值得关注。

- 指标：⭐ 24,825 · 📈 近 24h +730 · 🍴 2,695 · C++ · GPL-3.0 · 创建于 2026-12-09
- 上榜理由：近 24 小时 +730 Stars；近 7 天 +4,212 Stars；创建 22 天的新项目；近 7 天发布 v0.15.1
- 适合谁：适合具备 arm64 高配 Android 设备、愿意折腾的开发者与极客；不适合 4GB 及以下内存、非支持 GPU 或需要稳定生产使用的用户。
- 留意：许可证为 GPL-3.0；项目明确标注 Work in progress，存在缺失功能和兼容性限制，且 iOS 需要至少 6GB 内存与 50GB 可用空间。固件从 Apple 服务器下载，Apple 软件许可合规由用户自行负责。
- 再次上榜：2026-12-23 推荐过，发布新版本 v0.15.1
- 链接：[仓库](https://github.com/tiann/iDroid) · [最新 Release](https://github.com/tiann/iDroid/releases/tag/v0.15.1) · [Homepage](https://idroid.run/)

### 2. firecrawl/firecrawl

为 AI Agent 提供网页搜索、抓取与交互的开源知识基础设施。

- 指标：⭐ 227,317 · 📈 今日 +1,192 · 🍴 11,851 · TypeScript · AGPL-3.0 · 创建于 2024-04-16
- 上榜理由：GitHub Trending 今日 +1,192 Stars
- 适合谁：适合需要把网页内容转为 Markdown 或结构化数据并接入 AI Agent 的开发者；不适合无法接受 AGPL-3.0 合规要求或需要完全按自身需求自托管的场景。
- 留意：许可证为 AGPL-3.0，自托管和再分发需评估合规义务；Cloud 的搜索、Alexandria、Interact/Agent 等能力及额度依赖托管服务，README 未说明自托管是否覆盖这些完整能力。
- 链接：[仓库](https://github.com/firecrawl/firecrawl) · [最新 Release](https://github.com/firecrawl/firecrawl/releases/tag/v2.11.0) · [Homepage](https://firecrawl.dev)

### 3. yetone/magpie

把多个订阅和 API key 汇聚为本地网关，让任意 Agent 共用并自动切换

- 指标：⭐ 54,028 · 📈 近 24h +356 · 🍴 5,188 · Go · MIT · 创建于 2026-09-24
- 上榜理由：近 24 小时 +356 Stars；近 7 天 +2,070 Stars；近 7 天发布 v0.1.8172
- 适合谁：适合使用多个 agent、多个 provider 或多个账号的人，不适合只用单一 agent 和其官方订阅的人。
- 留意：默认会读取 Claude Code、Codex 等 agent 的登录信息及系统 Keychain 来发现订阅；Prompt 脱敏默认关闭，需在设置中开启。许可为 MIT，README 未说明项目成熟度与兼容性承诺。
- 链接：[仓库](https://github.com/yetone/magpie) · [最新 Release](https://github.com/yetone/magpie/releases/tag/v0.1.8172) · [Homepage](https://usemagpie.ai)

### 4. cheaper-inference/OmniRoute

聚合 541 家 AI 提供方，统一为 OpenAI 兼容端点，支持配额回退。

- 指标：⭐ 98,428 · 📈 近 24h +351 · 🍴 15,808 · TypeScript · MIT · 创建于 2026-02-13
- 上榜理由：近 24 小时 +351 Stars；近 7 天 +2,273 Stars；近 7 天发布 v3.8.56
- 适合谁：适合想用一个 OpenAI-compatible endpoint 接入多家免费或付费模型的个人开发者与小团队，不适合不愿自行注册第三方账号并承担条款与额度变化的人。
- 留意：README 自述 11.8B 月免费 token 包含已结束的优惠，且共享配额可能被重复计算；按共享配额去重后，约为 135M/月，实际额度也会随提供方上下变动。项目创建于 2026-02-13，属较新项目，且这些免费层由第三方提供，需自行注册、提供凭证并遵守各自条款。
- 链接：[仓库](https://github.com/cheaper-inference/OmniRoute) · [最新 Release](https://github.com/cheaper-inference/OmniRoute/releases/tag/v3.8.56) · [Homepage](https://omniroute.online)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [anomalyco/blood](https://github.com/anomalyco/blood) | 32,368 | 近 24h +3,786 | 2026-12-24 |
| [DeadInternetStudios/wet-pixels](https://github.com/DeadInternetStudios/wet-pixels) | 3,793 | 近 24h +2,085 | 2026-12-31 |
| [stablyai/orca](https://github.com/stablyai/orca) | 228,233 | 近 24h +2,437 | 2026-12-17 |
| [0x0funky/agent-sprite-forge](https://github.com/0x0funky/agent-sprite-forge) | 15,902 | 今日 +1,251 | 2026-12-27 |
| [fursonek/smooth](https://github.com/fursonek/smooth) | 14,212 | 近 24h +1,056 | 2026-12-30 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

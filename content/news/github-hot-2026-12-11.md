---
title: "GitHub 热点 2026-12-11｜iDroid：在 Android 应用内原生运行未修改 iOS 的实验项目，无 roo…"
date: "2026-12-11T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "C++"]
categories: ["日报"]
summary: "今日主推 tiann/iDroid（日均 +2,342 Stars），速览 4 个：LangBot、locally-uncensored、quant-trading-math 等。"
---

> 今日主推 tiann/iDroid（日均 +2,342 Stars），速览 4 个：LangBot、locally-uncensored、quant-trading-math 等。

## 今日主推：[tiann/iDroid](https://github.com/tiann/iDroid)

> 在 Android 应用内原生运行未修改 iOS 的实验项目，无 root、无刷机值得关注。

⭐ 4,684 · 📈 日均 +2,342 · 🍴 572 · C++ · GPL-3.0 · 创建于 2026-12-09

**为什么是今天**

- 创建以来日均 +2,342 Stars
- 创建仅 1 天的新项目
- 近 7 天发布 v0.3

**它解决什么问题**

让未修改的 iOS 系统在 Android 手机上以普通应用方式运行，无需 root 或刷机，并可使用触摸、声音、网络和安装 .ipa 应用。

**和同类相比**

其路线是不做 CPU 模拟、也不使用 hypervisor，而由 ikernel 接管 iOS 系统调用；图形上在支持的 GPU 上将 Metal 转译到 Vulkan，否则回退 CPU 渲染。

**适合谁**

适合想体验或研究 iOS on Android、且设备满足 arm64、8GB RAM、50GB 空闲存储等要求的开发者；不适合需要稳定日常使用或设备不满足要求的用户。

**最短上手**

```bash
从 Releases 下载 iDroid-*.apk 并安装
打开 iDroid，按首次设置检查设备并允许进程
获取固件（约 11 GB）并准备
启动 iOS
```

**采用前留意**

项目明确为 Work in progress，存在粗糙边缘和缺失功能；需从 Apple 下载约 11GB 固件并自行遵守 Apple 许可，App Store 下载的加密应用无法运行，GPL-3.0 与商标限制也需注意。

官方描述：Open an app. You're in iOS.

Topics：`android` `ios` `virtual-machine`

链接：[仓库](https://github.com/tiann/iDroid) · [最新 Release](https://github.com/tiann/iDroid/releases/tag/v0.3) · [Homepage](https://idroid.run/)

---

## 速览

### 1. langbot-app/LangBot

开源 IM bot 平台，将 AI agents 接入多聊天平台，统一管理并支持工作流与知识库

- 指标：⭐ 21,681 · 📈 今日 +845 · 🍴 2,034 · Python · Apache-2.0 · 创建于 2022-12-07
- 上榜理由：GitHub Trending 今日 +845 Stars；近 7 天发布 v4.12.1
- 适合谁：适合需要多平台 IM 接入、工作流/知识库/插件编排的团队或个人；不适合只需单平台简单机器人且不需要可视化管理的场景。
- 留意：许可证为 Apache-2.0；采用前需评估自托管/云服务的运维与成本（README 未说明具体成本）、第三方平台接入限制，以及社区维护适配器的稳定性（README 称其不在官方测试覆盖内）。
- 链接：[仓库](https://github.com/langbot-app/LangBot) · [最新 Release](https://github.com/langbot-app/LangBot/releases/tag/v4.12.1) · [Homepage](https://space.langbot.app/cloud)

### 2. PurpleDoubleD/locally-uncensored

本地 AI 一站式桌面应用：聊天、绘图、视频和编码 Agent，免 Docker、免终端

- 指标：⭐ 7,306 · 📈 今日 +1,094 · 🍴 1,044 · TypeScript · AGPL-3.0 · 创建于 2026-03-25
- 上榜理由：GitHub Trending 今日 +1,094 Stars；近 7 天发布 v3.1.6
- 适合谁：适合希望零配置在本机使用 AI 的 Windows、Linux 和 macOS 桌面用户；不适合只使用 Intel Mac，或需要宽松许可证和企业级支持的用户。
- 留意：项目创建于 2026-03-24，较新；Windows 安装包尚无代码签名证书，会出现 SmartScreen 提示，macOS 版为 Beta，且只在单台 Mac 上验证过。采用前需注意 AGPL-3.0 的分发义务：图像需 6–8 GB VRAM，大视频模型需 12 GB 以上；LU Cloud 为付费服务。
- 链接：[仓库](https://github.com/PurpleDoubleD/locally-uncensored) · [最新 Release](https://github.com/PurpleDoubleD/locally-uncensored/releases/tag/v3.1.6) · [Homepage](https://locallyuncensored.com)

### 3. 51bodila/quant-trading-math

量化交易数学教程：10级50公式，配可测试Python函数，适合系统补课。

- 指标：⭐ 3,009 · 📈 日均 +3,009 · 🍴 689 · Python · MIT · 创建于 2026-12-10
- 上榜理由：创建以来日均 +3,009 Stars；创建仅 1 天的新项目
- 适合谁：适合想系统学习量化数学、准备面试或复用公式实现的人；不适合需要开箱即用完整交易/回测系统的人。
- 留意：README 中的函数数量存在不一致（描述写 148，徽章/正文写 152），采用前需核对实际覆盖范围。项目为 MIT 许可且仅依赖 numpy + scipy，但其策略检查明确不能识别 look-ahead bias、遗漏交易成本或 regime change，不应作为实盘有效性的证明。
- 链接：[仓库](https://github.com/51bodila/quant-trading-math) · [Homepage](https://quant-trading-math.fullist.dev)

### 4. Misakago/langcore-live2d-studio

Zero-SDK 浏览器原生 WebGL2 Live2D 工作室，单图拆47层并本地面部追踪。

- 指标：⭐ 1,592 · 📈 日均 +796 · 🍴 141 · TypeScript · AGPL-3.0 · 创建于 2026-12-09
- 上榜理由：创建以来日均 +796 Stars；创建仅 1 天的新项目；近 7 天发布 v1.0.0
- 适合谁：适合想用浏览器/WebGL2 制作 Live2D 风格虚拟角色并关注本地面部追踪的开发者或创作者，不适合必须依赖标准 Live2D SDK、商业素材授权或成熟生产管线的项目。
- 留意：代码为 AGPL-3.0、素材为 CC BY-NC-ND 4.0，商用、修改与分发需分别评估；项目创建于 2026-12-09，README 未说明测试与发布成熟度，且依赖 Nano Banana 3、MediaPipe 等外部能力。
- 链接：[仓库](https://github.com/Misakago/langcore-live2d-studio) · [最新 Release](https://github.com/Misakago/langcore-live2d-studio/releases/tag/v1.0.0) · [Homepage](https://langcore-live2d-studio.togetherconsider.workers.dev)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 172,586 | 近 24h +3,298 | 2026-11-16 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 17,403 | 近 24h +1,599 | 2026-12-08 |
| [larpcity/larp](https://github.com/larpcity/larp) | 15,572 | 近 24h +1,549 | 2026-12-08 |
| [hindsightai/hindsight](https://github.com/hindsightai/hindsight) | 69,621 | 今日 +2,236 | 2026-12-10 |
| [magnitudedev/magnitude](https://github.com/magnitudedev/magnitude) | 16,369 | 今日 +1,750 | 2026-12-08 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

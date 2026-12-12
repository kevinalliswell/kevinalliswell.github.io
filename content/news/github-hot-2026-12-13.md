---
title: "GitHub 热点 2026-12-13｜vodka：Xbox Series 的 Windows D3D12 兼容层与启动器，…"
date: "2026-12-13T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "HLSL"]
categories: ["日报"]
summary: "今日主推 skuza-oss/vodka（近 24h +2,365 Stars），速览 4 个：iDroid、Hentai-Park、simbox 等。"
---

> 今日主推 skuza-oss/vodka（近 24h +2,365 Stars），速览 4 个：iDroid、Hentai-Park、simbox 等。

## 今日主推：[skuza-oss/vodka](https://github.com/skuza-oss/vodka)

> Xbox Series 的 Windows D3D12 兼容层与启动器，注重帧率和显存稳定。

⭐ 5,716 · 📈 近 24h +2,365 · 🍴 580 · HLSL · GPL-3.0 · 创建于 2026-12-07

*2026-12-12 推荐过，因发布新版本 v0.7.0再次上榜。*

**为什么是今天**

- 近 24 小时 +2,365 Stars
- 近 2 天 +4,576 Stars
- 创建仅 6 天的新项目
- 近 7 天发布 v0.7.0

**它解决什么问题**

让用户用自备的 Xbox Series 游戏副本在 Windows 上运行，并改善渲染帧率、VRAM 稳定性和 PC 初始设置。

**和同类相比**

作为 larp 的 Windows x64 独立分支，它把重点放在帧率、VRAM 稳定和 PC 图形运行时集成；取舍是测试以 RTX 为主，AMD RDNA 2+ 为实验性支持。

**适合谁**

适合拥有自备游戏副本、使用 Windows 10/11 x64 且具备指定 D3D12 与 AVX2 硬件的玩家；不适合没有游戏副本、使用未验证 Intel 显卡或需要成熟 Linux/AMD 支持的用户。

**最短上手**

```bash
Get-FileHash -Algorithm SHA256 .\VODKA-Setup.exe
.\VODKA-Setup.exe
启动 vodka-launcher.exe，选择游戏目录并在 Runtimes 安装推荐组件
```

**采用前留意**

许可证为 GPL-3.0；需自备游戏副本并满足 D3D12/AVX2/Agility SDK 等要求，AMD 与 Intel 支持未完全验证，Linux 仍属预览且需完整测试。GUI 还依赖 WebView2，运行时组件需另行下载。

官方描述：VODKA — high-performance Windows D3D12 Xbox Series compatibility layer and desktop launcher by skuza. Community: https://fluxer.gg/KWtkSeP9

链接：[仓库](https://github.com/skuza-oss/vodka) · [最新 Release](https://github.com/skuza-oss/vodka/releases/tag/v0.7.0)

---

## 速览

### 1. tiann/iDroid

在 Android 上以普通 App 原生运行未修改 iOS 的实验项目

- 指标：⭐ 10,004 · 📈 近 24h +2,031 · 🍴 1,070 · C++ · GPL-3.0 · 创建于 2026-12-09
- 上榜理由：近 24 小时 +2,031 Stars；近 2 天 +5,320 Stars；创建仅 3 天的新项目；近 7 天发布 v0.6
- 适合谁：适合想在高端 arm64 机型或 Apple Silicon Docker 上尝鲜、研究系统兼容层与 GPU 翻译的开发者；不适合追求稳定日常使用或设备不满足内存/存储要求的人。
- 留意：许可证为 GPL-3.0；项目明确标注 work in progress，存在粗糙边缘与缺失功能（见 KNOWN-ISSUES.md）。运行时需 8 GB RAM、约 50 GB 空闲存储并从 Apple 服务器下载约 11 GB 固件，固件属 Apple 软件、遵守其许可的责任在用户。
- 再次上榜：2026-12-11 推荐过，发布新版本 v0.6
- 链接：[仓库](https://github.com/tiann/iDroid) · [最新 Release](https://github.com/tiann/iDroid/releases/tag/v0.6) · [Homepage](https://idroid.run/)

### 2. twobirdsfly/Hentai-Park

成人内容跨站聚合客户端，Android 手机版最成熟

- 指标：⭐ 9,764 · 📈 今日 +1,638 · 🍴 1,241 · TypeScript · AGPL-3.0 · 创建于 2026-10-11
- 上榜理由：GitHub Trending 今日 +1,638 Stars；近 7 天发布 v0.15.6
- 适合谁：适合能自行处理站点登录与代理、以 Android 手机为主的成年用户；不适合需要多端自动同步或开箱即用桌面端的人。
- 留意：采用 AGPL-3.0，修改后分发需按同许可证开源；项目明确只有 Android 手机版推荐日常使用，平板、iOS、Windows 等仍属原型验证，站点更新可能要求先升级应用。内容来自第三方站点且备份未加密，需自行承担合规、地区法律与隐私风险。
- 链接：[仓库](https://github.com/twobirdsfly/Hentai-Park) · [最新 Release](https://github.com/twobirdsfly/Hentai-Park/releases/tag/v0.15.6)

### 3. anshpay/simbox

Linux 上统一跑 Apple 模拟器与 macOS KVM 的开源 CLI

- 指标：⭐ 2,852 · 📈 近 24h +924 · 🍴 264 · Python · MIT · 创建于 2026-12-08
- 上榜理由：近 24 小时 +924 Stars；创建仅 4 天的新项目；近 7 天发布 v0.1.1
- 适合谁：适合希望在 Linux 上做 Apple 模拟器、SwiftUI/XCTest 或 macOS 虚拟机验证的开发者；不适合必须遵守 Apple 官方硬件/许可流程或无法接受 KVM/Vulkan 依赖的团队。
- 留意：README 明确警告 Apple 限制 Xcode/SDK 仅可在 Apple 硬件 macOS 上使用，并禁止在非 Apple 主机运行 macOS，违规可能影响应用审核、证书和开发者会员资格；此外 MIT 许可证不消除这些平台限制，且项目依赖 KVM/Vulkan 等环境。
- 链接：[仓库](https://github.com/anshpay/simbox) · [最新 Release](https://github.com/anshpay/simbox/releases/tag/v0.1.1)

### 4. cloudflare/security-audit-skill

把编码 agent 变成安全审计员、多阶段审计并独立复核每条发现的 skill

- 指标：⭐ 86,261 · 📈 今日 +1,418 · 🍴 6,252 · JavaScript · MIT · 创建于 2026-06-18
- 上榜理由：GitHub Trending 今日 +1,418 Stars
- 适合谁：适合已使用支持 sub-agent 的编码 agent（OpenCode、Claude Code、Codex、Pi 等）且想给单仓库做安全审计或 CI 复核的团队；不适合没有 Node.js 18+ 与 git 环境、或期望直接拿到可复现漏洞证明的人。
- 留意：成本与耗时需先评估：README 称中等仓库在 effort medium 下约 1-2.5 小时、17-51 美元，且两次运行发现的缺陷不同，重要代码建议跑两遍。findings 未经执行验证，需人工确认；Codex、Pi 等 harness 的部分组合 README 标注尚未测试。许可证为 MIT，项目成熟度 README 未说明。
- 链接：[仓库](https://github.com/cloudflare/security-audit-skill)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 177,677 | 近 24h +1,990 | 2026-11-16 |
| [mksglu/context-mode](https://github.com/mksglu/context-mode) | 37,861 | 今日 +1,273 | 2026-12-12 |
| [langbot-app/LangBot](https://github.com/langbot-app/LangBot) | 23,877 | 今日 +926 | 2026-12-11 |
| [wrong-nebula/sculta](https://github.com/wrong-nebula/sculta) | 19,480 | 近 24h +1,043 | 2026-12-08 |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 210,541 | 今日 +1,110 | 2026-11-27 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

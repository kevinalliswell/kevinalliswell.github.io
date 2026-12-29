---
title: "GitHub 热点 2026-12-30｜smooth：Rust 写的 Windows 11 shell，玻璃岛栏与 pill…"
date: "2026-12-30T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 fursonek/smooth（近 24h +1,406 Stars），速览 4 个：freefall、gflow4ai、PocketNT 等。"
---

> 今日主推 fursonek/smooth（近 24h +1,406 Stars），速览 4 个：freefall、gflow4ai、PocketNT 等。

## 今日主推：[fursonek/smooth](https://github.com/fursonek/smooth)

> Rust 写的 Windows 11 shell，玻璃岛栏与 pill 值得看

⭐ 11,991 · 📈 近 24h +1,406 · 🍴 1,321 · Rust · GPL-3.0 · 创建于 2026-12-25

*2026-12-27 推荐过，因发布新版本 v0.7.1再次上榜。*

**为什么是今天**

- 近 24 小时 +1,406 Stars
- 近 4 天 +9,430 Stars
- 创建仅 5 天的新项目
- 近 7 天发布 v0.7.1

**它解决什么问题**

它用一个原生 Rust 程序替代 Windows 11 的任务栏、开始菜单、Alt+Tab 和快速设置，减少浏览器引擎、后台服务与账号依赖。

**和同类相比**

README 未与其他同类方案作对比；其特点是按功能拆成玻璃岛栏，并用可展开的 pill 承载媒体、剪贴板、通知和搜索等交互。

**适合谁**

适合愿意在 Windows 11 上尝鲜、能接受早期软件的用户；不适合需要稳定生产环境或非 Windows 11 的用户。

**最短上手**

```bash
从 Releases 下载最新版本并启动
smooth --try
README 未给出安装命令；该命令会在原生任务栏旁运行且不做更改
```

**采用前留意**

项目处于 0.7 早期阶段，README 明确提示会有粗糙之处；采用前还需评估 GPL-3.0 许可证与仅支持 Windows 11 的约束。

官方描述：A bar, home panel, Start and window switcher for Windows 11, written in Rust

链接：[仓库](https://github.com/fursonek/smooth) · [最新 Release](https://github.com/fursonek/smooth/releases/tag/v0.7.1)

---

## 速览

### 1. walidboulanouar/freefall

开源语音+屏幕代理，可接任意模型，边说边操作桌面。

- 指标：⭐ 46,998 · 📈 近 24h +744 · 🍴 7,696 · Python · MIT · 创建于 2026-12-15
- 上榜理由：近 24 小时 +744 Stars；近 7 天 +6,855 Stars；创建 14 天的新项目；近 7 天发布 v0.4.0
- 适合谁：适合使用 Apple silicon、macOS 14+，并希望用自有模型控制桌面的用户；不适合 Intel Mac 用户或需要稳定正式版 Windows/Linux 的用户。
- 留意：项目仍为 0.4.0，Windows/Linux 是 preview，Mac 应用为 ad-hoc 签名且 DMG 首次打开需手动放行，Windows/Linux 安装包也未签名。使用时会把屏幕和语音发送给所选模型，需自行确认隐私、权限与数据去向。
- 再次上榜：2026-12-18 推荐过，发布新版本 v0.4.0
- 链接：[仓库](https://github.com/walidboulanouar/freefall) · [最新 Release](https://github.com/walidboulanouar/freefall/releases/tag/v0.4.0) · [Homepage](freefall.run)

### 2. andrew-babo/gflow4ai

开源 Windows 工具，让 Agent 用你的 Flow 账号生成图像视频

- 指标：⭐ 2,062 · 📈 日均 +2,062 · 🍴 40 · TypeScript · MIT · 创建于 2026-12-29
- 上榜理由：创建以来日均 +2,062 Stars；创建仅 0 天的新项目
- 适合谁：适合需要在 Windows 上用自己 Google Flow 账号让 Agent 生成并管理图像/视频的开发者或自动化用户；不适合要求 Google 官方支持、跨平台或不愿承担账号自动化风险的人。
- 留意：项目为 MIT 许可，但处于 public beta（0.5.15），安装包未签名，且仅支持 Windows 10/11 x64 并依赖 Chrome；它独立于 Google，自动化使用 Google Flow 可能违反 Google 条款并导致账号受限，生成消耗的是你账号自己的 credits。
- 链接：[仓库](https://github.com/andrew-babo/gflow4ai) · [Homepage](https://gflow4ai.andrewbabo.com)

### 3. everettjf/PocketNT

用户态 NT 内核让 Android 无需虚拟机运行 Windows 程序

- 指标：⭐ 2,368 · 📈 近 24h +654 · 🍴 154 · C++ · GPL-3.0 · 创建于 2026-12-26
- 上榜理由：近 24 小时 +654 Stars；近 2 天 +1,115 Stars；创建仅 3 天的新项目；近 7 天发布 v0.2.13
- 适合谁：适合愿意在 arm64 Android 设备上尝鲜、自备 Windows 11 许可证并能反馈问题的开发者；不适合需要稳定兼容、生产安全或使用非 arm64/Android 10 以下设备的用户。
- 留意：GPL-3.0 许可证；项目仍年轻，README 称只在 Pixel 10 Pro 上测试且许多程序尚不能启动，并需自备 Windows 11 许可证与约 14 GB 空间。安全上不强制执行 Windows 自身边界，浏览器 sandbox 保护也较弱，不应打开不可信内容。
- 链接：[仓库](https://github.com/everettjf/PocketNT) · [最新 Release](https://github.com/everettjf/PocketNT/releases/tag/v0.2.13) · [Homepage](https://pocketnt.com)

### 4. zhinea/tinydroid

无虚拟机 Android 兼容层，主打 50MB 内存运行 Android 11 应用。

- 指标：⭐ 2,189 · 📈 日均 +1,094 · 🍴 271 · C · 创建于 2026-12-28
- 上榜理由：创建以来日均 +1,094 Stars；创建仅 1 天的新项目；近 7 天发布 v0.11.5
- 适合谁：适合想低资源试用或开发 Android 应用的个人用户与开发者，不适合依赖 Google 服务、摄像头/蓝牙、32 位库或需要商业授权的团队。
- 留意：项目仍属实验性，README 称 368 个 F-Droid 应用中 20 个完全不工作，且 Windows 版本未签名、可能触发 Defender 警告；仓库元数据未声明 License，README 注明 PolyForm Noncommercial 1.0.0、商业使用需付费，并默认每日上报运行情况。
- 链接：[仓库](https://github.com/zhinea/tinydroid) · [最新 Release](https://github.com/zhinea/tinydroid/releases/tag/v0.11.5)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [anomalyco/blood](https://github.com/anomalyco/blood) | 23,052 | 近 24h +3,152 | 2026-12-24 |
| [0x0funky/agent-sprite-forge](https://github.com/0x0funky/agent-sprite-forge) | 12,916 | 今日 +2,028 | 2026-12-27 |
| [stablyai/orca](https://github.com/stablyai/orca) | 222,873 | 近 24h +2,971 | 2026-12-17 |
| [thisnick/agent-wechat](https://github.com/thisnick/agent-wechat) | 5,091 | 今日 +1,875 | 2026-12-29 |
| [BitterSecurity/Decepticon](https://github.com/BitterSecurity/Decepticon) | 30,294 | 今日 +2,514 | 2026-12-16 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

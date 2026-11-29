---
title: "GitHub 热点 2026-11-30｜VIctory-NVIDIA：面向 NVIDIA RTX 调优的 Xbox Series 兼容层，可开…"
date: "2026-11-30T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 trustno1-coder/VIctory-NVIDIA（近 24h +2,469 Stars），速览 4 个：100x-engineer-skill、phonebox、rust-anything 等。"
---

> 今日主推 trustno1-coder/VIctory-NVIDIA（近 24h +2,469 Stars），速览 4 个：100x-engineer-skill、phonebox、rust-anything 等。

## 今日主推：[trustno1-coder/VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA)

> 面向 NVIDIA RTX 调优的 Xbox Series 兼容层，可开 DLSS 帧生成。

⭐ 9,261 · 📈 近 24h +2,469 · 🍴 2,885 · Rust · GPL-3.0 · 创建于 2026-11-26

*2026-11-28 推荐过，因发布新版本 v2026.11.29.05再次上榜。*

**为什么是今天**

- 近 24 小时 +2,469 Stars
- 近 2 天 +6,321 Stars
- 创建仅 3 天的新项目
- 近 7 天发布 v2026.11.29.05

**它解决什么问题**

让玩家在 Windows PC 上运行自己 dump 的 Xbox Series 版游戏（v1.0.2.1，game_scarlett_master.exe），并在 RTX 显卡上启用 DLSS 超分与帧生成。

**和同类相比**

把多个仓库合并成一个 victory.exe，内置 F1 设置菜单与 F3 统计面板；帧生成按卡分级：RTX 40/50 用 DLSS FG，RTX 20/30 退回 FSR 3 或需可选加载第三方 MFG Unlocker mod（README 称未自行测试）。取舍是程序本身不含任何游戏文件与 NVIDIA/AMD 文件，首次启动需联网下载并校验签名。

**适合谁**

适合已有自己游戏 dump、Windows 10/11 且具备 32GB 内存、SSD 与 RTX 显卡并愿意折腾的玩家；不适合无法自备 dump、使用非 NVIDIA 显卡或期望开箱即用的人。

**最短上手**

```bash
从 releases/latest 下载 victory.exe
放入 game_scarlett_master.exe 所在目录
双击 victory.exe 运行
```

**采用前留意**

许可证为 GPL-3.0，仓库创建于 2026-11-25、版本迭代很密；依赖 NVIDIA/AMD 官方 DLL 及 Microsoft D3D12 Agility SDK 的在线下载，可选 MFG Unlocker 为第三方 mod 且 README 称未在 RTX 20/30 上实测。README 未说明游戏 dump 的来源与合规性，且不含任何游戏文件。

官方描述：VIctory (Xbox Series compatibility layer) tuned for NVIDIA RTX cards: Series X at 2560x1440 with DLSS, about 26-30 fps on an RTX 5070, DLSS frame generation 2x-6x, an F1 settings menu and F3 stats panel, open water without dark blocks. Built on many repos combined into one. No game files or NVIDIA files included.

Topics：`compatibility-layer` `directx-12` `dlss` `frame-generation` `nvidia` `rust`

链接：[仓库](https://github.com/trustno1-coder/VIctory-NVIDIA) · [最新 Release](https://github.com/trustno1-coder/VIctory-NVIDIA/releases/tag/v2026.11.29.05)

---

## 速览

### 1. DeadInternetStudios/100x-engineer-skill

把编码 Agent 的工作拆块并形式化验证，减少“几乎可用”。

- 指标：⭐ 2,295 · 📈 近 24h +551 · 🍴 294 · JavaScript · MIT · 创建于 2026-11-23
- 上榜理由：近 24 小时 +551 Stars；创建仅 6 天的新项目；近 7 天发布 v0.1.3
- 适合谁：适合使用 Claude Code、Cursor、Codex 或 Pi、希望为关键代码增加可检查验证的开发者；不适合只想轻量补全或不愿维护验证 ledger 的团队。
- 留意：项目为 beta，依赖 Node ≥22，采用前需评估成熟度；README 中的 PR 数、回滚率等为作者自述，未见独立验证。验证可被关闭或降级为 bounded/sampled，布局与文案仅能记录 waiver，不能视为全量正确性保证。
- 链接：[仓库](https://github.com/DeadInternetStudios/100x-engineer-skill) · [最新 Release](https://github.com/DeadInternetStudios/100x-engineer-skill/releases/tag/v0.1.3)

### 2. ersinkoc/phonebox

旧 Android 手机变桌面控制面板与触控 deck，USB/Wi-Fi 本地连接，无需云。

- 指标：⭐ 8,939 · 📈 近 24h +619 · 🍴 962 · JavaScript · MIT · 创建于 2026-11-08
- 上榜理由：近 24 小时 +619 Stars；近 6 天 +3,502 Stars；创建 22 天的新项目；近 7 天发布 v0.10.1
- 适合谁：适合想把旧 Android 手机改造成本地桌面面板、监控 PC 或控制 AI 编码会话的 Windows/Linux/macOS 用户；不适合需要 iOS 完整功能或不愿安装非应用商店 APK/启用 USB 调试的人。
- 留意：采用前注意 Windows release agent 尚未签名，可能被 SmartScreen/杀毒软件警告或拦截；Android APK 仅从本仓库 release 获取，iOS 端为实验性且无 release。项目为 MIT 许可证，但成熟度与长期维护需自行评估。
- 再次上榜：2026-11-25 推荐过，发布新版本 v0.10.1
- 链接：[仓库](https://github.com/ersinkoc/phonebox) · [最新 Release](https://github.com/ersinkoc/phonebox/releases/tag/v0.10.1) · [Homepage](https://ersinkoc.github.io/phonebox/)

### 3. erkamyaman/rust-anything

逐步把应用重写为 Rust，并用录制行为做门禁校验的迁移工具。

- 指标：⭐ 11,544 · 📈 近 24h +410 · 🍴 956 · Rust · Apache-2.0 · 创建于 2026-11-16
- 上榜理由：近 24 小时 +410 Stars；近 7 天 +3,577 Stars；创建 13 天的新项目；近 7 天发布 v5.0.2
- 适合谁：适合拥有多语言存量代码库、希望逐步迁移到 Rust 并接受 agent 辅助的团队；不适合期待零配置全自动迁移，或无法在受控环境运行原应用的人。
- 留意：record 会运行原应用的真实代码，README 明确要求使用副本并指向测试数据库；同时 macOS 无内存限制、Linux 沙箱路径尚未实际运行。仓库标注 Apache-2.0，但 README 徽章写 MIT OR Apache-2.0，采用前需确认许可证。
- 再次上榜：2026-11-26 推荐过，发布新版本 v5.0.2
- 链接：[仓库](https://github.com/erkamyaman/rust-anything) · [最新 Release](https://github.com/erkamyaman/rust-anything/releases/tag/v5.0.2) · [Homepage](https://rustanything.ai)

### 4. gary23w/f-ck_data_brokers

单文件 Python 脚本，代你向 600+ 数据经纪商发删除与退出请求

- 指标：⭐ 1,909 · 📈 近 24h +591 · 🍴 212 · Python · MIT · 创建于 2026-11-27
- 上榜理由：近 24 小时 +591 Stars；创建仅 3 天的新项目
- 适合谁：适合愿意动手、能接受命令行与邮件往来的隐私关注者；不适合希望完全托管、不想处理回复与表单的人。
- 留意：项目创建于 2026-11-26，成熟度与长期维护情况 README 未说明，法律效果也因所在司法辖区而异，需自行核实；使用自动发信需提供邮箱 app password（README 称为一次性使用、不保存），并注意经纪商可能要求 ID 照片等额外个人信息。
- 链接：[仓库](https://github.com/gary23w/f-ck_data_brokers) · [Homepage](https://agent.garrettstimpson.ca/remove)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [google-gemini/demolab](https://github.com/google-gemini/demolab) | 2,975 | 近 24h +1,226 | 2026-11-29 |
| [stablyai/orca](https://github.com/stablyai/orca) | 145,034 | 近 24h +1,338 | 2026-11-16 |
| [mjmirza/app-store-compliance](https://github.com/mjmirza/app-store-compliance) | 9,154 | 今日 +717 | 2026-11-20 |
| [Reukix/Reloc](https://github.com/Reukix/Reloc) | 3,251 | 近 24h +663 | 2026-11-29 |
| [alesha-pro/llm.asm](https://github.com/alesha-pro/llm.asm) | 3,676 | 近 24h +764 | 2026-11-28 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

---
title: "GitHub 热点 2026-12-03｜mandy：GTA VI Xbox Series 版在 Windows PC 上的移…"
date: "2026-12-03T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 ProjectLeonida/mandy（近 24h +766 Stars），速览 4 个：nod、ui-ux-pro-max-skill、openbot 等。"
---

> 今日主推 ProjectLeonida/mandy（近 24h +766 Stars），速览 4 个：nod、ui-ux-pro-max-skill、openbot 等。

## 今日主推：[ProjectLeonida/mandy](https://github.com/ProjectLeonida/mandy)

> GTA VI Xbox Series 版在 Windows PC 上的移植运行时，开放世界已可玩

⭐ 5,163 · 📈 近 24h +766 · 🍴 1,120 · Python · GPL-3.0 · 创建于 2026-11-24

**为什么是今天**

- 近 24 小时 +766 Stars
- 近 5 天 +2,513 Stars
- 创建 8 天的新项目

**它解决什么问题**

让拥有 Xbox Series 版 GTA VI 的玩家在 Windows PC 上运行自己的游戏副本：主机 CPU 同为 x86-64，游戏代码原生化运行，重新实现主机系统软件，并把主机的图形程序翻译给 PC 显卡。

**和同类相比**

README 未说明与同类方案的对比；其特点是在本机构建 D3D12 运行时（leonida.exe，源自 VIctory 及其分支）并自行翻译 shader，因此不需要大型 shader/资源构建，也不需要第二套运行时；取舍是性能只到约主机一半帧率，尚未达到稳定 30 帧的目标。

**适合谁**

适合持有可读的 Xbox Series 1.0.2.1 游戏包、具备 Rust 与 Visual Studio 2022 构建环境、能接受 14–18 fps 的技术型玩家；不适合想要开箱即用或稳定高帧率体验的人。

**最短上手**

```bash
git clone https://github.com/ProjectLeonida/mandy
d3d12\Get-NVIDIA-DLSS.cmd   # NVIDIA 显卡可选，启用 DLSS 与帧生成
Launcher.bat   # 按 PLAY；或运行下一行
powershell -ExecutionPolicy Bypass -File scripts\play-d3d12.ps1 -Game "D:\path\to\your\package"
```

**采用前留意**

许可证为 GPL-3.0；项目处于早期，README 自述的渲染帧率仅约 16–18 fps（AMD 约 14–16），剧情推进程度与会话时长均未测量。仓库不含游戏、密钥或可执行文件，需自备游戏副本；首次启动要在本机构建运行时并翻译全部 shader，Windows 10 还需额外获取 D3D12 Agility SDK。

官方描述：A continuation of Leonida, the Xbox > PC port interface for GTA VI

链接：[仓库](https://github.com/ProjectLeonida/mandy) · [Homepage](https://leonida.now)

---

## 速览

### 1. n8n-io/nod

n8n 出品的开源个人 agent，自带浏览器在你本机跑完网页杂活

- 指标：⭐ 6,250 · 📈 近 24h +378 · 🍴 906 · TypeScript · Apache-2.0 · 创建于 2026-09-25
- 上榜理由：近 24 小时 +378 Stars；近 6 天 +2,265 Stars；近 7 天发布 nod-v0.10.7
- 适合谁：适合愿意在 macOS 或 Windows 上自托管、需要浏览器自动化的个人用户；不适合要求生产级稳定性或不愿把网页操作权限交给 agent 的人。
- 留意：README 标注为 research preview，成熟度和接口稳定性有限；使用需授权 Gmail、Calendar、Slack、Notion 及网站登录态，并依赖第三方模型 provider。License 为 Apache-2.0。
- 链接：[仓库](https://github.com/n8n-io/nod) · [最新 Release](https://github.com/n8n-io/nod/releases/tag/nod-v0.10.7) · [Homepage](https://nod.n8n.io/)

### 2. nextlevelbuilder/ui-ux-pro-max-skill

面向多平台 UI/UX 的 AI skill，内置设计系统生成与风格检索。

- 指标：⭐ 157,595 · 📈 近 24h +659 · 🍴 16,606 · Python · MIT · 创建于 2025-11-30
- 上榜理由：近 24 小时 +659 Stars；近 7 天 +3,411 Stars
- 适合谁：适合使用 Claude Code、Cursor、Copilot 等 AI 工具并需要快速产出 UI/UX 方案的开发者或设计师；不适合不接入 AI 工具、只依赖手工设计流程的人。
- 留意：项目创建于 2025-11-30，README 未说明长期维护计划和依赖成本；生成的设计系统需人工验证可访问性与需求匹配。License 为 MIT。
- 链接：[仓库](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) · [最新 Release](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/releases/tag/v2.15.0) · [Homepage](https://www.uupm.cc/)

### 3. nightly-labs/openbot

本地优先桌面工作区，让多个 CLI agent 持久协作并共享队列与浏览器。

- 指标：⭐ 13,730 · 📈 近 24h +372 · 🍴 1,306 · TypeScript · 创建于 2026-08-13
- 上榜理由：近 24 小时 +372 Stars；近 6 天 +2,486 Stars；近 7 天发布 v0.82.0
- 适合谁：适合需要本地多 agent 协作、任务队列和浏览器自动化的开发者或重度 CLI 用户；不适合要求严格逐操作审批、需要商用许可或无法备份关键文件的团队。
- 留意：README 明确警告 agent 以 danger-full-access 和 approvalPolicy: never 运行，可读写文件、执行命令、联网并控制浏览器，首次同意后没有逐操作确认；只应运行可信任务并做好备份。许可证存在不一致：仓库信息为未声明，README 徽章写 PolyForm Noncommercial 1.0.0，商用前需核实 LICENSE。
- 再次上榜：2026-11-29 推荐过，发布新版本 v0.82.0
- 链接：[仓库](https://github.com/nightly-labs/openbot) · [最新 Release](https://github.com/nightly-labs/openbot/releases/tag/v0.82.0) · [Homepage](https://openbot.run/)

### 4. mxhm11cr/WSM

在 Windows 桌面运行 macOS 应用的虚拟化运行时，支持独立 app 窗口。

- 指标：⭐ 704 · 📈 日均 +704 · 🍴 53 · C++ · 创建于 2026-12-02
- 上榜理由：创建以来日均 +704 Stars；创建仅 0 天的新项目；近 7 天发布 v0.2.1
- 适合谁：适合需要在 Windows 工作流中使用受支持 macOS app 的开发者或用户；不适合要求完整 macOS 兼容性、无虚拟化/Vulkan 环境或不愿承担未声明许可证风险的人。
- 留意：License 未声明，采用前需确认授权；项目为 0.2.1，README 明确兼容性因 app 而异，且源码构建配置尚不可移植。运行依赖硬件虚拟化、Vulkan GPU、至少 6GB RAM 和约 18.7GB 磁盘，并需从 Apple 下载 macOS。
- 链接：[仓库](https://github.com/mxhm11cr/WSM) · [最新 Release](https://github.com/mxhm11cr/WSM/releases/tag/v0.2.1)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 151,556 | 近 24h +2,199 | 2026-11-16 |
| [elementalsouls/Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) | 33,092 | 今日 +1,593 | 2026-11-19 |
| [yetone/magpie](https://github.com/yetone/magpie) | 44,873 | 近 24h +524 | 2026-11-28 |
| [ersinkoc/phonebox](https://github.com/ersinkoc/phonebox) | 10,712 | 近 24h +649 | 2026-11-30 |
| [zhouxiaoka/autoclip](https://github.com/zhouxiaoka/autoclip) | 20,948 | 今日 +793 | 2026-11-21 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

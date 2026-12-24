---
title: "GitHub 热点 2026-12-25｜ZDTaichu5.1-4B：开源4B具身多模态模型，统一物理世界理解与长程机器人动作。"
date: "2026-12-25T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Python"]
categories: ["日报"]
summary: "今日主推 Taichu-AI/ZDTaichu5.1-4B（近 24h +1,781 Stars），速览 4 个：t3code、skyfall、ACE-Music-V1-Flash 等。"
---

> 今日主推 Taichu-AI/ZDTaichu5.1-4B（近 24h +1,781 Stars），速览 4 个：t3code、skyfall、ACE-Music-V1-Flash 等。

## 今日主推：[Taichu-AI/ZDTaichu5.1-4B](https://github.com/Taichu-AI/ZDTaichu5.1-4B)

> 开源4B具身多模态模型，统一物理世界理解与长程机器人动作。

⭐ 2,518 · 📈 近 24h +1,781 · 🍴 2 · Python · Apache-2.0 · 创建于 2026-12-18

**为什么是今天**

- 近 24 小时 +1,781 Stars
- 创建仅 6 天的新项目

**它解决什么问题**

面向物理世界理解与长程具身动作：模型接收文本、单/多视角图像和视频，输出自然语言推理、结构化动作计划及可执行 Python 机器人控制程序。它还通过 PyRUA 连接仿真与真实双臂机器人，处理空间推理、长程规划与执行失败后的闭环恢复。

**和同类相比**

用单套 4B 权重统一 VLA 工具调用与 Direct EEF Control，并跨 LIBERO-PRO、RoboTwin 2.0、RoboCasa365、RoboDojo 四套仿真及真实机器人；Code as Policy 把子目标与动作写成可执行 Python，并按视觉反馈重规划。与更大参数模型相比，README 强调其在 4B 规模下的空间与具身基准表现，但复现与第三方评测仍待验证。

**适合谁**

适合从事具身智能、VLA 和机器人长程任务研究、并希望基于开源权重、SFT/RL 数据与训练管线做二次开发的团队；不适合需要开箱即用部署文档或缺少仿真/机器人环境的个人开发者。

**最短上手**

```bash
README 未说明（提供的 README 在 Quick Start 段落前被截断）
```

**采用前留意**

许可证为 Apache-2.0，较宽松；但项目创建于 2026-12，README 未说明硬件要求、安装步骤与完整复现细节，权重需从 Hugging Face/ModelScope 获取。基准成绩为项目 README 自述，采用前应验证部署成本与真实环境可用性，并对自述基准做独立复现。

官方描述：ZDTaichu5.1-4B: A Multimodal Foundation Model for Physical World Understanding and Long-Horizon Embodied Action

链接：[仓库](https://github.com/Taichu-AI/ZDTaichu5.1-4B) · [Homepage](https://taichu-ai.github.io/ZDTaichu5.1-4B/)

---

## 速览

### 1. pingdotgg/t3code

开源编码 agent 控制平面，桌面手机统一调度多 agent。

- 指标：⭐ 110,927 · 📈 今日 +1,050 · 🍴 18,348 · TypeScript · MIT · 创建于 2026-02-09
- 上榜理由：GitHub Trending 今日 +1,050 Stars；近 7 天发布 v0.1.17
- 适合谁：适合已在本机安装并登录 Claude Code、Codex 等 agent，且希望从桌面或手机远程跟进、审批和做 Git 操作的开发者；不适合期待平台代售 token 或不能自行配置远程访问的人。
- 留意：仓库创建于 2026-02-08，成熟度与长期维护需自行评估；采用前需确保目标机器已安装并登录至少一个 agent，远程访问也需按文档配置。MIT 仅覆盖源码，T3 Code 名称、商标和品牌不得在 fork 中暗示官方身份。
- 链接：[仓库](https://github.com/pingdotgg/t3code) · [最新 Release](https://github.com/pingdotgg/t3code/releases/tag/v0.1.17) · [Homepage](https://t3.codes)

### 2. PycKamil/skyfall

本地优先的 macOS 桌面代理：读屏、本地规划，动作前先确认。

- 指标：⭐ 2,637 · 📈 近 24h +843 · 🍴 170 · Swift · MIT · 创建于 2026-12-20
- 上榜理由：近 24 小时 +843 Stars；创建仅 5 天的新项目；近 7 天发布 v0.3.3
- 适合谁：适合重视数据留在本机、愿意在 Apple silicon 与 macOS 27+ 上尝鲜的开发者；不适合需要稳定版本或使用旧系统、非 Apple silicon 的用户。
- 留意：项目为 alpha，依赖 LiteRT-LM nightly 与 Apple Core AI，可能在获授权应用里执行错误点击或输入；首次需下载约 3.2GB 模型。仓库元数据为 MIT，README 徽章写 MIT/Apache-2.0，采用前需核对。
- 链接：[仓库](https://github.com/PycKamil/skyfall) · [最新 Release](https://github.com/PycKamil/skyfall/releases/tag/v0.3.3) · [Homepage](https://skyfallmac.github.io/)

### 3. ACE-Music/ACE-Music-V1-Flash

本地生成整首歌并可边生成边播放的开源模型与工具链

- 指标：⭐ 8,015 · 📈 近 24h +749 · 🍴 393 · Python · Apache-2.0 · 创建于 2026-12-11
- 上榜理由：近 24 小时 +749 Stars；近 7 天 +4,269 Stars；创建 13 天的新项目；近 7 天发布 v0.4.0
- 适合谁：适合希望在本地生成、编辑旋律与和弦、拆分 stems，并需要桌面端、CLI 或 HTTP API 的开发者与创作者；不适合无法满足约 13 GB 磁盘和至少 8 GB GPU 内存要求，或只想使用纯云端服务的人。
- 留意：Apache-2.0 许可覆盖仓库代码，但模型权重及 README 提到的 audio.cpp、图像/视频模型等第三方组件的许可与商用限制 README 未说明，采用前需核实。项目创建时间较近，长期维护和稳定性 README 未说明；首次运行还会下载模型并占用约 13 GB 磁盘，硬件要求从 8 GB GPU 内存起。
- 再次上榜：2026-12-18 推荐过，发布新版本 v0.4.0
- 链接：[仓库](https://github.com/ACE-Music/ACE-Music-V1-Flash) · [最新 Release](https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/tag/v0.4.0) · [Homepage](https://acemusic.ai)

### 4. wrong-nebula/sculta

纯 Rust 无头 3D 建模引擎，自带 CLI 与 MCP，面向 AI agent

- 指标：⭐ 37,515 · 📈 近 24h +697 · 🍴 2,890 · Rust · GPL-3.0 · 创建于 2026-12-03
- 上榜理由：近 24 小时 +697 Stars；近 7 天 +6,284 Stars；创建 22 天的新项目；近 7 天发布 v0.5.0
- 适合谁：适合需要让 agent 在受限环境里批量生成、校验并导出 3D 模型的工具链开发者，不适合依赖完整 Blender 生态（修改器、绑定、动画、渲染节点）的用户。
- 留意：许可证为 GPL-3.0，商业闭源集成需评估传染性；仓库创建于 2026-12-02、整体很新，成熟度与长期维护待观察。README 中的性能/token 对比为自述数据，且描述里的 1.2 MB 与 README 的 2.96 MB WASM / ~5.7–7.2 MB 原生二进制不一致；部分格式导出（如 .fbx 导出、.blend 导入）依赖本地 Blender bridge。
- 再次上榜：2026-12-08 推荐过，发布新版本 v0.5.0
- 链接：[仓库](https://github.com/wrong-nebula/sculta) · [最新 Release](https://github.com/wrong-nebula/sculta/releases/tag/v0.5.0)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 210,665 | 今日 +3,015 | 2026-12-17 |
| [anomalyco/blood](https://github.com/anomalyco/blood) | 9,603 | 近 24h +2,389 | 2026-12-24 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | 42,661 | 近 24h +1,100 | 2026-12-18 |
| [NVIDIA/NOCA](https://github.com/NVIDIA/NOCA) | 12,231 | 今日 +1,654 | 2026-12-23 |
| [kalil0321/reverse-api-engineer](https://github.com/kalil0321/reverse-api-engineer) | 9,919 | 今日 +1,391 | 2026-12-24 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

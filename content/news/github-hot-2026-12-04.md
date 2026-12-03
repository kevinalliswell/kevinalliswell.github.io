---
title: "GitHub 热点 2026-12-04｜forma：AI agent 的纯 Rust 无头 3D 建模引擎，含 CLI/MC…"
date: "2026-12-04T07:00:00+08:00"
draft: false
tags: ["GitHub", "开源", "日报", "Rust"]
categories: ["日报"]
summary: "今日主推 wrong-nebula/forma（日均 +4,886 Stars），速览 4 个：skills、fast-anything、caveman 等。"
---

> 今日主推 wrong-nebula/forma（日均 +4,886 Stars），速览 4 个：skills、fast-anything、caveman 等。

## 今日主推：[wrong-nebula/forma](https://github.com/wrong-nebula/forma)

> AI agent 的纯 Rust 无头 3D 建模引擎，含 CLI/MCP。

⭐ 4,886 · 📈 日均 +4,886 · 🍴 387 · Rust · GPL-3.0 · 创建于 2026-12-03

**为什么是今天**

- 创建以来日均 +4,886 Stars
- 创建仅 1 天的新项目
- 近 7 天发布 v0.4.4

**它解决什么问题**

它解决 AI agent 在无头 3D 建模、布尔和 studio-preview 流程中依赖 953 MB Blender 桌面栈与脆弱 bpy 脚本的问题。

**和同类相比**

与 headless Blender/bpy 相比，README 强调更小安装体积、更低内存、更快冷启动和更少 completion tokens，并以严格流形 CSG 与语义选择器减少脆弱顶点索引；但 STEP 仅支持平面面片实体，不含解析圆柱/NURBS。

**适合谁**

适合需要让 AI agent 在边缘、云端或隔离沙箱中生成/检查/导出 3D 模型的开发者；不适合需要完整 Blender 桌面功能或 STEP 解析圆柱/NURBS 的场景。

**最短上手**

```bash
npx -y forma-3d eval --strict --out flange.glb --render flange.png --draw flange.svg <<'EOF'
flange = box(4, 2, 0.4) | cut(cyl(0.5, 1))
EOF
```

**采用前留意**

License 为 GPL-3.0，分发或商用前需确认合规；项目成熟度与长期维护状态 README 未说明，且 .blend 导出依赖可选 Blender bridge。

官方描述：A 1.2 MB pure-Rust rewrite of headless Blender built for AI agents — 3D B-rep modeling engine, CLI, and MCP server

Topics：`3d` `3mf` `ai-agents` `cad` `gltf` `mcp` `rust` `step`

链接：[仓库](https://github.com/wrong-nebula/forma) · [最新 Release](https://github.com/wrong-nebula/forma/releases/tag/v0.4.4)

---

## 速览

### 1. anthropics/skills

Anthropic 官方 Agent Skills 示例仓库，含文档技能参考

- 指标：⭐ 204,024 · 📈 近 24h +396 · 🍴 23,885 · Python · 创建于 2025-09-22
- 上榜理由：近 24 小时 +396 Stars；近 2 天 +787 Stars；来自重点官方组织
- 适合谁：适合使用 Claude Code、Claude.ai 或 API 并想创建或参考自定义技能的开发者；不适合寻找独立通用 Agent 框架或未使用 Claude 的团队。
- 留意：仓库整体 License 未声明，README 称许多技能为 Apache 2.0，仍需逐项确认；README 明确这些技能仅供演示和教育，实际行为可能不同，关键任务需自行测试，Claude.ai 上的示例技能需付费计划。
- 链接：[仓库](https://github.com/anthropics/skills)

### 2. EL4CTEO/fast-anything

定位性能热点，让 coding agent 把热点函数移植成 Rust 并回放验证

- 指标：⭐ 5,763 · 📈 近 24h +228 · 🍴 454 · Rust · Apache-2.0 · 创建于 2026-11-21
- 上榜理由：近 24 小时 +228 Stars；近 7 天 +1,546 Stars；创建 12 天的新项目；近 7 天发布 v1.5.1
- 适合谁：适合想在不改动整体架构的前提下对 Python、JS/TS、Ruby、Go 等服务做局部提速的团队；不适合需要移植非确定性逻辑、复杂对象接口或期望一键整体重写的场景。
- 留意：项目创建于 2026-11-21、相对年轻，README 徽章标注 MIT 或 Apache-2.0，而仓库元数据为 Apache-2.0，采用前需确认许可证；移植需要 Rust 工具链，生成的端口使用多线程，实际加速会随机器线程数变化，个别语言（如 Java）还会受运行时启动开销稀释。
- 再次上榜：2026-11-25 推荐过，发布新版本 v1.5.1
- 链接：[仓库](https://github.com/EL4CTEO/fast-anything) · [最新 Release](https://github.com/EL4CTEO/fast-anything/releases/tag/v1.5.1) · [Homepage](https://www.npmjs.com/package/@el4cteo/fast-anything)

### 3. JuliusBrussee/caveman

coding agent 省 token 工具：缩短回答和工具输出，原文可恢复。

- 指标：⭐ 124,711 · 📈 近 24h +251 · 🍴 7,307 · Go · Apache-2.0 · 创建于 2026-04-04
- 上榜理由：近 24 小时 +251 Stars；近 4 天 +1,000 Stars；近 7 天发布 v5.1.0
- 适合谁：适合已用 Claude Code、Codex、Gemini CLI 等且在意 token 成本的开发者；不适合不愿在本机运行代理、修改 agent 配置或要求成熟生产验证的团队。
- 留意：项目 2026-04-04 才创建，README 中多项基准为自测，Auto 指标标注 interim/unresolved，且测量构建与发布 app 的设置不完全一致；安装器会查找本机 agent 与登录信息并改动配置，采用前应审查权限与代理行为。许可证为 Apache-2.0。
- 链接：[仓库](https://github.com/JuliusBrussee/caveman) · [最新 Release](https://github.com/JuliusBrussee/caveman/releases/tag/v5.1.0) · [Homepage](https://docs.caveman.so/caveman)

### 4. Tracer-Cloud/opensre

开源 CLI agent，自动排查 CI 失败并推送待审修复，可自托管。

- 指标：⭐ 18,000 · 📈 今日 +366 · 🍴 2,419 · Python · Apache-2.0 · 创建于 2026-01-13
- 上榜理由：GitHub Trending 今日 +366 Stars；近 7 天 +2,202 Stars；近 7 天发布 v0.1.2026.12.3
- 适合谁：适合需要自托管、自带模型排查 CI/CD 或生产事故的 SRE 与平台团队；不适合要求生产级稳定或不愿接入模型与可观测性系统的团队。
- 留意：项目处于 public alpha，核心工作流可用但未完全稳定，API 与集成可能变化。安装脚本从 main 获取最新构建，交互 shell 需要活跃账号，采用前需评估稳定性与账号依赖。
- 链接：[仓库](https://github.com/Tracer-Cloud/opensre) · [最新 Release](https://github.com/Tracer-Cloud/opensre/releases/tag/v0.1.2026.12.3) · [Homepage](https://opensre.com)

---

## 持续关注

近 30 天内已推荐过、今天仍在快速增长的项目，不再重复介绍：

| 项目 | Stars | 增长 | 上次推荐 |
|------|-------|------|----------|
| [stablyai/orca](https://github.com/stablyai/orca) | 154,140 | 近 24h +2,584 | 2026-11-16 |
| [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX) | 31,179 | 近 24h +1,416 | 2026-11-24 |
| [mxhm11cr/WSM](https://github.com/mxhm11cr/WSM) | 2,137 | 近 24h +1,433 | 2026-12-03 |
| [DeadInternetStudios/100x-engineer-skill](https://github.com/DeadInternetStudios/100x-engineer-skill) | 3,987 | 近 24h +423 | 2026-11-30 |
| [ersinkoc/phonebox](https://github.com/ersinkoc/phonebox) | 11,383 | 近 24h +671 | 2026-11-30 |

---

## 筛选方法

- 候选来源：GitHub Trending 日榜、近 30 天新建仓库、AI 主题关键词与重点 owner 的活跃仓库。
- 排序依据：以 Stars **增量**为主（Trending 当日增量 → 每日快照差值 → 新仓库日均），总量、owner、主题只做小幅加分。
- 去重规则：推荐过的仓库 30 天内不再进入正文，除非发布了新的大版本；同一 owner 每天最多 1 个。
- 点评由 LLM 基于仓库 README 生成，可能存在偏差，请以仓库原文为准。
- 数据来源：GitHub Search API、GitHub Trending、仓库 README 与 Release 页面。

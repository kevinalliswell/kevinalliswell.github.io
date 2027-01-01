---
title: "MCP 这半年变了什么，和 A2A 各管什么"
date: 2027-01-01T18:58:45+08:00
draft: false
tags: ["MCP", "AI Agent", "AI", "Agent", "工程实践"]
categories: ["技术"]
author: "Kevin"
description: "梳理 2026 年 6 月到 12 月 MCP 的无状态改版、弃用清单与路线图，讲清它和 A2A 的分工，帮你判断现在要改什么、哪些可以先不管。"
---

> MCP 管的是代理怎么用工具，A2A 管的是代理怎么找另一个代理办事。这半年两边都有动作，但需要你立刻动手的部分，比新闻看起来少。

---

## 先讲结论

1. **MCP 最大的变化是改成无状态**：[2026-07-28 版规范](https://blog.modelcontextprotocol.io/posts/2026-07-28/)取消了初始化握手和协议层会话，远程 server 可以像普通 HTTP 服务一样部署。这是破坏性改动，依赖会话 ID 的实现要迁移。
2. **A2A 和 MCP 是分工关系**：MCP 连工具和数据，A2A 连彼此独立的代理。[8 月 17 日 A2A 加入 Agentic AI Foundation（AAIF）](https://aaif.io/blog/a2a-joins-aaif)，和 MCP 成了同一个基金会下的项目。
3. **我的判断是**：多数个人开发者和小团队现在只需要关心 MCP；等你的代理要和别人维护的代理协作时，再看 A2A。

---

## 一、先分清：一个接工具，一个接同事

### 一句话定义

**MCP（Model Context Protocol）是让 AI 应用用统一方式连接工具和数据的协议。** 人话解释：给代理装“手”。例子：查数据库、读工单、在聊天工具里发一条消息，每项能力由一个 MCP server 提供。

**A2A（Agent2Agent）是让独立的代理互相发现、委派任务、交换结果的协议。** 人话解释：给代理一本“通讯录”和一套派活的规矩。例子：客服代理把账单问题转给另一个团队维护的账单代理。

这里的关键词是“独立”。[A2A 规范](https://a2a-protocol.org/latest/specification/)说，对方往往是不透明的：协作靠它声明的能力和交换的信息，不需要看它的内部思路、计划和工具实现。

### 类比理解

[A2A 官方的对比文档](https://a2a-protocol.org/latest/topics/a2a-and-mcp/)把 MCP 叫作纵向、A2A 叫作横向：MCP 让单个代理本事更大，A2A 让系统够得更远。文档举的例子是一家汽车修理店：技师代理用 MCP 操作诊断仪、查维修手册；它向配件供应商的代理询价下单，走的是 A2A。

| 维度 | MCP | A2A |
|------|-----|-----|
| 对面是什么 | 工具、数据、应用 | 另一个代理 |
| 典型交互 | 传入参数，拿回结果 | 派一个任务，可能多轮对话 |
| 对方的状态 | 能力边界清楚 | 自己会推理、规划、用工具 |
| 怎么认识对方 | 列出工具清单 | 读对方的 Agent Card（能力名片） |
| 典型例子 | 查一次库存 | 请供应方代理处理一笔订单 |

两者可以叠着用：A 代理用 A2A 把任务交给 B 代理，B 在自己内部用 MCP 调工具。MCP 在整个 Agent 系统里的位置，可以看[企业级 Agent 系统的概念地图](/posts/enterprise-agent-system-concepts/)；它和普通 API、SDK 的关系，见 [SDK 和 API](/posts/sdk-vs-api-explained/)。

![MCP 和 A2A 各管什么](imgs/01.webp)

---

## 二、这半年发生了什么

按官方发布日期排，从 6 月到 12 月的几个节点：

| 日期（2026） | 事件 | 对你意味着什么 |
|------|------|------|
| 6 月 18 日 | [MCP 发文介绍企业托管授权（EMA）](https://blog.modelcontextprotocol.io/posts/enterprise-managed-auth/) | 企业场景的登录授权有了扩展方案 |
| 7 月 28 日 | [MCP 新版规范发布](https://blog.modelcontextprotocol.io/posts/2026-07-28/) | 无状态核心，有破坏性改动 |
| 8 月 17 日 | [A2A 加入 AAIF](https://aaif.io/blog/a2a-joins-aaif) | 两个协议进了同一个基金会 |
| 8 月 22 日 | [MCP 发布新路线图](https://blog.modelcontextprotocol.io/posts/mcp-roadmap/) | 能看出下一版往哪走 |
| 11 月 11 日 | [MCP 改为固定发版节奏](https://blog.modelcontextprotocol.io/posts/mcp-release-cycle/) | 升级可以提前排期 |
| 12 月 17 日 | [Swift SDK 达到 Tier 1](https://blog.modelcontextprotocol.io/posts/swift-sdk-tier-1/) | 官方一级支持的语言继续增加 |

Tier 1 是 MCP 官方 SDK 里的一级支持档。7 月发布规范时，TypeScript、Python、Go、C# 这四个一级 SDK 当天就支持新版，Rust 是 beta；之后 [Ruby（10 月 30 日）](https://blog.modelcontextprotocol.io/posts/ruby-sdk-tier-1/)和 Swift 也发文宣布达到 Tier 1。

同一篇发布文里，MCP 维护者称一级 SDK 的月下载量接近 5 亿次。这是项目方自己的统计，下载量也不等于生产使用量，看个热度即可。

![这半年的六个节点](imgs/02.webp)

---

## 三、MCP 最大的变化：无状态

### 一句话定义

**无状态指每个请求自带处理它所需的协议信息，server 不必记住“这条连接之前说过什么”。**

人话解释：以前像打电话，先接通、报身份，之后的话都在这通电话里说；现在像寄快递，每个包裹上都写全了寄件信息，哪个网点收到都能处理。

### 具体改了什么

依据是发布文和[规范的变更清单](https://modelcontextprotocol.io/specification/2026-07-28/changelog)（对照上一版 2025-11-25）：

- `initialize` 握手和 `Mcp-Session-Id` 头都取消了。协议版本和客户端能力放进每个请求的 `_meta` 字段。
- 新增 `server/discover`：server 必须实现，client 想先了解对方能力时可以调，不强制。
- HTTP 请求必须带 `Mcp-Method` 头，调用工具、读资源、取提示词时还要带 `Mcp-Name`；网关和限流器看请求头就能路由，不用解析 JSON 正文。
- `tools/list` 等列表结果带上 `ttlMs` 和 `cacheScope`，告诉 client 能缓存多久、能否共享。
- server 中途要向用户确认或补参数时，改用 MRTR（多次往返请求）：先返回 `input_required`，client 带着答案把原请求重发一次，不再需要一直挂着的双向流。
- 响应流断了不再支持续传，这次请求作废；client 要重试，就用新的请求 ID 重新发一次。

发布文给的请求示例长这样：

```http
POST /mcp HTTP/1.1
MCP-Protocol-Version: 2026-07-28
Mcp-Method: tools/call
Mcp-Name: search

{"jsonrpc":"2.0","id":1,"method":"tools/call",
 "params":{"name":"search","arguments":{"q":"otters"},
 "_meta":{"io.modelcontextprotocol/clientInfo":{"name":"my-app","version":"1.0"}}}}
```

### 应用里的状态放哪

协议无状态，不等于你的应用必须无状态。官方建议是：需要跨调用保存东西时，让工具返回一个明确的句柄（handle），模型下次把它当参数传回来。比如“创建草稿”工具返回草稿编号，“追加内容”工具要求传这个编号。好处是模型看得见这个编号，可以在几个工具之间传递。

重试时要小心有副作用的工具。官方 12 月 28 日在[工具一页](https://modelcontextprotocol.io/specification/2026-07-28/server/tools)补了提醒：`tools/call` 的响应丢了，工具可能已经执行过，再调一次会重复它的效果；对可信 server 的工具，client 可以参考 `readOnlyHint` 和 `idempotentHint` 两个标注来判断能不能重试。我的建议是再往前一步：下单、发消息这类工具，server 端最好做成重复调用也不出错。

![改版前后对比](imgs/03.webp)

---

## 四、扩展、弃用和发版节奏

### 一批能力挪进扩展

扩展（extension）就是核心协议之外的可选模块，双方都支持才启用。长任务用的 Tasks 原本是核心里的实验功能，现在移到扩展，client 用 `tasks/get` 轮询进度。MCP Apps（在对话里渲染交互界面）和 EMA 也走扩展框架。MCP App 的细节我在[这篇长文](/posts/mcp-app-complete-guide/)里讲过；注意那篇写的是在 `initialize` 请求里协商，对接新版规范时要按无状态的方式改。

### 弃用清单

弃用（deprecated）不是删除：功能还在，但新实现不该再用。新的[生命周期政策](https://modelcontextprotocol.io/specification/2026-07-28/changelog)规定弃用期至少十二个月。

| 弃用项 | 原来做什么 | 改用什么 |
|------|------|------|
| Roots | client 告诉 server 可访问的目录 | 工具参数、资源 URI 或 server 配置 |
| Sampling | server 反过来请 client 调模型 | 直接对接模型厂商 API |
| Logging | server 向 client 发日志 | stderr 或 OpenTelemetry |
| HTTP+SSE 传输 | 旧的远程传输方式 | Streamable HTTP |
| 动态客户端注册（DCR） | OAuth 客户端自动注册 | Client ID Metadata Documents（CIMD） |

HTTP+SSE 是例外，它更急。[弃用登记页](https://modelcontextprotocol.io/specification/2026-07-28/deprecated)（12 月 28 日修订）写的最早可移除时间是“2026-09-03 及之后发布的第一个版本”，其余四项都是 2027-07-28 及之后的第一个版本；发布文则说 HTTP+SSE 有一年的过渡期，两处口径不同。按登记页和下面的发版计划推算，下一版就有资格移除它，是否真的移除由核心维护者在准备发版时决定。还在用的应尽早迁移。

DCR 目前仍可用于兼容不支持 CIMD 的授权服务器，发布文说会在未来某个版本移除。授权部分还收紧了一处：client 收到授权响应里的 `iss`（签发方标识）时，兑换授权码前必须校验。

### 发版有了时间表

11 月 11 日的公告把规范改为每半年一版，一般在 3 月和 9 月的最后一个周二发布。下一版目标是 2027 年 3 月 30 日。公告也说明，这只改变准备发版的方式，现有 client 和 server 不需要为此改代码。

![五项弃用与替代](imgs/04.webp)

---

## 五、下一步：路线图的五个方向

[8 月 22 日的路线图](https://blog.modelcontextprotocol.io/posts/mcp-roadmap/)列了五个重点。它是方向，不是承诺，别按它提前写代码。

| 方向 | 想解决的问题 |
|------|------|
| 代理消息原语 | 长时间运行的任务要推送结果、中途调整方向，不能只靠一问一答 |
| HTTP 原生传输 | 让本地 server 也能在 stdio 上说 Streamable HTTP，统一成一种传输 |
| 代理身份与企业安全 | 现在的授权假设有人在浏览器里点同意，云上自主运行的代理需要自己的身份 |
| 原语改进 | 工具返回结果的格式要有一个明确约定；工具太多时要能分批展示 |
| SDK 开发体验 | 让 SDK 更好用、更符合规范 |

其中“渐进式发现”（progressive discovery）和日常使用关系最大。路线图打了个比方：连上一个有一百个工具的 server，用户还没提问，模型就先为整套工具清单付了成本，而且清单越长，选工具往往越差。设想是 server 先给一个小入口，随着对话聚焦再展开。

客户端侧已经有人先做了一步。[Claude Code 文档](https://code.claude.com/docs/en/features-overview)写明工具搜索默认开启：会话开始只加载工具名和 server 说明，完整的参数定义等用到时再加载。所以“接 MCP 一定很占上下文”要看你用的客户端，不能一概而论。

![MCP 路线图五个方向](imgs/05.webp)

---

## 六、A2A 现在到哪了，你该选哪个

### A2A 的进度

A2A 由 Google 在 2025 年 4 月推出并捐给 Linux Foundation；2025 年 8 月，IBM 的 Agent Communication Protocol 并入了它。第一个稳定版 [v1.0 在 2026 年 3 月 12 日发布](https://github.com/a2aproject/A2A/releases/tag/v1.0.0)，时间早于本文说的这半年。

v1.0 的主要内容有：支持 JSON-RPC、gRPC、HTTP/REST 多种绑定和版本协商，支持多租户，Agent Card 可以签名验证身份。从 v0.3.0 升级有[破坏性改动](https://a2a-protocol.org/latest/whats-new-v1/)，例如操作名从 `message/send` 改成了 `SendMessage`。

任务状态的设计很能说明它和工具调用的区别：除了进行中、完成、失败，还有“需要补充输入”“需要授权”和“被拒绝”。对方是一个会追问、也会拒绝的协作者。

AAIF 在接纳公告里说，A2A 背后有 150 多个组织，已在供应链、金融服务和移动平台等场景投入生产。这同样是基金会和项目方的说法，组织支持数不代表你要对接的那一方已经支持。

### 三个问题决定选哪个

1. **你要接的是一个能力，还是一个会自己做决定的代理？** 是能力，用 MCP，或者直接调 API。
2. **那个代理是不是别人维护、你看不到内部？** 不是的话，同一套代码里的子代理调度，用框架自带的机制通常就够了。
3. **对方支持 A2A 吗？** 不支持，协议选得再对也接不上，先用对方给的接口。

A2A 官方对比文档还提到一条折中路线：把 A2A 代理里定义清楚、类似无状态调用的技能，暴露成 MCP 资源。适合只想偶尔“问一下”、不需要多轮协作的场景。

### 现在该做什么

| 你的情况 | 建议 |
|------|------|
| 只是在编码工具里用现成的 MCP server | 更新客户端和 server，不用读规范 |
| 自己写过 MCP server，用了会话 ID | 按变更清单排迁移，改用显式句柄 |
| server 用了 Roots、Sampling、Logging 或 HTTP+SSE | 新代码别再用，在弃用期内换掉 |
| 准备做第一个 server | 直接按 2026-07-28 版和对应 SDK 写 |
| 要和其他组织的代理协作 | 评估 A2A v1.0，先确认对方支持哪个版本 |

### 边界与反方观点

- **“一个本地脚本或命令行就能办的事，为什么要上 MCP？”** 这个质疑成立。我没有查到官方给出“什么时候不该用 MCP”的明确标准。我的判断是：需要处理连接和认证、要给多个客户端复用时，MCP 更值；一次性的本地操作，命令行加一份说明文档往往够用。Claude Code 文档的分法可以参考：MCP 提供连接和工具，Skill 提供怎么用好它们的知识和流程，两者配合。
- **“协议还在大改，现在投入是不是太早？”** 有道理。这次就是破坏性升级。缓解办法是把业务逻辑和协议层分开，协议层交给官方 SDK。
- **“进了同一个基金会，两个协议会不会合并？”** 本文引用的几份材料里，我没有看到合并计划，A2A 文档和 AAIF 公告讲的都是互补。
- **协议不管安全兜底。** 规范了怎么连接，不代表连上的 server 或代理可信。权限给多大、哪些操作要人确认，仍然是你的事。

![三个问题决定用哪个](imgs/06.webp)

---

## 总结

1. **分工**：MCP 接工具和数据，A2A 接独立的代理，可以叠着用。
2. **这半年的重点**：MCP 改为无状态，弃用了几项旧能力，并定下半年一版的节奏；A2A 加入 AAIF。
3. **行动**：使用者更新软件即可；server 作者先查会话依赖和弃用项；A2A 等有了明确的对接对象再投入。

## 参考阅读

- [The 2026-07-28 Specification](https://blog.modelcontextprotocol.io/posts/2026-07-28/)，MCP 官方博客，2026-07-28
- [Key Changes（2026-07-28 版规范变更清单）](https://modelcontextprotocol.io/specification/2026-07-28/changelog)，Model Context Protocol，2026-07-28 版
- [Tools](https://modelcontextprotocol.io/specification/2026-07-28/server/tools)，Model Context Protocol，2026-07-28 版，访问于 2027-01-01
- [Deprecated Features](https://modelcontextprotocol.io/specification/2026-07-28/deprecated)，Model Context Protocol，2026-07-28 版，访问于 2027-01-01
- [Enterprise-Managed Authorization: Zero-touch OAuth for MCP](https://blog.modelcontextprotocol.io/posts/enterprise-managed-auth/)，MCP 官方博客，2026-06-18
- [The New MCP Roadmap](https://blog.modelcontextprotocol.io/posts/mcp-roadmap/)，MCP 官方博客，2026-08-22
- [The Official Ruby SDK for MCP Reaches Tier 1](https://blog.modelcontextprotocol.io/posts/ruby-sdk-tier-1/)，MCP 官方博客，2026-10-30
- [A More Predictable Release Cycle for MCP](https://blog.modelcontextprotocol.io/posts/mcp-release-cycle/)，MCP 官方博客，2026-11-11
- [The Official Swift SDK for MCP Reaches Tier 1](https://blog.modelcontextprotocol.io/posts/swift-sdk-tier-1/)，MCP 官方博客，2026-12-17
- [A2A joins AAIF’s open agentic stack](https://aaif.io/blog/a2a-joins-aaif)，Agentic AI Foundation，2026-08-17
- [A2A and MCP](https://a2a-protocol.org/latest/topics/a2a-and-mcp/)，A2A Protocol 官方文档，访问于 2026-12-24
- [A2A Specification](https://a2a-protocol.org/latest/specification/)，A2A Protocol 官方文档，访问于 2026-12-24
- [What's New in A2A Protocol v1.0](https://a2a-protocol.org/latest/whats-new-v1/)，A2A Protocol 官方文档，访问于 2026-12-24
- [A2A v1.0.0 Release](https://github.com/a2aproject/A2A/releases/tag/v1.0.0)，A2A 项目 GitHub，2026-03-12
- [Extend Claude Code](https://code.claude.com/docs/en/features-overview)，Claude Code 官方文档，访问于 2026-12-24

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

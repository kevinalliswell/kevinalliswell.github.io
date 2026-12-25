---
title: "从一台到一群：把几台电脑交给 AI Agent 统一指挥，能做哪些事"
date: 2026-12-03T17:04:09+08:00
draft: false
tags: ["AI", "AI Agent", "SSH", "Tailscale", "MCP", "GitHub Actions"]
categories: ["技术"]
author: "Kevin"
description: "几台电脑用虚拟局域网连起来、再交给一个 AI Agent 指挥，会变成一支随叫随到的小机群。本文梳理当前主流做法，并给出九个可落地的应用场景和安全边界。"
---

> 一台电脑上的 AI 是助手；几台电脑连起来再交给 AI，就成了一支你一句话就能调动的小机群。

---

## 先讲结论

1. **瓶颈已经从“AI 会不会做”变成“AI 够不够得着”。** 现在的 Agent 能写代码、读日志、跑命令，但它通常只活在一台机器里。把几台电脑连成一张网，是给它加手脚最便宜的办法。
2. **主流做法是三层结构：组网层、执行层、指挥层。** 用 mesh VPN 把机器连起来，用 SSH 让命令到得了，再用一个 Agent 加一份“机器清单”统一调度。三层都有成熟的现成方案，不需要自己造。
3. **适合交给机群的是“下指令、等结果”的批处理，不适合的是不可逆操作。** 构建、测试、巡检、备份、算力分发都很合适；删数据、动生产、改权限，必须留人确认。

---

## 为什么这件事现在值得讨论

过去一年，AI 编程工具的重心在“一台机器、一个仓库”里：读代码、改代码、跑测试。这已经很有用，但有一个明显的天花板——**它只有仓库，没有机器**。

真实的工作很少只发生在一台电脑上：

- 代码在笔记本上写，安装包要在另一种操作系统上打；
- 程序在自己机器上没问题，换一台旧系统就崩；
- 长时间任务要挂一整夜，没人盯着；
- 数据散落在好几台机器上，想汇总得一台一台去拷。

这些事的共同点是：**每一步都不难，难的是来回切换和等待。** 人做这类事很亏，因为注意力被切碎了；Agent 做这类事很合适，因为它不怕等、不怕重复，还能同时看好几个终端。

社区里已经有不少人这样做。有人让 Agent 住在一个专用容器里，通过 SSH 管理多台机器，并用一份说明文件告诉它每台机器是干什么的[^nixos]；也有人把这种体验概括为“让 AI 把整个家庭机房当成一台电脑来用”[^fleet]。

![智能体缺的不是脑子](imgs/01.webp)

---

## 主流做法：三层结构

把各种方案摊开看，基本都落在同一个三层结构里。

### 第一层：组网层——让机器互相看得见

几台电脑往往不在同一个地方：家里一台，办公室一台，机柜里还有一台。传统做法是公网 IP 加端口映射，麻烦而且危险。现在的主流是 **mesh VPN（网状虚拟局域网）**：每台机器装一个客户端、登录同一个网络，就像插在了同一台交换机上。

| 方案 | 特点 | 适合谁 |
|------|------|--------|
| Tailscale | 基于 WireGuard，三层网络，自带域名解析和访问控制，上手最省事 | 大多数人的默认选择 |
| ZeroTier | 自有协议，工作在二层，相当于一根虚拟网线 | 需要二层广播、老设备互通的场景 |
| 原生 WireGuard | 只是协议，密钥和配置全靠自己管 | 想完全掌控、愿意动手的人 |
| Headscale / NetBird | 可自建控制端的开源方案 | 不想依赖第三方控制面的团队 |

> 选哪个不是重点。对上层来说，只要给出一个“路由得到的地址”就够了，底下是哪家并不重要[^fleet]。

之前写过一篇 [Tailscale + SSH + RustDesk：打造零配置远程访问方案](/posts/tailscale-ssh-rustdesk-guide/)，组网这一步可以直接参考。

### 第二层：执行层——让命令到得了

机器连通之后，Agent 需要一种方式在远端执行命令。最朴素也最主流的答案还是 **SSH**：每台机器只需要开一个 SSH 服务，不用装任何额外的代理程序。

在此之上，有三种常见的封装方式：

- **直接用 SSH 别名。** 在 `~/.ssh/config` 里给每台机器起个名字，Agent 直接 `ssh <别名> <命令>`。最简单，够用。配置方法见 [SSH 密钥登录完全指南](/posts/ssh-key-login-config-guide/)。
- **SSH 类 MCP 服务。** 把“连接、执行、传文件、后台任务”封装成工具，支持主机分组、多机并发、长任务断线不丢[^sshmcp]。好处是可以限制能执行的命令范围。
- **自托管 CI Runner。** 把机器注册成构建机，由代码仓库的流水线触发。适合固定、重复的任务，例如 [把闲置电脑变成构建机](/posts/self-hosted-runner-windows-build/) 里的做法。

```sshconfig
# ~/.ssh/config —— 给每台机器起一个 Agent 记得住的名字
Host build-win              # Windows 构建机
  HostName <虚拟网地址>
  User <用户名>
  IdentityFile ~/.ssh/id_ed25519

Host lab-linux              # Linux 试验机
  HostName <虚拟网地址>
  User <用户名>
  IdentityFile ~/.ssh/id_ed25519
```

### 第三层：指挥层——让 Agent 知道该找谁

只有连接还不够。Agent 不会天然知道“哪台机器有显卡”“哪台是老系统”“哪台不能乱动”。所以指挥层的核心是一份 **机器清单**：

```markdown
# 机器清单（写给 Agent 看的）

| 别名       | 系统    | 用途           | 能做            | 不能做           |
|-----------|---------|----------------|-----------------|------------------|
| build-win | Windows | 打包、跑测试    | 编译、装依赖     | 改系统设置        |
| lab-linux | Linux   | 长时间任务      | 启停任务、读日志 | 删除数据目录      |
| old-box   | 旧系统  | 兼容性验证      | 安装、卸载被测包 | 升级系统          |
```

这份清单的作用，相当于新同事入职时拿到的“机房说明”。写清楚 **每台机器是什么、能做什么、不能做什么**，Agent 的调度质量会直接上一个台阶。这其实就是 [Agent 与 Harness](/posts/agent-harness-guide/) 里讲的道理：模型是发动机，围绕它的清单、规则和工具才是整台车。

![机群的三层结构](imgs/02.webp)

---

## 九个应用场景

下面是发挥想象力的部分。九个场景按“谁受益”分成三组。

### 第一组：开发提速

**1. 一句话出包。** 在笔记本上写完代码，对 Agent 说“出一个 Windows 安装包”。它把代码同步到构建机、编译、算校验值、把产物取回来。你不用切换系统，也不用记构建命令。

**2. 多机并行验收。** 同一个安装包同时装到新系统、旧系统、低配机器上，各跑一遍冒烟测试，最后汇总成一张表：哪台通过，哪台失败，失败在哪一步。人工做要半天，Agent 并行做只要等最慢的那一台。

**3. 多个 Agent 各占一机。** 一台机器跑一个 Agent，各自在独立环境里开发不同的功能分支，互不抢占资源。你只负责分派任务和审查结果。这正是 [智能体时代的软件开发范式](/posts/agent-native-software/) 里“养员工”的字面实现。

### 第二组：无人值守

**4. 夜间长跑看护。** 稳定性测试、数据采集、模型训练这类要跑一整夜的任务，交给 Agent 定时巡检：进程还在不在，日志有没有报错，磁盘有没有快满。出问题就发消息，早上给一份夜间小结。

**5. 每日巡检晨报。** 每天固定时间检查所有机器：在线状态、磁盘、内存、关键服务、系统时间有没有漂移。没问题就一句“全部正常”，有问题才展开讲。

**6. 数据汇集与备份。** 各台机器上的日志、产出数据、配置文件，定时拉回到一台机器归档，逐个比对校验值。某台机器坏了，数据还在。

### 第三组：把闲置机器变成资源

**7. 批量运维。** 一条指令给所有机器升级同一个软件、同步同一份配置、统一对时。改之前自动备份，失败的那台自动回滚并单独报告。

**8. 分布式算力。** 参数扫描、批量转码、批量渲染这类可以拆开的任务，切成几份分到各台机器同时跑，最后汇总。网络延迟高也没关系，这类任务只传输入和输出。

**9. 随时可重置的沙箱。** 留一台旧电脑专门给 Agent “折腾”：试装来路不明的依赖、跑危险的脚本、做破坏性实验。弄坏了一键恢复，主力机始终干净。

![机群能做的九件事](imgs/03.webp)

---

## 想象中的一天

把这些场景串起来，一天可能是这样的。

| 时间 | 发生了什么 | 谁在做 |
|------|-----------|--------|
| 07:30 | 手机收到晨报：六台机器五台正常，一台磁盘剩余不足一成 | Agent |
| 07:35 | 回一句“清掉三十天前的构建缓存”，两分钟后收到清理结果 | 人拍板，Agent 执行 |
| 10:00 | 在笔记本上改完一个功能，说“三台机器上都验一遍” | 人 |
| 10:20 | 收到对比表：新系统通过，旧系统在启动阶段失败，附日志片段 | Agent |
| 15:00 | 修完问题，说“出正式包”，构建机编译并回传安装包和校验值 | Agent |
| 22:00 | 挂上一个通宵的稳定性测试，交代“每小时看一次，异常就叫我” | 人 |
| 03:10 | 测试进程意外退出，Agent 保存现场日志、发出提醒，但不擅自重启 | Agent |

注意最后一行：**Agent 发现问题后选择“保存现场并提醒”，而不是“自作主张重启”。** 这不是它做不到，而是规则里写明了不该做。好的机群不在于 Agent 多大胆，而在于边界画得多清楚。

至于“在手机上发一句话”这个入口怎么搭，可以参考 [把 Agent 装进口袋](/posts/claude-code-telegram-remote/)。

![机群的一天](imgs/04.webp)

---

## 风险与边界

给 Agent 多台机器的 SSH 权限，等于给了它很大的活动半径。运维领域对这件事的共识很一致：**有界的自主，加上高风险操作的人工确认。**

- Google 的 SRE 团队谈到 AI Agent 时强调，Agent 不会从第一天起就拥有完整的生产权限，而是从需要人工批准的低自主等级开始，再逐步放开[^google]。
- 多篇行业文章把 **“是否可逆”** 作为要不要人工确认的分界线：可逆的可以放手，不可逆的必须有人点头[^hitl]。
- 做远程执行工具的人自己也提醒：把原始 SSH 直接交给 Agent 是有风险的做法，应当限制可执行的命令和可用的凭据[^sshmcp]。

落到几台电脑的小机群上，可以用一张表来划线：

| 可以放手 | 必须确认 |
|---------|---------|
| 读日志、查状态、看磁盘 | 删除文件和数据 |
| 编译、跑测试、打包 | 重启机器、重启关键服务 |
| 拉取数据、算校验值 | 修改系统设置、防火墙、权限 |
| 在沙箱机里做任何实验 | 向外发布、推送、发送消息 |

还有四条实用的工程建议：

1. **只在虚拟网里开 SSH。** 装了 mesh VPN 不等于关了公网 SSH，这是两个独立的步骤[^findstack]。
2. **给 Agent 单独的账号和密钥。** 不要让它用你的管理员身份，出了问题也好追溯和吊销。
3. **把规则写进清单，而不是寄希望于“它应该懂”。** 没写明的地方，它会按自己的理解补全。
4. **认清网络的限制。** 虚拟局域网走中继时延迟可能有几百毫秒，适合批处理，不适合实时交互和传大文件。

> 这并不意味着要把 Agent 关进笼子。目标是“能力尽量大，出事的半径尽量小”。

![给智能体划一条线](imgs/05.webp)

---

## 如果你想马上开始

不需要一步到位。按下面四步走，每一步做完都已经有用。

1. **连起来。** 挑两台机器装上同一个 mesh VPN，确认能互相 ping 通。
2. **通得了。** 配好 SSH 密钥登录和别名，做到一条命令无需输密码就能登上去。
3. **写清单。** 用一张表写明每台机器的用途、能做的事、不能做的事，放在 Agent 每次都会读到的地方。
4. **先巡检。** 第一个任务选“每日巡检”：只读不写、零风险、马上有用。跑顺了再加构建、测试和备份。

![四步搭起小机群](imgs/06.webp)

---

## 总结

1. **机群的价值不在机器多，而在“一句话能调动”。** 几台普通电脑加一张虚拟局域网，就足够让 Agent 从助手变成调度员。
2. **三层结构是通用答案：** 组网层解决看得见，执行层解决到得了，指挥层解决找对谁。其中最容易被忽略、回报又最高的，是那份写给 Agent 的机器清单。
3. **边界比能力更重要。** 可逆的放手，不可逆的确认；先从只读的巡检开始，再一点点放权。

## 参考阅读

- [Tailscale + SSH + RustDesk：打造零配置远程访问方案](/posts/tailscale-ssh-rustdesk-guide/)
- [把闲置电脑变成构建机：GitHub Actions 自托管 Windows Runner 实战与七个坑](/posts/self-hosted-runner-windows-build/)
- [Agent 与 Harness：模型是发动机，Harness 才是整台车](/posts/agent-harness-guide/)
- [把 Agent 装进口袋：我用 Telegram 遥控本机 Claude Code 的完整实践](/posts/claude-code-telegram-remote/)
- [Mesh VPN compared 2026: NetBird, Tailscale, Headscale, ZeroTier, Netmaker and Nebula](https://wz-it.com/en/blog/mesh-vpn-comparison-2026-overview/)
- [ZeroTier vs. Tailscale（Tailscale 官方对比）](https://tailscale.com/compare/zerotier)

[^nixos]: [Managing Multiple NixOS Machines with Claude Code via SSH](https://discourse.nixos.org/t/managing-multiple-nixos-machines-with-claude-code-via-ssh/74259)，NixOS 社区讨论帖。
[^fleet]: [Homelab fleet management with AI](https://dev.to/bitwiserokos/homelab-fleet-management-with-ai-7-remote-agents-recipes-2026-hb2) 与 [fleet 项目说明](https://glama.ai/mcp/servers/sinolion/fleet)，均为社区作者自述，成熟度需自行判断。
[^sshmcp]: 例如 [blakerouse/ssh-mcp](https://github.com/blakerouse/ssh-mcp)（主机分组、多机并发）、[SSH MCP Server](https://mcpservers.org/servers/hypnosis/ssh-mcp-server)（可分离的长任务）和 [agentic_ssh](https://glama.ai/mcp/servers/sandbanks/agentic_ssh)（其说明中提到原始 SSH 的风险）。
[^google]: [AI in SRE: How Google is Engineering the Future of Reliable Operations](https://sre.google/resources/practices-and-processes/ai-engineering-reliable-operations/)。
[^hitl]: [Agentic AIOps: Human-in-the-Loop Workflows](https://dzone.com/articles/agentic-aiops-human-in-the-loop-workflows) 与 [What is an AI SRE agent?](https://incident.io/blog/ai-sre-agent-definition)，多为厂商或社区文章，观点供参考。
[^findstack]: [Your AI Agent Behind Tailscale: Zero Public Ports, Including SSH](https://findstack.com/resources/tailscale-vps-ai-agent)。

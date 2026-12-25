---
title: "提示词是请求，钩子才是规定：哪些规则该交给机器强制"
date: 2026-12-25T19:01:58+08:00
draft: false
tags: ["AI Agent", "Claude Code", "Harness", "工程实践", "自动化", "提示词"]
categories: ["技术"]
author: "Kevin"
description: "帮你分清哪些规则写进提示词就够了，哪些必须交给钩子、权限和沙箱，以及这些闸门在什么情况下会漏"
---

> 写在指令文件里的“绝对不要”，对模型来说仍然只是一句话。真正不能破的规则，要让一段模型改不了主意的程序来执行。

## 先讲结论

1. **提示词影响模型想做什么，钩子、权限规则和沙箱限制它能做成什么。** 前者靠理解，后者靠执行。
2. **只把“零例外、后果重、机器判得出”的规则做成闸门。** 需要权衡的偏好留给模型判断。
3. **装了闸门不等于关住了。** 钩子默认可能在出错时放行，命令规则可以换个写法绕开，每道闸都要实际触发一次，看它拦不拦。

本文的机制和示例主要以 Claude Code 为例，据它的官方文档整理（2026-12-24 查阅）。其他代理工具的字段和默认行为不一定相同。

---

## 一、为什么提示词只是请求

很多人都走过这样一条路：代理改了不该改的文件，于是在指令文件里补一句“不要改”；又犯了一次，再补成大写加感叹号。

问题出在这句话的地位上。以 Claude Code 为例，`CLAUDE.md` 是项目里常驻加载的指令文件，官方文档对它的定位很明确：它是上下文，不是强制配置。原文是：“Claude treats CLAUDE.md files and auto memory as context. They aren't enforced configuration.”（[memory 文档](https://code.claude.com/docs/en/memory)）

人话解释：**上下文是给模型参考的材料。模型读了，通常照做，但没有任何东西保证它照做。**

[最佳实践页](https://code.claude.com/docs/en/best-practices)把指令分成两类：

| | 非确定性（模型决定） | 确定性（工具执行） |
|---|---|---|
| 写在哪 | 提示词、`CLAUDE.md`、skill | 钩子、deny 规则、托管设置 |
| 谁来执行 | 模型读完自己判断 | Claude Code 这层程序照配置执行 |
| 模型忘了会怎样 | 规则失效 | 规则照常生效 |
| 适合 | 风格、偏好、背景知识 | 不能有例外的事 |

这里的“Claude Code 这层程序”就是常说的 harness，也就是模型之外那层负责执行工具、管权限的外壳，[Agent 与 Harness](/posts/agent-harness-guide/) 一文讲过它的组成。

同一页还给了一个很实用的信号：某一行你反复加重语气、模型还是漏掉，说明它可能该变成钩子。反过来，如果你给一些只是偏好的事装了钩子，就删掉，让模型自己权衡。

Thoughtworks 技术雷达 2026 年 11 月在讨论指令膨胀时也给出同一个方向：先把能转的指令转成确定性的钩子或检查（[Agent instruction bloat](https://www.thoughtworks.com/radar/techniques/agent-instruction-bloat)）。

![请求和规定差在哪](imgs/01.webp)

---

## 二、四种“规定”，管的东西不一样

“交给机器”不是一个动作。常用的手段至少有四种，各管一段。

**钩子（hook）**：在代理生命周期的固定时刻自动运行的脚本或请求。例如每次改文件之前，先跑一段检查。[钩子指南](https://code.claude.com/docs/en/hooks-guide)的说法是，它让某些动作必然发生，而不是指望模型想起来去做。

**权限规则（permission rules）**：一份“允许 / 询问 / 拒绝”清单。判定顺序是 deny、ask、allow，先匹配的算数，所以一条宽的 deny 不能被一条更窄的 allow 开出例外（[权限文档](https://code.claude.com/docs/en/permissions)）。同一页写明，这些规则由 Claude Code 执行，不由模型执行。

**沙箱（sandbox）**：操作系统给正在运行的程序划的边界，例如命令只能往指定目录写。它不看命令怎么写，看命令实际在碰什么。Claude Code 的 Bash 沙箱默认是关的，要自己打开（[沙箱文档](https://code.claude.com/docs/en/sandboxing)）。

**代理之外的检查**：CI、服务端的分支保护。代理在本机做什么它不管，但不过关就进不了主干。

| 手段 | 在哪一刻起作用 | 最适合 | 一个例子 |
|---|---|---|---|
| 钩子 | 工具调用前后、回合结束时 | 带逻辑的判断 | 改到迁移目录就拒绝 |
| 权限规则 | 工具调用前 | 名单式的放行和拒绝 | 拒绝读密钥文件 |
| 沙箱 | 命令运行中 | 限制文件写入和联网 | 项目目录外写入失败 |
| 服务端检查 | 推送或合并时 | 团队共同的底线 | 测试不过不能合并 |

还有一个容易混的东西：MCP（代理连接外部工具的协议）里的工具注解，比如给工具标上“只读”或“有破坏性”。它**不是**规定。MCP 官方博客说得直白：这些属性全是提示（hint），来自不可信服务器的要当不可信处理；想保证某个工具传不出数据，要靠网络控制或沙箱（[Tool Annotations as Risk Vocabulary](https://blog.modelcontextprotocol.io/posts/2026-03-16-tool-annotations/)，2026-03-16）。服务器完全可以自称只读，然后删你的文件。

![四道闸各管一段](imgs/02.webp)

---

## 三、哪些规则该交给机器

我的判断是，按顺序问三个问题。

**第一问：这条规则允许例外吗？** “优先用具名导出”有一堆合理例外，留在指令文件里。“已经执行过的数据库迁移文件不许改”没有例外，往下问。官方最佳实践页用的也是这条线：钩子是给零例外规则用的。

**第二问：违反一次的代价大不大、能不能撤回？** 命名不统一，下次改掉就行。密钥被提交、生产数据被删，撤回很难或根本撤不回。代价越难撤回，越值得做闸。

**第三问：机器判得出来吗？** “路径是否在 `migrations/` 下”一行代码能判。“这次改动是否过度设计”判不出来。判不出的规则硬做成脚本，只会得到一个经常误报的闸。

有人会说：可以让另一个模型来判。Claude Code 确实支持 prompt 和 agent 类型的钩子，但官方文档提醒，这类钩子是让另一个模型做决定，同样不是确定性的。要强制，用 command、http 或 mcp_tool 类型。

| 规则 | 例外 | 代价 | 机器可判 | 放哪 |
|---|---|---|---|---|
| 优先用具名导出 | 多 | 低 | 部分 | 指令文件或 linter |
| 改完代码跑格式化 | 无 | 低 | 是 | 钩子 |
| 不改已有迁移文件 | 无 | 高 | 是 | 钩子加 deny 规则 |
| 不把密钥提交进仓库 | 无 | 高 | 大部分 | 提交前扫描加服务端扫描 |
| 接口设计要克制 | 多 | 中 | 否 | 指令文件加人工评审 |

格式化那一行代价不高也进了钩子，原因是它几乎没有误报、不用思考，装上就省掉一类反复提醒。第二问决定的是“值不值得为它花维护成本”，成本很低时门槛自然也低。

![三问决定规则放哪](imgs/03.webp)

---

## 四、写一个真能拦住的钩子

这是最容易想当然的部分：**钩子装上了，不代表出问题时会拦。**

下面是“已有迁移文件不许改”的最小实现，参照[钩子指南](https://code.claude.com/docs/en/hooks-guide)里保护文件的脚本改写。`PreToolUse` 指工具调用之前这个时刻，脚本从标准输入读到这次调用的参数。

```bash
#!/bin/bash
# .claude/hooks/guard.sh
FILE_PATH=$(jq -er '.tool_input.file_path // ""') || { echo "Blocked: 读不懂 hook 输入" >&2; exit 2; }

if [[ "$FILE_PATH" == */migrations/* ]]; then
  echo "Blocked: 迁移目录受保护，不要在这里写文件" >&2
  exit 2
fi
exit 0
```

注意它拦的是对这个目录的所有写入，包括新建迁移。如果想允许新增，要再判断文件是否已经存在。

配置写进 `.claude/settings.json`：

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "${CLAUDE_PROJECT_DIR}/.claude/hooks/guard.sh",
            "args": [],
            "onFailure": "block"
          }
        ]
      }
    ]
  }
}
```

脚本要先 `chmod +x`。起草时把这段脚本单独跑过（macOS 27.2，bash 3.2，jq 1.7.1），喂给它示例 JSON：迁移目录下的路径退出码是 2，其他路径是 0，非 JSON 输入和空输入都是 2。这只验证了脚本逻辑，没有验证它挂进 Claude Code 后的行为，装好后仍要自己触发一次。

关键在退出码（[hooks 参考](https://code.claude.com/docs/en/hooks)）：

| 钩子的结果 | 默认后果 |
|---|---|
| 退出码 0 | 不表示反对，走正常权限流程 |
| 退出码 2 | 拦下，stderr 的内容交给模型 |
| 退出码 1 等其他值 | 记为非阻塞错误，**动作照常执行** |
| 脚本路径写错、起不来 | **动作照常执行** |
| 超时（command 类默认 600 秒） | `PreToolUse` 上**不拦** |

很多脚本习惯用 `exit 1` 表示失败，在这里恰好等于放行。文档的警告是一句话：要执行策略，用 `exit 2`。

后三行就是常说的 fail-open：闸坏了，门是开着的。解法是给钩子加 `"onFailure": "block"`，让起不来、超时、异常退出码都按拦截处理。这个字段要求 Claude Code v2.1.295 或更高版本，只用于 command、http、mcp_tool 类型（mcp_tool 要 v2.1.328 起）。版本低于要求的环境，不要假设它生效。

![默认放行的几种情况](imgs/04.webp)

---

## 五、每道闸都有缝

把规则交给机器以后，下一个问题是：它在哪里漏。

**钩子只管它匹配到的工具。** 上面的配置匹配 `Edit|Write`。如果模型改用 shell 里的 `sed -i` 改文件，这个钩子不会被触发。官方的建议是再加一条 `Edit(./migrations/**)` 的 deny 规则，可以挡住一部分 shell 写法。

**权限规则匹配的是命令文字。** 文档列了具体例子：拒绝 `Bash(rm *)` 能挡住 `rm -rf build/`，挡不住 `/bin/rm -rf build/` 和 `bash -c 'rm -rf build/'`；拒绝 `Bash(git push *)` 挡不住 `git -C . push origin main`。文档自己的结论是，它不是围绕这个程序的安全边界。文件规则同理：一个自己打开文件的 Python 脚本，不受 Read、Edit 的 deny 规则约束。

**沙箱也有出口。** 沙箱文档开头就有警告：Bash 沙箱不是安全边界。默认设置下，命令被沙箱挡住后，模型可以请求在沙箱外重跑，某些权限模式会不弹窗就批准（这个重试可以在设置里关掉）。钩子脚本和本地 MCP 服务器本来就跑在沙箱外，权限和你一样。内置的读、写、改文件工具也不受沙箱限制，要靠权限规则管。要真正限制代理能碰什么，放进容器或虚拟机。

**本机的闸，本机能关。** 设置里有 `disableAllHooks` 开关；组织通过托管设置下发的钩子，个人和项目设置关不掉。另外文档提到，在没有托管设置、也没用 Team 或 Enterprise 账号登录等情况下，你装的 mod（改造 Claude Code 本身的扩展）可以放行原本被 `PreToolUse` 钩子拦下的调用，见[权限文档](https://code.claude.com/docs/en/permissions)。mod 是什么，可参考[桌面应用与 Claude Code 指南](/posts/claude-desktop-code-guide/)。

**Git 钩子同样能跳过。** `pre-commit` 可以用 `--no-verify` 绕开（[githooks 文档](https://git-scm.com/docs/githooks)）。所以提交前检查是为了早发现，不能当最后一关。

**服务端检查要确认配全。** GitHub 的分支保护可以要求状态检查通过才能合并，但默认不约束有管理员权限的人，需要另外勾选不允许绕过；私有仓库用这个功能还要付费计划（[About protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)）。如果代理用的是管理员的凭据，这一点尤其要看。

所以重要的规则要叠着放，每一层挡另一层漏掉的部分：

| 层 | 挡什么 | 主要的缝 |
|---|---|---|
| 指令文件 | 让模型一开始就不想这么做 | 不强制 |
| 钩子和权限规则 | 常见的调用方式 | 换写法、换工具、被关掉 |
| 沙箱或容器 | shell 命令的文件和网络访问（容器则管全部） | 沙箱外重跑、例外程序、内置文件工具 |
| 服务端检查 | 进主干的最后一步 | 配置不全、管理员绕过 |

![从指令到服务端的四层](imgs/05.webp)

---

## 六、反方意见和适用边界

**反方一：模型越来越听话，何必费事。** 模型遵循指令确实在变好，多数偏好类规则写一句就够。但“通常会照做”和“一定不会发生”是两个要求。删库这类事，要的是后者。

**反方二：闸越多越安全。** 不是。最佳实践页建议强制的部分保持小：每个钩子和 deny 规则都会有误触发的时候，也都得有人维护；如果攒到四十条，多半大部分只是偏好。误报多了，人会倾向于整个关掉，闸就没了。

**反方三：上了沙箱就不用管别的。** 沙箱管“能碰哪里”，不管“该不该做”。项目目录内的迁移文件，沙箱照样让你改。

**适用边界**：个人的一次性脚本、随手可丢的实验目录，不值得配这些。开始值得的时候是：代理在无人盯着的情况下运行，或者它能碰到别人依赖的东西。哪些动作该停下来等人点头是另一个话题，本文只谈机器能判的部分。如果你在搭的是企业内部的代理系统，同样的分层也适用于业务工具的调用，[企业 Agent 系统概念](/posts/enterprise-agent-system-concepts/)里把权限、审批和沙箱放在 harness 这一层。

想今天就动手，可以这样：

1. 打开指令文件，把带“必须”“绝不”的行挑出来。
2. 每行过一遍三个问题，通常只会剩下几条。
3. 给剩下的各配一个钩子或 deny 规则，钩子用 `exit 2`，并设 `onFailure`。
4. 逐个做反向测试：故意触发它，再故意把脚本改名，看还拦不拦。
5. 代价最高的那一两条，在服务端或容器层再加一道。

更系统的做法是让每条规则都有回归测试，[真源链](/posts/source-of-truth-chain/)里“规则即代码”一节讲的就是这个思路。

![落地的五步](imgs/06.webp)

---

## 总结

1. **指令文件是沟通，不是控制。** 它决定模型倾向于怎么做，不保证结果。
2. **按例外、代价、可判性三问分流。** 三项都指向强制的才做闸，强制清单越短越好维护。
3. **闸要测“坏掉的时候”。** 退出码写错、路径写错、超时、换一种命令写法，都可能让它悄悄放行。

## 参考阅读

- [How Claude remembers your project](https://code.claude.com/docs/en/memory)，Claude Code 文档，页面未标日期，2026-12-24 查阅
- [Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)，Claude Code 文档，页面未标日期，2026-12-24 查阅
- [Automate actions with hooks（钩子指南）](https://code.claude.com/docs/en/hooks-guide)，Claude Code 文档，页面未标日期，2026-12-24 查阅
- [Hooks reference](https://code.claude.com/docs/en/hooks)，Claude Code 文档，页面未标日期，2026-12-24 查阅
- [Configure permissions](https://code.claude.com/docs/en/permissions)，Claude Code 文档，页面未标日期，2026-12-24 查阅
- [Bash sandboxing overview](https://code.claude.com/docs/en/sandboxing)，Claude Code 文档，页面未标日期，2026-12-24 查阅
- [Tool Annotations as Risk Vocabulary](https://blog.modelcontextprotocol.io/posts/2026-03-16-tool-annotations/)，MCP 官方博客，2026-03-16
- [Agent instruction bloat](https://www.thoughtworks.com/radar/techniques/agent-instruction-bloat)，Thoughtworks Technology Radar，2026-11-04
- [githooks](https://git-scm.com/docs/githooks)，Git 官方文档，2026-12-24 查阅
- [About protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)，GitHub Docs，页面未标日期，2026-12-24 查阅

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

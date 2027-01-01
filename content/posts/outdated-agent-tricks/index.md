---
title: "这些“用代理的诀窍”已经过期了：换模型后该删什么"
date: 2026-12-24T23:12:46+08:00
draft: false
tags: ["AI Agent", "Claude Code", "Codex", "提示词", "Harness", "工程实践"]
categories: ["技术"]
author: "Kevin"
description: "对照官方文档清点一批过期的代理用法：喊话式提示词、旧 API 写法、多余的脚手架，并给出换模型后的复查办法"
---

> 很多“用代理的诀窍”，本来是给某一代模型打的补丁。模型换了，补丁还留在提示词和配置里。

---

## 先讲结论

1. **诀窍有保质期。** 它针对的是模型当时做不好的事。那件事做好了，诀窍轻则白占篇幅，重则让模型用力过猛，有几种旧写法现在会直接报错。
2. **最该先清的是三类**：喊话（大写、IMPORTANT、“别偷懒”）、旧 API 写法、只为弥补旧模型短板的脚手架。
3. **清理不等于清空。** 可验证的检查、硬性规则和只有你知道的背景仍然要写；删完要实测，不能凭感觉。

本文写于 2026 年 12 月，依据的是我这次打开的官方文档和厂商文章。下面每一条“过期”都只对它点名的产品和模型成立，这篇文章本身也会过期。

---

## 一、诀窍为什么会过期

先解释一个词。**Harness**（代理外壳）是模型之外的那层工程：系统提示词、工具、上下文管理、检查与重试。想看完整拆解，可以读 [Agent 与 Harness](/posts/agent-harness-guide/)。

Anthropic 在一篇 [2026 年 3 月 24 日的长任务 harness 设计文章](https://www.anthropic.com/research/harness-design-long-running-apps)里给了一个很好用的视角：harness 里的每个部件，都暗含一个“模型自己做不到这件事”的假设。这些假设值得反复压力测试，因为它们可能本来就错了，也可能随着模型进步很快失效。

换成人话：你每加一条叮嘱，其实是在记一笔“它这里不行”。问题是这笔账很少有人回头核销。比如当初模型经常漏跑测试，你写了三遍“务必跑测试”；后来模型默认会跑了，这三行还在，每次会话都要读一遍。

[Claude Code 官方最佳实践](https://code.claude.com/docs/en/best-practices)专门有一节叫“What you can stop doing”（可以停用的做法），开头说得很直接：这些建议在写下的时候都是好建议，多数是在绕开模型当时还做不稳的事，而现在模型赶上来了。

Thoughtworks 技术雷达在 [2026 年 11 月更新的“指令膨胀”条目](https://www.thoughtworks.com/radar/techniques/agent-instruction-bloat)里也给了类似建议：能改成确定性钩子或检查的先改掉，然后每换一个新模型就重新评估指令，删掉它不再需要的。同一条目还提到，Anthropic 为最新模型删掉了 Claude Code 系统提示词的 80% 以上，没有可测的损失（这是雷达的转述，我没有另找一手数据核对）。

所以判断一条诀窍要不要留，问的不是“它以前有没有用”，而是三个问题：它针对哪个短板？现在用的模型还有这个短板吗？我怎么知道？

![一条诀窍的生命周期](imgs/01.webp)

---

## 二、喊话类：大写、IMPORTANT 和“别偷懒”

这一类最常见，清理成本也最低。

### 加 IMPORTANT、全大写

以前的做法：模型总漏掉某条规则，就加上 IMPORTANT，或者整句大写。

Claude Code 文档现在的说法是：旧模型有时需要这种强调，当前模型能照着一句平实的话做，层层加码反而容易让它把规则用过头。[Claude 提示词最佳实践](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)说得更具体：Claude Opus 4.5 和 4.6 对系统提示词更敏感，原来为了防止“该用工具却不用”而写的 `CRITICAL: You MUST use this tool when...`，现在可能导致过度触发，改成 `Use this tool when...` 就够了。

举个例子：“CRITICAL：改代码前必须搜索全仓库！”在旧模型上是提醒，在新模型上可能变成改一个错别字也先搜一圈。更好的写法是说清条件：“改公共接口前，先查调用方。”

如果某条规则绝对不能违反，出路不是喊得更响，而是交给钩子或权限规则去拦。钩子（hook）就是在固定时机自动执行的脚本，不靠模型记得。

### “think hard”“仔细想”

[Claude Code 的模型配置文档](https://code.claude.com/docs/en/model-config)写明：`think`、`think hard`、`think more` 这类短语只是普通提示文字，不会被识别为关键词。控制思考深度的主要手段是 effort（投入档位）设置。

这里有个容易删错的例外：`ultrathink` 仍然是被识别的关键词，它要求当前这一轮想得更深，不改变整个会话的 effort 设置。

聊天类应用也类似。[Claude Opus 5.5 的提示词指南](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5)建议考虑删掉系统提示词里“回答前仔细思考”这类话：厂商在一个聊天产品里测试，删掉后回复开始得更早，质量没有明显下降。

OpenAI 那边，[推理模型最佳实践](https://developers.openai.com/api/docs/guides/reasoning-best-practices)（页面以 o 系列模型举例）同样写着：这类模型在内部完成推理，不必再要求它“一步步思考”。

### “别偷懒”“做完为止”“拿不准就用工具”

Claude 提示词最佳实践的迁移清单里有一条：以前用来催模型更仔细、更多用工具的话要调低，因为 Claude 4.6 系列更主动，旧指令可能让它过度执行。同一份文档在讲 Opus 4.6 时点名过一类例子：`If in doubt, use [tool]`（拿不准就用某工具）会导致过度触发。

| 旧写法 | 现在的问题 | 换成什么 |
|------|------|------|
| IMPORTANT、全大写 | 容易用过头 | 平实地写清适用条件 |
| think hard、仔细想 | 只是普通文字 | 调 effort；单轮用 ultrathink |
| 别偷懒、做完为止 | 新模型通常会做完 | 给一个能跑的通过条件 |
| 拿不准就用工具 | 过度调用工具 | 写明什么情况下用 |

![喊话式诀窍对照](imgs/02.webp)

---

## 三、上下文和子代理：几条旧经验要改口

**上下文窗口**是模型一次能看到的内容总量；**子代理**（subagent）是主会话派出去、带着独立上下文干活的另一个代理。围绕这两样，以前流行过不少口诀。下面几条出自 Claude Code 官方文档。

**“上下文是头号约束，要拼命省。”** 文档的说法是：当前多数模型有 100 万 token 的窗口，压缩也会自动进行，很少真的用完。但任务之间用 `/clear` 清一下仍然值得，聚焦的上下文答得更好，也更省钱。也就是说，过期的是“怕装不下”，不是“保持干净”。

**“用子代理保护上下文。”** 装不下已经少见。子代理仍适合并行干活、把嘈杂输出挡在外面、做独立评审，只是每一样都要多花 token。

**“交给子代理，答案会更好。”** 同一个任务换个子代理做，并不会变好。新开一个没看过你推理过程的评审者确实有帮助，但那是“换一双眼睛”，和“转包出去”是两回事。

**“在 CLAUDE.md 里写清架构和目录结构。”** CLAUDE.md 是每次会话开头都会读入的项目说明文件。模型自己会读仓库，只需要写仓库里看不出来的东西，例如“这个目录看着没人用，其实线上在用”。

**“Claude Code 不认 AGENTS.md，必须另写一份。”** [记忆功能文档](https://code.claude.com/docs/en/memory)显示，v2.1.277 及以后可以直接读 AGENTS.md。默认条件是工作目录及其上级没有 CLAUDE.md 或 CLAUDE.local.md；两者都有时默认只读 CLAUDE 那一份。部分场景仍读不到，所以删掉桥接文件前要在自己的环境确认。

![上下文与子代理的旧经验](imgs/03.webp)

---

## 四、API 写法：有些已经会报错

前面几类过期了只是效果变差，这一类是请求直接失败。如果你维护着调用模型 API 的脚本或自建代理，先查这里。

**预填回复（prefill）。** 以前常在请求末尾替模型写个开头，比如一个左花括号，逼它输出 JSON。按 Claude 提示词最佳实践，从 Claude 4.6 系列起，最后一个 assistant 轮次的预填不再支持，会返回 400 错误。要固定格式，改用结构化输出（structured outputs，让回复按给定的 schema 生成）。

**手动思考预算（budget_tokens）。** 以前要自己指定模型最多用多少 token 思考。同一份文档写明：Claude 4.7 及以后的模型收到 `budget_tokens` 会返回 400；4.6 系列还能用，但已标为弃用。替代办法是自适应思考（模型自己决定想多久）加 effort 参数，而且文档提醒不要把旧预算直接换算成档位，应从推荐档位起步，用自己的评测去比。

**关闭思考。** Claude Opus 5.5 收到关闭思考的参数会返回 400。

**要求把推理过程写进回复。** 过去很常见的“先在标签里写出你的分析，再给结论”，在一部分带安全分类器的模型上可能被拒绝，类别是 `reasoning_extraction`（提取内部推理）。Opus 5.5 和 [Claude Sonnet 5.6 的指南](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6)都建议删掉这类要求，改读 API 返回的思考摘要。让模型简短解释结论、总结做过什么，仍然可以。

| 旧写法 | 受影响的模型 | 改法 |
|------|------|------|
| 预填回复开头 | Claude 4.6 起 | 结构化输出、直接说明格式 |
| budget_tokens | 4.7 起报错 | 自适应思考加 effort |
| 关闭思考 | Opus 5.5 | 用低 effort 并实测 |
| 回复里写推理过程 | 部分新模型 | 读思考摘要 |

注意反过来也成立：文档同时写明，更早的模型仍支持预填，4.5 及更早的模型也只支持手动预算。一套代码要跑多个模型时，应该按模型分支，而不是一刀删掉。

![旧 API 写法与替代](imgs/04.webp)

---

## 五、脚手架类：三个部件的不同结局

前面说的是一句话、一个参数。更贵的过期发生在流程设计上。[代码里的脚手架](/posts/scaffolding-in-code/)讲过：临时结构的价值在于帮你够到目标，之后就该拆。代理流程里的脚手架也一样。

上面提到的 Anthropic 长任务文章正好记录了一次拆除过程。

**上下文重置。** 重置是指清空上下文，换一个新代理，靠交接文件接着干。作者早先发现 Claude Sonnet 4.5 有明显的“上下文焦虑”：觉得快到上限了就草草收尾，光靠压缩不够，所以重置成了必需品。到了 Opus 4.5，这个行为基本消失，重置被整个拿掉，改为一个连续会话加自动压缩。

**分 sprint（分段冲刺）。** 即让代理一次只做一个功能，做完一段再做下一段。Opus 4.6 发布后，作者先把这个结构整个移除，模型能在没有分解的情况下连贯地构建两个多小时。

**评估代理。** 即另派一个代理检查产出。它没有被简单删掉：从每段都评改成最后评一次。作者的结论是，任务落在模型单干就能做好的范围内时，评估者是多余开销；任务处在能力边缘时，它仍然带来实在的提升。

还有一个细节比结论更有价值：作者第一次尝试简化时大刀砍掉很多东西，结果复现不出原来的效果，也分不清哪些部件真正承重。后来改成一次只拿掉一个，看对最终结果的影响。

需要说明，这是单个团队在自己任务上的经验，不是对照实验，你的项目未必在同一个边界上。

![长任务脚手架的去留](imgs/05.webp)

---

## 六、别删过头：反方意见和边界

“模型变强了，提示词越短越好”是另一种偷懒。至少有四种情况不能照删。

**第一，检查不是叮嘱。** Claude Code 文档在说“不用再催它别停”的同时明确指出，给它一个要通过的检查是另一回事，仍然值得做。测试、类型检查这类能返回通过或失败的东西，提供的是模型自己没有的信息。

**第二，新模型会带来新毛病。** Opus 5.5 的指南写到，长任务里它的某些进度汇报会以纯文字结束回合，无人值守的循环如果把这当成完工就会停在半路。官方给的办法是维护任务清单、点名未完成项继续、点名不希望出现的几种提前停止，并且自动续跑两三次还不行就停下让人看。这听起来很像刚被淘汰的“做完为止”，区别在于它具体、针对实测到的行为。

**第三，旧规则可能变得“太有效”。** Sonnet 5.6 的指南提醒，它对格式指令执行得很紧，为旧模型写的规则可能产生超出本意的效果。比如当初为了压住满屏列表写的限制，现在可能让它在该列表时也不列。这类规则要改，但未必要删。

**第四，只有你知道的事不会过期。** 部署流程、绝不能读的文件、预算上限、这次要做到多完整，模型从代码里看不出来。Claude Code 文档还特意提到，`be ambitious`（做得更完整些）这类说法仍有帮助，因为它交代的是范围，而不是让模型多想。

另外要记住，上面的依据大多是厂商对自家模型的说明，测试细节并不完整。它们适合当复查线索，不能代替你自己的验证。

---

## 七、换模型时怎么清理

与其背一份过期清单，不如固定一个流程。下面是据官方文档整理的做法。

1. **以换模型为触发点。** 默认模型一变，就安排一次复查，而不是等出问题。
2. **先扫一遍。** Claude Code v2.1.283 起有 `/doctor prompt-audit`，会找出为旧模型写的指令、指向不存在的文件或命令、互相矛盾的内容，给出修改建议；在你要求应用之前，不会改文件。
3. **逐条归类。** 每条指令问一遍：是背景、是硬规则，还是补丁？
4. **一次改一处。** 拿几个以前出过错的真实任务，删前删后各跑一次。分不清是哪处改动起作用，等于没测。
5. **允许加回来。** [Codex 最佳实践](https://learn.chatgpt.com/guides/best-practices)对 AGENTS.md 的建议是先从基础写起，发现重复犯错再加规则。删掉后问题复现，就带着原因写回去。

| 这条指令是 | 例子 | 处理 |
|------|------|------|
| 只有你知道的背景 | 某目录看着闲置，实际在用 | 保留 |
| 绝不能违反的规则 | 不许读密钥文件 | 改成权限规则或钩子 |
| 针对旧模型的补丁 | 别偷懒、一步步想 | 试删，实测 |
| 说不清为什么在 | 从别处抄来的整段规范 | 先删，复发再加 |

个人建议再加一个小习惯：以后每写一条补丁，顺手记下它针对的模型和现象，例如“某模型常忘记跑类型检查”。下次复查时，这半句话能省掉大部分猜测。

![这条指令留不留](imgs/06.webp)

---

## 总结

1. **诀窍是对模型短板的假设。** 模型变了，假设要重新验证。
2. **优先清三类**：喊话式措辞、会报错的旧 API 写法、不再承重的脚手架。
3. **保住三样**：能跑的检查、不可违反的规则、只有你知道的背景。

今天就能做的一件事：打开你的指令文件，搜 `IMPORTANT`、`think`、“务必”“不要偷懒”，对每一处问一句“它当初是为谁写的”。

## 参考阅读

- [Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)，Anthropic（Claude Code 文档），页面未标日期，2026-12-24 访问
- [How Claude remembers your project](https://code.claude.com/docs/en/memory)，Anthropic（Claude Code 文档），页面未标日期，2026-12-24 访问
- [Model configuration](https://code.claude.com/docs/en/model-config)，Anthropic（Claude Code 文档），页面未标日期，2026-12-24 访问
- [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)，Anthropic（Claude Platform 文档），页面未标日期，2026-12-24 访问
- [Prompting Claude Opus 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5)，Anthropic，页面未标日期，2026-12-24 访问
- [Prompting Claude Sonnet 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6)，Anthropic，页面未标日期，2026-12-24 访问
- [Harness design for long-running application development](https://www.anthropic.com/research/harness-design-long-running-apps)，Anthropic，2026-03-24
- [Agent instruction bloat](https://www.thoughtworks.com/radar/techniques/agent-instruction-bloat)，Thoughtworks Technology Radar，2026-11-04 更新
- [Reasoning best practices](https://developers.openai.com/api/docs/guides/reasoning-best-practices)，OpenAI，页面未标日期，2026-12-24 访问
- [Codex best practices](https://learn.chatgpt.com/guides/best-practices)，OpenAI，页面未标日期，2026-12-24 访问

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

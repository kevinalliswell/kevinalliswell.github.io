---
title: "2026 预言对账单：跨年时立下的 AI 预测，兑现了多少"
date: 2026-12-31T19:00:03+08:00
draft: false
tags: ["AI", "认知", "决策", "方法论", "不确定性"]
categories: ["思考"]
author: "Kevin"
description: "把几份跨年时发布的 AI 预测拿到年底对账，看哪类判断容易准、哪类容易错，并给出一套自己给预言记分的办法"
---

> 预言最热闹的时候是发布那天，最有价值的时候是一年后有人回来对账。

---

## 先讲结论

1. **在我这次核过的条目里，关于模型能力的预测兑现得多**：长任务能力、超长上下文、AI 做出重要发现，都对上了。
2. **关于“世界会怎么反应”的预测更容易落空**：股市没有按剧本涨，剧本里的大规模抗议没有发生；反弹确实来了，但走的是另一条路。
3. **很多条目现在只能记“未定”或“没法判”**：有的年份还没走完，有的我没查到足够材料，记“未定”；有的从一开始就没有可检验的判据，记“没法判”。

需要先声明：这不是一次抽样调查。我挑的是能找到原文、能找到判据的预言，样本很小，不能用来给任何一位预测者排名。对账截至 2026-12-24，下面的判定都以那一天能看到的为准，只有数学证明那一条在 12 月 31 日补查过。

---

## 一、对账之前，先把规则定死

事后对账最容易犯的毛病，是看完结果再决定标准。预测说“会很热”，结果热了一点算对，没热算“还没到时候”，怎么都能圆。所以先定四档：

| 判定 | 含义 |
|------|------|
| 兑现 | 原文给的判据，在我打开的现状页面上已经满足 |
| 落空 | 现状页面明确显示没有满足 |
| 未定 | 时间没到、材料不够，或我这次没查 |
| 没法判 | 原文没有可检验的判据 |

本文用到四份预测，原文和日期如下：

| 预测 | 发布日期 | 特点 |
|------|----------|------|
| [《AI 2027》情景](https://ai-2027.com/) | 2025-04-03 | 逐季写成故事，其中有 2026 年的段落 |
| [Gary Marcus 的 2026 预测](https://garymarcus.substack.com/p/six-or-seven-predictions-for-ai-2026) | 2025-12-20 | 偏怀疑派 |
| [Understanding AI 的 17 条预测](https://www.understandingai.org/p/17-predictions-for-ai-in-2026) | 2025-12-31 | 每条附置信度，判据大多很具体 |
| [MIT Technology Review 的 2026 展望](https://www.technologyreview.com/2026/01/05/1130662/whats-next-for-ai-in-2026/) | 2026-01-05 | 五个趋势方向 |

后三份是跨年前后发布的。《AI 2027》早得多，放进来是因为它对 2026 年写得很细，而且[页面上写明](https://ai-2027.com/)目标是预测准确，而不是给建议。

这里面 Understanding AI 的做法最值得学：每条预测标一个置信度（confidence score），原文的解释是，90% 把握的预测，十次里应该对九次。用人话说，就是“我不只说会不会，还说有多敢赌”。例如“美国实际 GDP 增速不超过 3.5%”标 90%，“模型能完成 20 小时的软件任务”只标 55%，后者几乎是掷硬币。

这种能对账的写法，和 [三道过滤器那篇](/posts/signal-vs-noise-practice/)里讲的“像预测者一样更新”是一回事：先有数字，才谈得上修正。

![四份预测的发布时间](imgs/01.webp)

---

## 二、能力类：大多对上了

能力类预测说的是“模型本身能做到什么”。它的好处是有公开测量，对错相对清楚。

### 长任务：点估计远超门槛

Understanding AI 的预测是：按更快的那条趋势，最强模型到 2026 年能以 50% 的成功率完成 20 小时的软件工程任务。作者写这条时引用的起点是，Claude Opus 4.5 的水平接近 5 小时。

这里的“20 小时”是人话里容易误解的一个词。它指**人类做这件事要花多久**，不是模型连续跑了多久。比如“20 小时任务”是说一个工程师大约要干半个工作周的活，模型有一半概率做成。

[METR 在 2026-11-20 的更新](https://metr.org/blog/2026-11-20-q4-2026-capability-update/)里，合并两套任务集后，GPT-6 Astra 的点估计是 40 小时，Opus 5.5 是 39 小时；只看可验证的那部分新任务，公开前沿模型的估计最高为 27 小时。两个口径都过了 20 小时。

要带上的保留：95% 置信区间极宽，GPT-6 Astra 那一条是 13 到 2645 小时，下限低于 20。我记作**兑现**，但是带误差的兑现。这条曲线怎么读、哪里容易读错，[能力曲线那篇](/posts/ai-capability-jagged-frontier/)已经拆过，这里不重复。

### 超长上下文：停在 100 万 token

另一条预测标了 80%：前沿模型的上下文窗口（context window，一次能读进去的内容量）会停留在 100 万 token 左右。

[Anthropic 的模型总览页](https://platform.claude.com/docs/en/about-claude/models/overview)目前列出的当前型号，上下文窗口都是 100 万 token。我记**兑现**，但要说明这次只核了这一家，算不上全行业的结论。而且这家是从默认 20 万涨到 100 万的，只能说明它没有越过 100 万这条线，其他厂商没有核。

### “会有重要新发现”：对上了，但要加限定

MIT Technology Review 年初押的一条是，大语言模型会做出一项重要的新发现。作者自己先打了预防针，认为模型不会完全靠自己发现什么。

[Quanta 在 2026-09-08 报道](https://www.quantamagazine.org/ai-has-solved-one-of-maths-1-million-millennium-prize-problems-20260908/)，OpenAI 的数学家宣布，一群 AI 代理在三维 Navier-Stokes 方程中找到了奇点，涉及千禧年大奖难题之一，结果经过 Lean 形式化检查。Quanta 的措辞是带条件的：如果这个结果经得起进一步审视，它会是迄今 AI 得出的最重要的数学证明。报道还写到优先权上的争议，以及这项工作很大程度建立在两位人类数学家的思路上。

同一篇报道还给了两个旁证：从 2026 年夏天开始，大语言模型已被用来在数学的多个领域得到证明结果；另一支团队到 8 月 22 日拿到了一份经 Lean 验证的 Euler 方程证明。

我记**兑现**，理由是预测说的是“重要发现”，不要求“模型独立完成”。审视还没有结束。12 月 31 日补查时，设立这个奖的克雷数学研究所在 [9 月 11 日的声明](https://www.claymath.org/news/navier-stokes-announcement/)里用的词是“看起来已经解决”，并说评定过程有意不赶时间；[12 月 23 日的更新](https://www.claymath.org/news/millennium-prize-problems-update-2/)仍把它称作“主张”，没有宣布认可。另有一篇 [10 月的预印本](https://arxiv.org/abs/2610.08144)提出质疑，认为那份 Lean 证明和文字版证明对不上。如果后续推翻了证明，这一格要改。

![能力类三条对账](imgs/02.webp)

---

## 三、钱和经济：方向好猜，数字难结

### GDP：一个指标，两个数字

“AI 起飞”如果真的发生，GDP 应该有反应。Understanding AI 用 90% 的把握赌它不会：2026 年第三季度的实际 GDP，比 2025 年第三季度高出不超过 3.5%。

对账时这里有个坑。[美国经济分析局 2026-12-23 的第三次估计](https://www.bea.gov/data/gdp/gross-domestic-product)说，第三季度实际 GDP 年化增长 4.3%。只看这个数，像是超过了 3.5%。但预测问的是**同比**（和一年前同一季度比），而 4.3% 是**环比年化**（这一个季度的增速，假设持续一年）。[FRED 的同比序列](https://fred.stlouisfed.org/series/A191RO1Q156NBEA)里，第三季度是 2.3%（该序列更新于 11 月 25 日，早于上面的第三次估计，修订后可能略有出入）。

所以这条**兑现**。这个例子值得记住：对账前先抄下原文的口径，否则同一份数据能得出两个相反的判定。

### 资本开支：看着要过线，但我没算齐

预测（75%）是：Google、Microsoft、Amazon、Meta、Oracle 这几家大厂 2026 年的资本开支（capital expenditures，买设备、建机房这类长期投入）超过 5000 亿美元。

[CNBC 2026-10-30 的报道](https://www.cnbc.com/2026/10/30/tech-giants-alphabet-meta-microsoft-amazon-ai-buildouts.html)里，Amazon 预计全年 2200 亿美元，Meta 最高 1450 亿美元。两家加起来已经是一大块，但另外三家的全年数字我没有核到，财年划分也可能不同。记**未定**，虽然我个人倾向于它会过线。“倾向”不能写进判定栏。

### 收入目标：一半像是过了，一半没查

预测（80%）要求 OpenAI 和 Anthropic **两家都**达到自己的 2026 年收入目标，原文列的是 300 亿和 150 亿美元。

[MIT Technology Review 的回顾](https://www.technologyreview.com/2026/12/09/1151901/ai-2027-report-checked-if-on-track/)提到，《AI 2027》给虚构公司 OpenBrain 设定的 2026 年收入是 350 亿美元，而 Anthropic 到 10 月就已经几乎达到这个数。报道没有说明这是年化口径还是累计确认收入，两者差别很大。OpenAI 这边我这次没有核。“两家都达到”是合取条件，缺一半就只能记**未定**。

![GDP 对账：看清口径](imgs/03.webp)

---

## 四、被过早宣判的：MCP

Understanding AI 里有一条很大胆：到 2026 年底，MCP（Model Context Protocol，让 AI 应用接外部工具的一套通用接口）会被看作多余的抽象层，主要厂商停止投入。理由是模型已经聪明到可以直接读 API 说明去调用。置信度 90%。

现实是另一个方向。[MCP 官方博客](https://blog.modelcontextprotocol.io/)显示，2026-07-28 发布了新版规范，2026-12-17 官方 Swift SDK 进入最高支持级别 Tier 1。Anthropic 开发者文档的导航里，也仍然列着 [MCP connector 和 MCP tunnels](https://platform.claude.com/docs/en/about-claude/models/overview) 这些条目。记**落空**。

这条错得有启发。它的推理链是“模型变强，所以中间层没用”，前半句大体没错，后半句跳得太快。接口标准解决的不只是“模型看不看得懂”，还有谁来授权、怎么发现工具、换一家客户端还能不能用。一个类比：人人都认字，并不会让插座标准消失。这是我的解释，不是任何一方的结论。

另外请注意，同一份清单里，GDP 那条和这条都标了 90%，一对一错。这不说明作者不靠谱：单看两条什么也校准不了，要看几十上百条里，标 90% 的那些到底对了几成。

---

## 五、社会反应：剧本错得最明显

《AI 2027》的“2026 年末”一节写道，AI 开始抢走一些工作，也创造了新的工作，股市在 2026 年上涨 30%，华盛顿出现 1 万人的反 AI 抗议。

对账来自 MIT Technology Review 2026-12-09 的报道：

- **股市涨 30%**：没有。报道说即使在最近的动荡之前也没有涨到。记**落空**（年还剩几天，严格说是截至该报道）。
- **1 万人抗议**：没有发生。记**落空**。
- **反弹本身**：报道认为，中期选举中反数据中心的立法几乎全线胜出，是一个不错的替代指标。

最后这一点很有意思：**情绪猜对了，形式猜错了**。Marcus 年前的预测里也有一条：对生成式 AI 的反弹会升级，AI 会第一次成为中期选举议题。结合上面那条报道，我记这条“成为选举议题”为**兑现**，依据是数据中心立法这一个侧面；原句还提到激进放松监管，这部分我没有核。

同一节里还有一句关于初级软件工程师就业市场动荡的预测。就业数据怎么解读争议很大，需要单独的篇幅，这里记**未定**。

同一份报道里，《AI 2027》的主笔 Daniel Kokotajlo 的评价是 “Unfortunately, it feels roughly on track”，意思是大体在轨。他认为核心能力跑在原定时间表前面。美国企业研究所的 James Pethokoukis 则说，模型本身的预测不错，但 “Everything else—the entire socioeconomic impact of this technology—they’ve been wrong about”，也就是模型之外的社会经济影响都错了。

报道自己的总结和这两句一致：收入、AI 用电、数据中心支出、黑客和编码能力这些数字大体猜对了，对它们在社会上引起什么后果则猜得差。

### 为什么会这样

我的判断是三点。

1. **能力有连续的曲线可以外推，社会反应没有。** 算力、任务时长可以画线往后延；一场抗议要不要发生、以什么形式发生，没有这样的线。
2. **故事体会把多个判断串在一起。** “能力提升 → 公司赚钱 → 股市大涨 → 工作流失 → 上街抗议”，每一环都像是上一环的自然结果，但每一环都可能断。
3. **越具体越好看，也越容易错。** “1 万人”“30%”让情景很有画面感，也给了对账的人明确的判据。这反而是优点：敢写数字，才可能被证伪。

《AI 2027》的作者也在页面上补充过说明（2025-11-22 添加）：2027 是他们发布时认为最可能的单一年份，中位数估计要更晚一些。把情景当日历读，是读者常犯的错。

![《AI 2027》：数字与反应](imgs/04.webp)

---

## 六、怎样给下一批预言记账

明年初一定又有一轮预测。比起挑一个“最准的人”去信，更实用的做法是自己记一本小账。

| 步骤 | 做什么 | 例子 |
|------|--------|------|
| 抄原句 | 记下谁、哪天、原文 | 不抄“他说 AI 会很强” |
| 定判据 | 到期看哪个数、哪个页面 | 同比还是环比年化 |
| 记把握 | 原文没给就记“未给” | 90% 或 55% |
| 定日期 | 写下对账日 | 年底或下季度 |
| 分档 | 兑现、落空、未定、没法判 | 不许事后加第五档 |

读预测时，可以先用三个问题筛一遍：

- **有没有数字或事件？** “聊天机器人会改变购物方式”很可能是对的，但改变多少算改变？这类我记“没法判”。MIT Technology Review 展望里的“法律战升温”也类似。同一份展望里还有监管拉锯和硅谷产品更多基于中国模型两条，我这次没核，记“未定”。
- **是单个判断还是一串判断？** 收入目标那条要两家都达标，故事体情景要每一环都成立。串得越长，全中的机会越小。
- **测的是能力，还是反应？** 按本文这个小样本，前者更值得外推，后者要留更大余地。

Marcus 的“2026 年不会有 AGI”是个好例子：大概很多人直觉上同意，但 AGI 没有公认判据，严格对账只能记**没法判**。说得对不对和能不能判，是两回事。

这和[站在未来看现在](/posts/view-from-the-future/)的思路可以接上：不需要猜中哪个未来，但要知道哪些信号出现时，自己该改主意。想看更长时间尺度上的几种走法，可以读[奇点那篇](/posts/ai-singularity-slope/)。

![给预言记账的五步](imgs/05.webp)

---

## 七、这份对账单的边界

**反方一：《AI 2027》不该被打分。** MIT Technology Review 的报道记录了批评者的看法，语言学家 Emily Bender 称它是 “Big Tech fan fiction”（科技巨头同人小说），Gary Marcus 说它是虚构作品而不是科学。如果它只是故事，对账就抬举了它。我的看法是，既然作者声明目标是预测准确，那就可以按预测来量；但量出几条对，并不能证明后面关于 2027 年以后的结局。

**反方二：挑题本身就有偏差。** 我优先挑了能查到现状的条目。能查到的往往是能力和金钱，查不到的往往是社会层面。Understanding AI 的 17 条里，我这次只核了 GDP、长任务、上下文、MCP、资本开支、收入这 6 条，剩下 11 条（自动驾驶、超级政治行动委员会、开放模型对比等）一律未定。

**反方三：判定依赖来源。** “股市、抗议”两条靠的是同一篇媒体报道；长任务靠 METR 一家测量；上下文只看了一家厂商。《AI 2027》进度的另一种估计也来自那篇报道：独立追踪者 Johannes Haus 把情景拆成 66 个可检验假设，几周前还会说进展约为设定的 70%。同一个情景，换一把尺子，“大体在轨”的程度就不一样。

把这次能下判定的条目放在一张表里：

| 预测 | 来源 | 判定 |
|------|------|------|
| 20 小时软件任务 | Understanding AI | 兑现（误差大） |
| 上下文停在 100 万 token | Understanding AI | 兑现（只核一家） |
| GDP 同比不超过 3.5% | Understanding AI | 兑现 |
| MCP 被厂商放弃 | Understanding AI | 落空 |
| LLM 做出重要发现 | MIT Technology Review | 兑现（待进一步审视） |
| AI 成为中期选举议题 | Gary Marcus | 兑现（侧面证据） |
| 股市上涨 30% | AI 2027 | 落空 |
| 华盛顿 1 万人抗议 | AI 2027 | 落空 |

不要把这张表读成“兑现率”。条目是我挑的，难度也完全不同。

![本次能下判定的条目](imgs/06.webp)

---

## 总结

跨年时的这批 AI 预测，在我核过的部分里呈现出一个朴素的格局：模型能做什么，猜得比较准；社会拿它怎么办，猜得比较差。中间的钱和经济，方向容易说，结账要看口径。

下次看到一条预言，花一分钟做两件事：问它“到哪天、看什么数算对”，然后把原句抄下来。答不上第一个问题的预言，可以当观点读，不必当信息用。

---

## 参考阅读

- [AI 2027](https://ai-2027.com/)，AI Futures Project，2025-04-03
- [Six (or seven) predictions for AI 2026 from a Generative AI realist](https://garymarcus.substack.com/p/six-or-seven-predictions-for-ai-2026)，Gary Marcus，2025-12-20
- [17 predictions for AI in 2026](https://www.understandingai.org/p/17-predictions-for-ai-in-2026)，Understanding AI，2025-12-31
- [What’s next for AI in 2026](https://www.technologyreview.com/2026/01/05/1130662/whats-next-for-ai-in-2026/)，MIT Technology Review，2026-01-05
- [A landmark report forecast AI doom by 2030. We checked if it’s on track](https://www.technologyreview.com/2026/12/09/1151901/ai-2027-report-checked-if-on-track/)，MIT Technology Review，2026-12-09
- [METR：2026 年第四季度能力更新](https://metr.org/blog/2026-11-20-q4-2026-capability-update/)，METR，2026-11-20
- [AI Has Solved One of Math’s $1 Million Millennium Prize Problems](https://www.quantamagazine.org/ai-has-solved-one-of-maths-1-million-millennium-prize-problems-20260908/)，Quanta Magazine，2026-09-08
- [Navier-Stokes Announcement](https://www.claymath.org/news/navier-stokes-announcement/)，Clay Mathematics Institute，2026-09-11
- [Millennium Prize Problems Update](https://www.claymath.org/news/millennium-prize-problems-update-2/)，Clay Mathematics Institute，2026-12-23
- [Navier-Stokes lost in translation](https://arxiv.org/abs/2610.08144)，arXiv 预印本，2026-10-06
- [Gross Domestic Product](https://www.bea.gov/data/gdp/gross-domestic-product)，美国经济分析局，2026-12-23
- [实际 GDP 同比序列 A191RO1Q156NBEA](https://fred.stlouisfed.org/series/A191RO1Q156NBEA)，FRED，访问于 2026-12-24
- [Tech giants’ AI buildouts](https://www.cnbc.com/2026/10/30/tech-giants-alphabet-meta-microsoft-amazon-ai-buildouts.html)，CNBC，2026-10-30
- [Model Context Protocol Blog](https://blog.modelcontextprotocol.io/)，MCP 项目，访问于 2026-12-24
- [Models overview](https://platform.claude.com/docs/en/about-claude/models/overview)，Anthropic，访问于 2026-12-24

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

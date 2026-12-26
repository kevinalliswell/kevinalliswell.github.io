---
title: "读《目标》：改善非瓶颈，多半是白忙"
date: 2026-12-24T23:10:50+08:00
draft: false
tags: ["读书笔记", "系统思维", "心智模型", "方法论", "决策"]
categories: ["思考"]
author: "Kevin"
description: "用《目标》里的约束理论，讲清怎样找到系统的瓶颈、按五步处理它，以及这套方法在什么地方会失灵"
---

> 一个系统能交付多少，往往不由最忙的人决定，也不由平均水平决定，而由最紧的那一环决定。

## 先讲结论

1. **先找约束，再谈改进。** 约束就是限制整个系统产出的那一环。它没动，别处提速多半只会让半成品堆得更高。
2. **五步的顺序很重要。** 先把现有瓶颈用足、让其他环节配合它，最后才考虑花钱扩容。
3. **它是一把好用的放大镜，不是定律。** 成功案例很多，但公开文献偏向报喜；流程多变、瓶颈飘忽时，要谨慎套用。

---

## 一本用小说写的管理书

《目标》（*The Goal: A Process of Ongoing Improvement*）由 Eliyahu M. Goldratt 和 Jeff Cox 合著，[1984 年首次出版](https://en.wikipedia.org/wiki/The_Goal_(novel))。它不是教科书，而是一部小说。

主角 Alex Rogo 是一家工厂的厂长。公司高层给了他[三个月时间扭转局面，否则关厂](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/summary)。给他指点的是旧日的导师、物理学家 Jonah，Jonah 先让他想清楚工厂到底为了什么。

小说的写法带来一个好处：读者跟着主角一起碰壁、一起想办法。故事开场时，厂里[大多数订单都已逾期](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/summary)，大家忙着救火，问题出在哪儿却说不清。

书里的回答分两层。第一层是“你到底在追求什么”，第二层是“什么在挡着你”。约束理论（Theory of Constraints，简称 TOC）就是从这两个问题长出来的。

一句人话解释：**任何有目标的系统，在某一时刻总有少数环节卡着它；改进的力气应该先花在那里。** 例如一条三道工序的产线，包装最慢，那么把前两道做得再快，出厂数量也不会多。

我在 [思维模型那篇](/posts/mental-models/) 里用几段话提过约束理论。这篇往下走一层：怎么找、找到之后按什么顺序做、什么时候不该信它。

---

## 先问目标，再换三把尺子

书名叫《目标》，因为 Alex 最先要回答的就是工厂的目标是什么。书给出的答案很直白：[企业的目标是赚钱](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/summary)。降成本、提效率、上自动化，都只是手段。

财务上可以看净利润、投资回报率、现金流，但车间主任每天做决定时用不上这些。于是书里换成了三个运营指标。下面的定义据 [MIT OpenCourseWare 的课程讲义](https://ocw.mit.edu/courses/15-772j-d-lab-supply-chains-fall-2014/1dd429bbbdc60f253a127439dada6ef2_MIT15_772JF14_Lec06.pdf) 和 [ACCA 的技术文章](https://accaglobal.com/an/en/student/exam-support-resources/fundamentals-exams-study-resources/f5/technical-articles/throughput-constraints1.html) 整理：

| 指标 | 书中含义 | 人话 | 希望它 |
|------|----------|------|--------|
| 产销率（throughput） | 系统通过销售赚钱的速度 | 卖出去才算，做出来不算 | 上升 |
| 库存（inventory） | 为购买打算出售的东西而投入的全部资金 | 压在系统里、还没变成收入的钱 | 下降 |
| 运营费用（operating expense） | 把库存变成产销率所花的全部资金 | 让系统运转的开销 | 下降 |

这里最反直觉的是第一条。仓库里堆着的成品，在传统的忙碌视角里是“产量”，在这套尺子下只是库存。

换到软件团队，可以粗略类比（这是我的类比，不是书里的内容）：上线并被用户用到的功能接近产销率；写完没合并、合并没发布的改动接近库存；人力和云账单接近运营费用。类比有漏洞，软件功能不像零件那样能按件卖钱，但它能帮人问出一个好问题：**我们手上有多少“做了但还没起作用”的东西？**

![三把尺子：看结果，不看忙碌](imgs/01.webp)

---

## 徒步队伍里的 Herbie

书里很有名的一段，是 Alex 带着儿子所在的童子军队伍徒步。队伍排成一列，前面的人越走越远，后面越拉越长。[拖住队伍的是走得最慢的男孩 Herbie](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/chapter-13)。

这段故事要说明两件事叠在一起会怎样：

- **依赖事件**：后一步要等前一步。队伍里你不能超过前面的人，工厂里没加工完的零件进不了下一道。
- **统计波动**：每一步的快慢不是固定的，有时快有时慢。

直觉会说：快慢相抵，平均下来就行。实际上不行。前面的人慢了，后面的人只能跟着慢；前面的人快了，后面的人却未必追得上。**落后会往后传，领先却常常传不下去。** 队伍越拉越长，对应到工厂，就是在制品越堆越多。

午饭后，孩子们自己按快慢排了队、快的在前，队伍反而拉得更长。后来他[把顺序倒过来，让 Herbie 走在队首](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/chapter-15)，队伍就不再散开。接着大家[分掉 Herbie 背包里的东西](https://accaglobal.com/an/en/student/exam-support-resources/fundamentals-exams-study-resources/f5/technical-articles/throughput-constraints1.html)，让最慢的人走快一点。先稳住节奏，再给瓶颈减负。

换成数字更清楚。MIT 讲义里有一个三工位的例子：[A 每周 100 件，B 每周 75 件，C 每周 110 件](https://ocw.mit.edu/courses/15-772j-d-lab-supply-chains-fall-2014/1dd429bbbdc60f253a127439dada6ef2_MIT15_772JF14_Lec06.pdf)。假设三者串联、需求充足，按这几个产能推算：

| 改动 | 整条线每周最多 | 说明 |
|------|----------------|------|
| 原样 | 75 件 | 被 B 卡住 |
| 只把 A 提到 150 件 | 75 件 | 多出来的堆在 B 前面 |
| 只把 B 提到 100 件 | 100 件 | 产出真的增加了 |
| 只把 B 提到 125 件 | 100 件 | 约束挪到了 A |

最后一行尤其值得记住：对瓶颈的投入也有上限，超过下一个约束之后，多花的钱换不到产出。

![整条线的产出由 B 决定](imgs/02.webp)

---

## 五个聚焦步骤

约束理论后来把做法概括为[五个聚焦步骤](https://www.tocinstitute.org/five-focusing-steps.html)。MIT 讲义用小说里的工厂逐步对照过一遍，我把两份材料合在一张表里：

| 步骤 | 要回答的问题 | 小说工厂里的做法（据讲义） |
|------|--------------|----------------------------|
| 1. 找出约束（Identify） | 现在是什么在限制产出？ | 认出 NCX-10 机床和热处理炉 |
| 2. 用足约束（Exploit） | 不花大钱，能让它多产出多少？ | 瓶颈设备不因午休停机 |
| 3. 其他服从约束（Subordinate） | 别的环节该怎样配合它？ | 用红、绿标签区分加工优先级 |
| 4. 提升约束（Elevate） | 还不够的话，怎么扩大它的能力？ | 搬回旧机器，热处理外包 |
| 5. 防止惯性（Repeat） | 约束挪走了没有？旧规矩还合适吗？ | 回到第一步，红绿标签后来反而惹出问题 |

几个容易读错的地方：

**第一，“找瓶颈”不等于找最忙的人。** 一个好用的线索是看哪里前面在排队、后面在等料。最忙的环节也可能只是在赶不急的活。

**第二，“用足”排在“扩容”前面。** 讲义里有一句话：[“An hour lost at a bottleneck is an hour lost for the entire system.”](https://ocw.mit.edu/courses/15-772j-d-lab-supply-chains-fall-2014/1dd429bbbdc60f253a127439dada6ef2_MIT15_772JF14_Lec06.pdf) 瓶颈损失的一小时，就是整个系统损失的一小时。所以先查它有没有空转、返工、做了不该它做的事。比如在瓶颈前面加一道质检，别让它把时间花在本来就是废品的料上。TOC Institute 的页面也提醒：过早投资会平添风险，第二、三步做完之后再扩容，甚至可能根本不用扩。

**第三，第五步不是走形式。** 约束一旦解除，最弱的一环就换了地方。为老瓶颈定的优先级规则、审批流程、排班习惯如果原样保留，它们自己就会变成新的限制。很多组织里的“历史规定”正是这么来的。

![五步：先用足，再扩容](imgs/03.webp)

---

## 非瓶颈闲一点，未必是浪费

第三步“服从”最难接受，因为它要求一部分人和机器不要开足马力。

同一份讲义还有一句配对的话：[“An hour saved at a non-bottleneck is a mirage.”](https://ocw.mit.edu/courses/15-772j-d-lab-supply-chains-fall-2014/1dd429bbbdc60f253a127439dada6ef2_MIT15_772JF14_Lec06.pdf) 在非瓶颈上省下的一小时是海市蜃楼。ACCA 的文章说得更具体：有余力的机器如果一直满负荷运转，生产的就是当下并不需要的零件。

那么非瓶颈该按什么节奏干？书里用徒步打比方，讲了鼓和绳；MIT 讲义把工厂里的对应做法称为“鼓、缓冲、绳”（Drum-Buffer-Rope）：

| 部件 | 在队伍里 | 在工厂里 | 在团队里的类比 |
|------|----------|----------|----------------|
| 鼓 | 让 Herbie 打拍子 | 由瓶颈决定生产节奏 | 按评审或验收的处理能力排期 |
| 缓冲 | （徒步的比方里没有） | 瓶颈前保留适量待加工件 | 评审人手边总有一两件准备好的活 |
| 绳 | 用绳子限制队伍拉开 | 按瓶颈的消耗节奏投料 | 在制品到上限就不开新任务 |

讲义描述的工厂做法是：从投料到零件抵达瓶颈大约需要两周，于是瓶颈每加工一批库存，就放出两周后需要的原料。**投料由瓶颈拉动，而不是由“前面的人有空了”推动。**

小说里还有一招：把非瓶颈零件的批量减半。按讲义的说法，这些零件的在制品减半，交付周期从 6～8 周缩短到 3～4 周。批量小了，换线次数会变多，但非瓶颈本来就有闲置时间可以吸收。

这里有个现实的管理难题：如果继续用“人人忙不忙”“设备利用率高不高”来考核，上面这些做法会立刻显得像偷懒。指标不改，服从就做不下去。

![鼓、缓冲、绳各管一件事](imgs/04.webp)

---

## 搬到知识工作上

工厂里的堆积看得见，知识工作的堆积藏在各种列表里。下面这张表是我据上面的原理做的推演，不是书中内容，也没有经过实证检验：

| 可能的约束 | 常见信号 | 先别急着做 | 可以先做 |
|------------|----------|------------|----------|
| 需求不清 | 做到一半反复返工 | 加开发人手 | 动手前写清怎样算完成 |
| 评审排队 | 待审改动越积越多 | 催大家多写 | 限制在制品，缩小每次改动 |
| 决策等人 | 任务卡在“等拍板” | 多开几条并行线 | 攒成选择题，定时集中处理 |
| 发布环节 | 合并了很久没上线 | 优化编码速度 | 缩小发布批次，减少手工步骤 |
| 市场需求 | 做得出来但没人用 | 继续提产能 | 去找用户和渠道 |

最后一行别漏掉。约束不一定在内部，产能过剩时，卡住系统的是订单。

想动手的话，可以用一周做这样一次盘点：

1. 画出一件事从提出到真正起作用的全部环节。
2. 在每个环节旁记下正在排队的件数，以及最老的那件等了多久。
3. 找队列最长、下游常在等它的那一环，先假设它是约束。
4. 一周内只做两件事：拿走它身上不必须由它做的杂活；上游暂停给它加量。
5. 看整体交付有没有变化。没有变化，多半是认错了瓶颈，回到第一步。

AI 工具让写和生成变快以后，我的判断是，很多团队的约束会更靠近验收和决定这一端；这是推断，需要各自用队列数据去验证。个人层面怎样理解“站到瓶颈位置”，我在 [AI、生产力与分配](/posts/ai-productivity-relations/) 里谈过。

它和系统动力学里的“找杠杆”是亲戚。后者关心回路、延迟和规则，适用面更广，做法见 [复杂问题分析五步法](/posts/complex-problem-analysis-five-steps/)。约束理论更窄，也更快上手：它假设眼下有一个主要卡点，先盯住它。

![知识工作里常见的几种约束](imgs/05.webp)

---

## 边界与反方意见

**证据偏向成功故事。** [Mabin 和 Balderstone 2003 年的研究](https://www.emerald.com/insight/content/doi/10.1108/01443570310476636/full/html) 汇总分析了 80 多个成功的 TOC 应用案例，发现运营和财务表现都有显著改善。同一份摘要也写明，尽管广泛检索，没有找到失败报告。这句话要反着读一读：很难相信一种管理方法从不失败，更可能是失败的项目很少被写出来。分析对象本身就是“成功应用”，不能拿它推算成功率。而且案例主要来自制造业。

**方法本身有争议。** [维基百科的条目](https://en.wikipedia.org/wiki/Theory_of_constraints) 列了几类批评：Trietsch 认为鼓-缓冲-绳不如一些竞争方法；Linhares 认为 TOC 处理产品组合决策的方式不太可能得到最优解；Noreen 等人指出，一些关键概念早已出现在管理会计教科书里。

**小说本身是被设计过的。** 工厂里的瓶颈清楚、稳定、找得到，主角每次想通之后效果都很快。现实里常见的情况更麻烦：

| 情况 | 为什么难套用 | 怎么办 |
|------|--------------|--------|
| 瓶颈随任务类型来回跳 | 刚盯住就换了地方 | 按任务类型分开看，或看更长周期 |
| 探索性工作 | 产出难定义，返回重做是常态 | 别用产销率衡量每一步 |
| 多个环节都接近满载 | 很难说只有一个约束 | 整体降低投料，先留出余量 |
| 约束在外部或政策上 | 内部优化碰不到它 | 把规则和市场也列进候选 |

还有一点要提防：“非瓶颈可以闲着”不等于“非瓶颈不重要”。余力是用来吸收波动的。把闲下来的人全部裁掉或塞满，下一次波动就会造出新的瓶颈。这和 [系统思维与反脆弱](/posts/systems-thinking-antifragile/) 里说的保留冗余是同一个道理。

![什么时候要打个问号](imgs/06.webp)

---

## 总结

1. **目标先于效率。** 没说清系统为了什么，忙碌和产出很容易混为一谈。
2. **约束决定节奏。** 找到它、用足它、让别处配合它，最后才扩容；约束挪了就重来。
3. **保持怀疑。** 把“这里是瓶颈”当成待检验的假设，用整体交付有没有变化来判断对错。

如果只带走一个动作：下次想提速之前，先问一句“这一步快了，最后交付的东西会变多吗”。答不上来，就先去看队列。

## 参考阅读

- [The Goal (novel)](https://en.wikipedia.org/wiki/The_Goal_(novel))，Wikipedia，访问于 2026-12-24
- [The Goal 全书梗概](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/summary) 与 [第 13 章](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/chapter-13)、[第 15 章梗概](https://www.litcharts.com/lit/the-goal-a-process-of-ongoing-improvement/chapter-15)，LitCharts，访问于 2026-12-24
- [The Five Focusing Steps](https://www.tocinstitute.org/five-focusing-steps.html)，TOC Institute，访问于 2026-12-24
- [The Goal 课程讲义（15.772J D-Lab: Supply Chains, Lecture 6）](https://ocw.mit.edu/courses/15-772j-d-lab-supply-chains-fall-2014/1dd429bbbdc60f253a127439dada6ef2_MIT15_772JF14_Lec06.pdf)，MIT OpenCourseWare，2014 年秋
- [Throughput accounting and the theory of constraints, part 1](https://accaglobal.com/an/en/student/exam-support-resources/fundamentals-exams-study-resources/f5/technical-articles/throughput-constraints1.html)，ACCA，访问于 2026-12-24
- [The performance of the theory of constraints methodology](https://www.emerald.com/insight/content/doi/10.1108/01443570310476636/full/html)，Mabin & Balderstone，IJOPM（Emerald），2003
- [Theory of constraints](https://en.wikipedia.org/wiki/Theory_of_constraints)，Wikipedia，访问于 2026-12-24

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

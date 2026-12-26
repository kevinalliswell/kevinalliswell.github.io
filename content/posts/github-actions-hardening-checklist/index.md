---
title: "GitHub Actions 安全加固清单：默认值变了，旧工作流要重查一遍"
date: 2026-12-24T23:09:50+08:00
draft: false
tags: ["GitHub Actions", "GitHub", "工程实践", "教程", "安全"]
categories: ["技术"]
author: "Kevin"
description: "按触发器、令牌、脚本注入、第三方 action、缓存与 runner 五道关检查工作流，附 2026 年几项默认值变化和一份可照抄的清单。"
---

> 一个跑了很久、一直是绿灯的工作流，只能说明它能跑通，不能说明它安全。

## 先讲结论

1. **只固定 action 版本不够。** 触发器、令牌权限、输入处理、缓存边界和 runner 环境要一起看。
2. **2026 年有几项默认值和能力变了**：公开仓库默认拦截 `pull_request_target`、不可信触发器对默认分支缓存只读、依赖锁文件正式可用。旧教程里的不少说法要重新核对。
3. **平台默认值只是兜底。** 私有仓库不在部分默认保护范围内，自己写的脚本注入，平台也不会替你改。

本文据 GitHub 官方文档、官方 changelog 和公开事故通报整理，配置示例没有逐一实跑，请先在测试仓库验证。资料查阅日期为 2026-12-24。

---

## 为什么旧工作流值得重查

先把名词说清楚。**工作流**（workflow）是仓库里的一个 YAML 文件，写着“什么时候、用什么权限、跑哪些步骤”。**action** 是别人打包好的步骤，用 `uses:` 一行引进来。**runner** 是真正执行这些步骤的机器。换句话说，工作流等于一段拿着你仓库钥匙、会自动运行的脚本。

这把钥匙被人借走过，有两起公开事故可以对照。

第一起是 `tj-actions/changed-files`。据 [GitHub 安全公告](https://github.com/advisories/GHSA-mrrh-fwg8-r2c3)，2025-03-14 到 03-15 之间，攻击者把多个版本 tag 改指向一个恶意提交，超过 23,000 个仓库受影响，CI 里的密钥被打印进日志。用户的工作流一个字没改，跑的代码却换了。

第二起是 TanStack。据其[官方复盘](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem)，2026-05-11 19:20 到 19:26（UTC），攻击者发布了 42 个 npm 包的 84 个恶意版本。链条分三段：

| 环节 | 发生了什么 | 失守的边界 |
|------|------------|------------|
| 触发器 | 一个 `pull_request_target` 工作流检出并构建了 fork 的代码 | 外部代码进了主仓库的上下文 |
| 缓存 | 恶意代码污染了缓存，之后被发版工作流恢复出来 | 低信任任务影响了高信任任务 |
| 令牌 | 恶意代码从 runner 进程内存里提取 OIDC 令牌，直接向 npm 发包 | 发版身份被冒用 |

复盘特别指出：没有 npm 令牌被盗，发版工作流本身也没被改；三个弱点缺了任何一个，这次攻击都不成立。这正是要按“关”来检查的原因：每一关单独看都像小问题，串起来才致命。

![一条攻击链穿过三道边界](imgs/01.webp)

---

## 第一关：触发器，谁能让工作流跑起来

**触发器**就是 `on:` 下面那几行。人话版本：它决定谁按得动这个按钮，以及按下之后手里拿着什么权限。

`pull_request` 和 `pull_request_target` 名字很像，信任级别完全不同。下表据[官方指南](https://docs.github.com/en/actions/reference/security/securely-using-pull_request_target)整理，针对默认设置下来自 fork 的 PR：

| 对比项 | `pull_request` | `pull_request_target` |
|--------|----------------|------------------------|
| 工作流文件取自 | PR 的合并提交 | 主仓库默认分支 |
| `GITHUB_TOKEN` | 只读 | 主仓库的令牌，默认可读写 |
| 其他密钥 | 拿不到 | 拿得到 |
| 适合做什么 | 跑外部贡献者的构建和测试 | 打标签、分类这类不执行 PR 代码的事 |

`pull_request_target` 本身默认不执行 fork 的代码。危险出现在有人为了“让外部 PR 也能用密钥跑测试”，手动把检出目标改成 PR 的代码：

```yaml
# 危险写法，只作反例
on: pull_request_target
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
        with:
          ref: ${{ github.event.pull_request.head.sha }}
          allow-unsafe-pr-checkout: true   # 主动关掉了保护
      - run: make test                     # 执行的是对方的 Makefile
```

现在有两层新保护：

- **checkout 层**：[actions/checkout](https://github.com/actions/checkout) v7 起，在 `pull_request_target` 和 `workflow_run` 下默认拒绝检出 fork PR 的代码，要显式设 `allow-unsafe-pr-checkout: true` 才放行。官方同时说明，用 `git fetch`、`gh pr checkout` 或下载产物再执行，不在这层保护内。
- **仓库策略层**：据 [2026-11-02 的公告](https://github.blog/changelog/2026-11-02-pull_request_target-blocked-by-default-december-2/)，从 2026-12-02 起，公开仓库默认拦截 `pull_request_target`，除非事件策略显式放行；私有和内部仓库、GitHub Enterprise Server 不受影响。

这项策略属于 [workflow execution protections](https://github.blog/changelog/2026-09-17-workflow-execution-protections-in-github-actions-generally-available/)（2026-09-17 正式可用）：可以按“谁能触发、哪些事件能触发”设规则，细到单个工作流文件，并有只观察不拦截的 evaluate 模式。

**这一关要做的**：搜一遍 `pull_request_target` 和 `workflow_run`。能换成 `pull_request` 就换；确实要留，就保证 PR 带来的内容只当数据读，绝不执行。

![这个触发器该不该用](imgs/02.webp)

---

## 第二关：令牌与密钥，出事时能丢多少

**`GITHUB_TOKEN`** 是 GitHub 在每个 job 开始前自动发的临时令牌，权限限于当前仓库，[job 结束或到达最长有效期就失效](https://docs.github.com/en/actions/concepts/security/github_token)。临时不等于无害：在有效期内，它能做权限允许的一切。

据[仓库设置文档](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository)，个人账号下**新建**的仓库，默认只给 `contents` 和 `packages` 读权限。组织仓库沿用组织设置，老仓库要自己去 Settings 里看，别假设它是收紧的。

更稳的做法是写在文件里。顶层给最小权限，哪个 job 需要写，单独给：

```yaml
permissions:
  contents: read          # 全局只读

jobs:
  triage:
    runs-on: ubuntu-latest
    permissions:
      issues: write       # 只有这个 job 能写 issue
    steps:
      - env:
          GH_TOKEN: ${{ secrets.GITHUB_TOKEN }}
        run: gh issue list --repo "$GITHUB_REPOSITORY"
```

注意一条规则：[只要在 `permissions` 里写了任意一项，没写的全部变成 `none`](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax)。上面的 `triage` 覆盖了顶层设置，它没有声明 `contents`，如果要 `checkout` 私有仓库，得把 `contents: read` 补上。

密钥方面，[安全使用参考](https://docs.github.com/en/actions/reference/security/secure-use)里有三条常被忽略：

- 有仓库写权限的人，就能读到仓库里配置的全部密钥，所以密钥本身的权限要小。
- 不要把一整段 JSON 或 YAML 存成一个密钥，日志打码靠精确匹配，结构化内容容易漏。
- 部署类密钥放进 environment，配 required reviewers，审批通过前 job 拿不到。

访问云资源时，优先用 **OIDC**。人话版本：不在 GitHub 里存云厂商的长期密码，而是让工作流每次出示“我是哪个仓库的哪个工作流”的身份证明，云端核对后发一张[只在这个 job 内有效的短期令牌](https://docs.github.com/en/actions/concepts/security/openid-connect)。但 TanStack 的例子说明它不是护身符：job 里一旦跑了恶意代码，`id-token: write` 给出的身份同样能被拿走。所以 `id-token: write` 只给真正发版或部署的那个 job，云端的信任条件也要写窄。

跨仓库读私有依赖时该用哪种令牌，我在[CI 怎么安全地读另一个私有仓库](/posts/github-token-private-dependency-ci/)里单独写过；发版要写另一个仓库的情形，见[源码私有、安装包公开](/posts/private-source-public-releases/)。

![权限给宽与给窄](imgs/03.webp)

---

## 第三关：脚本注入，别让标题变成命令

**脚本注入**就是别人填的文字被当成命令执行。原因很朴素：`run:` 里的 `${{ }}` 会在脚本运行**之前**先被替换成实际值，再交给 shell。

[官方文档](https://docs.github.com/en/actions/concepts/security/script-injections)的例子是 PR 标题。下面两段看起来差不多：

```yaml
# 危险：标题直接拼进脚本
- run: |
    title="${{ github.event.pull_request.title }}"
    echo "$title"

# 安全：经环境变量传入
- env:
    TITLE: ${{ github.event.pull_request.title }}
  run: |
    echo "$TITLE"
```

第一段里，如果有人把标题起成 `a"; ls $GITHUB_WORKSPACE"`，引号会提前闭合，`ls` 就被执行了。第二段里，标题只是变量的值，不参与生成脚本。

哪些字段要当外部输入？文档的经验是：以 `body`、`title`、`head_ref`、`ref`、`label`、`message`、`name`、`email`、`default_branch`、`page_name` 结尾的上下文。分支名也算，它能包含的字符比直觉中多。

另一个办法是不写内联脚本，改用 action，把值当参数传进去。无论哪种，shell 里的变量都记得加双引号。

这一关平台帮不上多少忙，只能自己查。仓库可以开启 CodeQL 对 Actions 工作流的扫描，作为第二双眼睛。

---

## 第四关：第三方 action，你审过的和实际跑的是不是同一份

`uses: some-org/some-action@v3` 里的 `v3` 是一个 tag。tag 能移动，你当初看过的代码，和今天运行的代码未必相同。同一个 job 里的一个恶意 action，足以碰到后续步骤和令牌。

三种引用方式的差别：

| 方式 | 上游挪了 tag 会怎样 | 是否覆盖间接依赖 | 备注 |
|------|---------------------|------------------|------|
| 写 tag 或分支 | 直接跟着变 | 否 | 只适合你充分信任的作者 |
| 固定完整提交 SHA | 不受影响 | 否 | 可读性差，要核对 SHA 来自原仓库而非 fork |
| 依赖锁文件 | 仍跑锁定的提交 | 是（可复用工作流除外） | 2026-10-28 正式可用 |

**依赖锁文件**可以理解成 `package-lock.json` 的 Actions 版：工作流里照写 `@v3` 这类引用，实际运行哪个提交，由 `.github/workflows/actions.lock` 记录。官方[安全使用参考](https://docs.github.com/en/actions/reference/security/secure-use)把它列为目前最强的保护，不能用锁文件的仓库再退回固定 SHA。生成方式见[操作文档](https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies)：

```bash
gh extension install github/gh-actions-lock
gh actions-lock                              # 处理全部工作流
gh actions-lock .github/workflows/ci.yml     # 或只接入一个
```

三个容易踩的点：

- **它会改工作流文件。** 比如把 `@v3` 改写成更具体的 `@v3.1.0`，提交前看完整个 diff。
- **可复用工作流不在覆盖范围内。** `jobs.<job_id>.uses` 调用别的仓库时，仍用完整 SHA 固定，或让对方仓库也接入锁文件。
- **锁住不等于可信。** [发布公告](https://github.blog/changelog/2026-10-28-github-actions-workflow-lockfiles-are-generally-available/)原话的意思是：它防止依赖意外变化，但不判断依赖是否安全，锁之前要先审。

公告写的适用范围包括 Free、Team 和 Enterprise Cloud；操作文档页头的适用范围只标了 Enterprise Cloud。两处写法不一致，以你仓库里实际能否使用为准。更新可以交给 Dependabot，它会在同一个 PR 里同步锁文件。

![三种引用方式](imgs/04.webp)

---

## 第五关：缓存与 runner，上一次运行会不会害到下一次

**缓存**是为了少下载依赖，把文件存起来给以后的运行用。风险就在“以后”两个字：低信任的任务写进去，高信任的任务读出来执行，权限边界就被绕过了。TanStack 的复盘指出，当时把 `permissions` 设成只读也挡不住缓存写入，因为缓存用的是另一套令牌。

GitHub 在 [2026-06-26 调整了默认值](https://github.blog/changelog/2026-06-26-read-only-actions-cache-for-untrusted-triggers/)：当触发事件可以由没有写权限的人发起，且运行上下文和缓存范围来自默认分支时，只发**只读**缓存令牌。公告举的例子包括 `pull_request_target`、`issue_comment` 和由 fork PR 级联出的 `workflow_run`。

实际影响：

- 这类工作流仍能读缓存，写入会在日志里给警告，job 继续跑。
- `push`、`schedule`、`workflow_dispatch` 等仍可读写默认分支缓存。
- 想让低信任工作流用上缓存，由 `push` 这类工作流负责写，它只负责读。

现在还可以用 `cache-mode` 显式声明 `read`、`write`、`write-only` 或 `none`。要收紧就写 `cache-mode: read` 或 `none`；在低信任触发器上写 `cache-mode: write` 或 `write-only`，等于把默认保护撤掉，[语法文档](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax)对此有明确警告。

runner 是同一个问题的硬件版。GitHub 托管的 runner 每次是干净的临时虚拟机，自托管的没有这个保证，可能被一次恶意运行长期控制。[官方建议](https://docs.github.com/en/actions/reference/security/secure-use)是公开仓库几乎永远不要用自托管 runner；私有仓库也要谨慎，因为能 fork 并提 PR 的人同样够得着它。即时注册、只跑一个 job 的 JIT runner 有帮助，但复用同一台硬件仍可能残留信息。自托管的搭建和踩坑见[把闲置电脑变成构建机](/posts/self-hosted-runner-windows-build/)。

![缓存与 runner 的边界](imgs/05.webp)

---

## 一份可以照着过的清单

建议按这个顺序过，前面的项目通常后果更重：

| 序号 | 检查项 | 通过标准 |
|------|--------|----------|
| 1 | `pull_request_target`、`workflow_run` | 能删则删；保留的不执行 PR 内容 |
| 2 | `allow-unsafe-pr-checkout` | 搜不到，或每一处都有书面理由 |
| 3 | 默认令牌权限 | 仓库设置为只读，文件顶层写 `permissions` |
| 4 | 写权限与 `id-token: write` | 只在需要它的 job 上 |
| 5 | `run:` 里的 `${{ }}` | 外部输入一律经环境变量 |
| 6 | 第三方 action | 有锁文件，或固定完整 SHA |
| 7 | 可复用工作流 | 固定完整 SHA |
| 8 | 缓存 | 低信任工作流没有 `cache-mode: write` 或 `write-only` |
| 9 | 自托管 runner | 不挂公开仓库；机器上不放无关密钥 |
| 10 | 工作流改动 | `.github/workflows` 列入 CODEOWNERS |

第 10 项要配合分支规则要求 code owner 审批才有约束力。另外两个顺手项：关掉“允许 Actions 创建和批准 PR”（个人账号新仓库默认就是关的）；开启 Dependabot 更新 action。注意 Dependabot 的漏洞告警[不覆盖按 SHA 固定的 action](https://docs.github.com/en/actions/reference/security/secure-use)，选固定 SHA 的人要自己盯公告。

### 边界与反方意见

**“我是私有仓库的个人项目，有必要吗？”** 外部 PR 带来的风险确实小很多。但第三方 action 被篡改和仓库公开不公开无关，权限和锁定这两项照样值得做。

**“加固太费事，会拖慢开发。”** 有道理。锁文件带来更多 diff，审批会让部署多等一会儿。我的判断是按后果分级：只跑测试、没有密钥的工作流，做到只读权限加锁定依赖即可；能发版、能部署的工作流，清单全过。

**“平台默认值越来越严，不用自己管了。”** 默认拦截只覆盖公开仓库，已经配过事件策略的仓库按你自己的策略走；缓存只读可以被一行 `cache-mode: write` 或 `write-only` 撤销；脚本注入和过宽的权限，仍然是你写的。

**清单过完也不等于安全。** 它管不了上游依赖自带的恶意代码，也管不了维护者账号被盗。它做的是缩小出事时能波及的范围。

![加固清单的五道关](imgs/06.webp)

---

## 总结

把工作流当成一段拿着钥匙的自动脚本来审，问五句话：谁能让它跑？它拿着什么权限？外面来的文字会不会被执行？用的别人代码是不是审过的那一份？这次运行会不会影响下一次？

如果时间很少，先做两件事：搜 `pull_request_target`，再给每个工作流补上 `permissions: contents: read`，跑一次看哪个 job 报权限不足，逐个单独授权。如果你有像[GitHub 热点日报](/posts/github-hot-digest-automation/)这样定时运行、还要往仓库提交内容的工作流，它需要 `contents: write`，正好是单独授权、重点复查的对象。

## 参考阅读

- [Secure use reference](https://docs.github.com/en/actions/reference/security/secure-use)，GitHub Docs，页面无日期
- [Securely using pull_request_target](https://docs.github.com/en/actions/reference/security/securely-using-pull_request_target)，GitHub Docs，页面无日期
- [Script injections](https://docs.github.com/en/actions/concepts/security/script-injections)，GitHub Docs，页面无日期
- [GITHUB_TOKEN](https://docs.github.com/en/actions/concepts/security/github_token)，GitHub Docs，页面无日期
- [Managing GitHub Actions settings for a repository](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository)，GitHub Docs，页面无日期
- [Workflow syntax for GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax)，GitHub Docs，页面无日期
- [OpenID Connect](https://docs.github.com/en/actions/concepts/security/openid-connect)，GitHub Docs，页面无日期
- [Workflow dependency lockfiles](https://docs.github.com/en/actions/concepts/security/workflow-dependency-lockfiles)，GitHub Docs，页面无日期
- [Locking action dependencies](https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies)，GitHub Docs，页面无日期
- [actions/checkout](https://github.com/actions/checkout)，GitHub，README 无日期
- [GitHub Actions workflow lockfiles are generally available](https://github.blog/changelog/2026-10-28-github-actions-workflow-lockfiles-are-generally-available/)，GitHub Changelog，2026-10-28
- [pull_request_target blocked by default December 2](https://github.blog/changelog/2026-11-02-pull_request_target-blocked-by-default-december-2/)，GitHub Changelog，2026-11-02
- [Workflow execution protections generally available](https://github.blog/changelog/2026-09-17-workflow-execution-protections-in-github-actions-generally-available/)，GitHub Changelog，2026-09-17
- [Read-only Actions cache for untrusted triggers](https://github.blog/changelog/2026-06-26-read-only-actions-cache-for-untrusted-triggers/)，GitHub Changelog，2026-06-26
- [tj-actions/changed-files 安全公告 GHSA-mrrh-fwg8-r2c3](https://github.com/advisories/GHSA-mrrh-fwg8-r2c3)，GitHub Advisory Database，2025-03-15
- [Postmortem: TanStack npm supply-chain compromise](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem)，TanStack，2026-05-11

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

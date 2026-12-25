---
title: "装依赖前先等几天：发布冷静期与供应链防线"
date: 2026-12-24T23:10:57+08:00
draft: false
tags: ["教程", "工程实践", "风险管理", "GitHub", "自动化"]
categories: ["技术"]
author: "Kevin"
description: "用几行配置让 uv、npm、pnpm 不在新版本刚发布时就装上它，并讲清冷静期挡得住什么、挡不住什么、怎么给紧急修复开例外"
---

> 很多恶意版本活不过几天。你要做的不一定是比攻击者聪明，先别当第一批安装的人。

---

## 先讲结论

1. **发布冷静期（cooldown）是性价比很高的一道防线**：新版本发布后先放几天，解析依赖时当它不存在。几行配置，不需要买工具。
2. **它只挡“很快被发现”的那类投毒**。长期潜伏的后门挡不住，所以还要配上锁文件和“默认不跑安装脚本”。
3. **配之前先看单位和默认值**：uv 写时长，npm 写天数，pnpm 写分钟；有的工具默认开着，有的默认关着。

本文的配置写法据各家官方文档整理。uv 和 npm 的部分行为起草时在本机实测过（macOS 27.2，uv 0.13.6，npm 11.21.3，2026-12-24），pnpm 没有实测。

---

## 一、为什么要等几天

依赖投毒的常见剧本是：攻击者拿到某个包的发布权限，推一个带恶意代码的新版本，等下游的开发机和 CI 在下一次安装时自动拉走。版本范围写的是 `^5` 这类“兼容即可”时，新版本一出现就会被选中。

一个公开事故可以说明节奏。据 [TanStack 的事故复盘](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem)，2026-05-11 的 19:20 到 19:26（UTC），攻击者在 42 个 `@tanstack/*` 包上发布了 84 个恶意版本。安装到受影响版本时，恶意代码会借安装期的生命周期脚本运行。这是别人的公开事故，不是我的经历。

之后的时间线是这样的：

| 时间（UTC，2026-05-11） | 发生了什么 |
|---|---|
| 19:20:39 | 第一批恶意版本进入 npm registry |
| 19:46 | 外部研究者提交 issue，事情公开 |
| 21:03 | 84 个版本全部标记为弃用（deprecate） |
| 23:55:26 | 最后一个 tarball（安装包文件）被 npm 移除 |

发现得很快，复盘里说是发布后 20 到 26 分钟。但“发现”不等于“装不到”：复盘写明，因为 npm 的撤包限制，要靠 npm 在服务端移除文件，这多出了几个小时的可安装时间。

这里是我的推断：如果你的工具只接受发布满 1 天的版本，那么从第一批发布到最后一个文件移除的这几个小时里，这些版本一直不够“老”，不会被选中。

![一次投毒的时间线](imgs/01.webp)

---

## 二、冷静期是什么，窗口有多长

**人话解释**：冷静期就是给解析器加一条规则，“发布不满 N 天的版本，当作不存在”。

**例子**：某个库昨天发了 2.0.1，你设了 7 天冷静期，今天安装拿到的还是 2.0.0，一周后才轮到 2.0.1。这一周里，安全厂商、其他用户和包仓库有时间发现问题并下架。

William Woodruff 在 2025-11-21 的[文章](https://blog.yossarian.net/2025/11/21/We-should-all-be-using-dependency-cooldowns)里整理了 10 起供应链攻击的“机会窗口”（恶意内容能伤到下游的大致时长）。下面节选其中几起：

| 事件 | 窗口（约） |
|---|---|
| rspack | 1 小时 |
| Nx | 4 小时 |
| web3.js | 5 小时 |
| tj-actions | 3 天 |
| Kong Ingress Controller | 10 天 |
| xz-utils | 5 周 |

他的结论是：10 起里有 8 起窗口不到一周，7 天冷静期能挡住其中绝大部分，14 天能挡住除 1 起以外的全部。他同时写明冷静期不是万能药。要注意样本很小，是挑出来的知名事件，不能当成概率用。

GitHub 在 2026-07-23 的[官方博客](https://blog.github.com/security/supply-chain-security/the-case-for-a-cooldown-why-dependabot-now-waits-before-issuing-version-updates/)里给了类似判断：被投毒的版本往往寿命很短，通常几小时内就被发现。Dependabot（GitHub 的自动升级依赖机器人）因此默认等发布满 3 天才开版本升级 PR。

![机会窗口有长有短](imgs/02.webp)

---

## 三、三个工具怎么配

先看对照表，再看各自的写法。

| 项目 | uv | npm | pnpm |
|---|---|---|---|
| 配置项 | `exclude-newer` | `min-release-age` | `minimumReleaseAge` |
| 单位 | 时长，如 `1 week` | 天 | 分钟 |
| 默认值 | 需自己配 | 空（npm 12 也是） | 1440（1 天） |
| 按包例外 | `exclude-newer-package` | `min-release-age-exclude` | `minimumReleaseAgeExclude` |

单位是最容易踩的坑：同样写一个 `7`，在 npm 里是 7 天，在 pnpm 里是 7 分钟。一周在 pnpm 里要写 `10080`。

### uv（Python）

写在 `pyproject.toml` 里：

```toml
[tool.uv]
exclude-newer = "1 week"
```

[uv 文档](https://docs.astral.sh/uv/concepts/resolution/)说明：时长可以写 `1 week` 或 ISO 8601 的 `P7D`，不接受“月”和“年”。实测写 `1 month`，uv 直接报错并提示改用天数。

两个细节：

- 它比较的是每个发布文件的上传时间。私有索引如果不提供上传时间，对应文件会被当作不可用，需要为这个包或这个索引单独关掉。
- 用相对时长时，`uv.lock` 里会记下这个时长。实测跑 `uv lock` 后，锁文件里是 `exclude-newer-span = "P1W"`。文档说明，锁文件不会只因为时间流逝就自动更新。

### npm

项目根目录的 `.npmrc`：

```ini
min-release-age=7
```

[npm 文档](https://docs.npmjs.com/cli/v12/using-npm/config)的定义是只安装发布超过给定天数的版本。另有一个 `before` 参数接受具体日期，同一来源里两个都设了时，`before` 优先。内部包可以用 `min-release-age-exclude[]=@example-org/*` 放行。

### pnpm

写在 `pnpm-workspace.yaml` 里（[pnpm 文档](https://pnpm.io/settings)说明 `.npmrc` 只读认证、registry、代理等设置）：

```yaml
minimumReleaseAge: 10080
minimumReleaseAgeExclude:
  - webpack   # 示例：确实需要即时更新的包
```

[依赖解析设置页](https://pnpm.io/settings/dependency-resolution)里有两个默认行为值得注意：

- **默认的 1 天是“软”的**。`minimumReleaseAgeStrict` 在你没有显式配置冷静期时为 `false`：版本范围内找不到够老的版本时，pnpm 会退而使用不满足条件的版本，让安装成功。你显式写了 `minimumReleaseAge`，它才默认严格。
- **缺发布时间时默认放行**。`minimumReleaseAgeIgnoreMissingTime` 默认 `true`，有些私有 registry 和镜像不返回时间字段，检查会被跳过。这和 uv 的“没时间就当不可用”正好相反。

用 Dependabot 的话，在 `dependabot.yml` 里调整（[选项参考](https://docs.github.com/en/code-security/reference/supply-chain-security/dependabot-options-reference)）：

```yaml
version: 2
updates:
  - package-ecosystem: "npm"
    directory: "/"
    schedule:
      interval: "weekly"
    cooldown:
      default-days: 7
```

注意它只管机器人开升级 PR，不管你在终端里手动安装。两层要分别配。

![三个工具的写法对照](imgs/03.webp)

---

## 四、被挡住时长什么样，怎么开例外

冷静期迟早会挡住你想要的版本，最好提前认识报错。

### 实测结果

用 uv 解析 `requests`（`uv pip compile`），不加限制得到 2.34.2；加上 `--exclude-newer "365 days"` 得到 2.32.5。再故意指定 2.34.2，同时把冷静期设成 `1000 days`，解析失败，提示里写明 `requests` 被 `exclude-newer` 过滤，并给出该版本的发布时间和例外写法。

npm 这边，把 `min-release-age` 设成 2000 这样的夸张值，并钉死当时最新的 `express@5.3.0` 去解析（只生成锁文件），得到 `ETARGET`，报错是找不到“某日期之前”的匹配版本。如果只写包名 `express`，npm 不报错，会直接退到够老的 4.17.1。它没有直接点名是哪个配置导致的。所以看到 `ETARGET` 带着 `with a date before`，先去查冷静期。

### 例外只放行你点名的包

两个工具上实测结果一致：**放行一个包，不会连带放行它的依赖**。

| 操作 | 结果 |
|---|---|
| uv：`--exclude-newer-package requests=false` | `requests` 拿到 2.34.2，它的几个依赖仍是旧版本 |
| npm：`--min-release-age-exclude=express` | 报错从 express 变成了它的依赖 `accepts` |

这是合理的设计，但意味着紧急升级时可能要多放行几个包。

### 紧急安全修复怎么办

冷静期最直接的代价是：修漏洞的版本也是“新版本”。[npm 文档](https://docs.npmjs.com/cli/v12/using-npm/config)写明，当冷静期挡住了 `npm audit fix` 要装的补丁时，npm 会保留有漏洞的版本、给出警告并以非零码退出。要装上它，得把包加进例外列表。

Dependabot 则区分两类更新：冷静期只作用于版本更新，安全更新照常立刻开 PR。

我建议的例外流程是四步：确认漏洞公告确实对应这个版本；只放行点名的包；在 PR 里写明原因；版本过了冷静期就把例外删掉。最后一步常被忘掉，而 pnpm 的例外按包名写时会对该包所有版本生效，长期留着等于这个包没有冷静期。

![放行紧急修复的四步](imgs/04.webp)

---

## 五、另外两道防线：锁文件和安装脚本

只靠冷静期不够。它管“选哪个版本”，下面两项管“装的是不是审过的那份”和“装的时候能不能执行代码”。

### 锁文件：装审过的那一份

锁文件记录了解析出的确切版本。提交它，并让 CI 按锁文件安装而不是重新解析：uv 用 `uv sync --locked`，npm 用 `npm ci`。升级依赖变成一个看得见 diff 的 PR。

反过来也要记住：冷静期不是对锁文件的事后体检。pnpm 文档说明，安装时默认会对已加载锁文件里的条目重新套用 `minimumReleaseAge`；别的工具不要想当然，以各自文档为准。

锁文件里有私有依赖时，CI 还要解决读取权限问题，可以参考[CI 怎么安全地读另一个私有仓库](/posts/github-token-private-dependency-ci/)。

### 安装脚本：默认不跑

`postinstall` 这类脚本让“安装”变成了“执行”。拿到一个恶意版本，只下载和已经运行了它的脚本，后果差很多。

| 工具 | 现状（据官方文档） |
|---|---|
| pnpm | 依赖的构建脚本不在 `allowBuilds` 里就不跑；`strictDepBuilds` 默认开 |
| npm 12 | 依赖生命周期脚本默认不跑；git 依赖和远程 URL 依赖默认不解析 |
| npm 11 及更早 | 要自己配；本机 11.21.3 的 `ignore-scripts` 默认是 `false` |
| uv | 可用 `--no-build` 禁止从源码包构建 |

[GitHub 在 2026-07-08 的公告](https://blog.github.com/changelog/2026-07-08-npm-install-time-security-and-gat-bypass2fa-deprecation/)称 npm v12 已正式发布。升级后需要跑脚本的包，用 `npm approve-scripts --allow-scripts-pending` 审批，再把生成的允许清单提交进仓库。

pnpm 还有一项 `blockExoticSubdeps`，默认开启，阻止间接依赖来自 git 仓库或直链压缩包。回头看 TanStack 那次，复盘描述的路径是恶意版本带了一个指向 git 提交的可选依赖，再由它的脚本执行代码。按上面的默认值推断，npm 12 和 pnpm 的设置能切断这条路；这一点没有实测。

![三道防线各管一段](imgs/05.webp)

---

## 六、边界和反方意见

### 它挡不住什么

GitHub 那篇博客说得很直接：冷静期对“打持久战”的攻击作用很小，包括埋进版本里长期休眠的后门、维护者自己搞破坏、构建系统被攻陷。Woodruff 表里的 xz-utils 窗口约 5 周，7 天冷静期挡不住。

另外几类也不在它的范围内：

- 老版本里早就存在的普通漏洞，冷静期反而可能推迟你拿到修复。
- 一开始就是恶意的新包，等几天它还是恶意的。
- 不走 registry 的依赖。比如 uv 的 `exclude-newer` 只作用于 registry 里的包，git 依赖不受限。

### “大家都等，谁来踩雷”

常见的质疑是：冷静期靠别人先装、先中招，自己搭便车。如果人人都等 7 天，问题是不是只推迟了 7 天？

我的看法是这个质疑有道理，但不至于让人放弃它。发现恶意版本不只靠“有人中招”，TanStack 那次是外部研究者在二十多分钟内发现的，扫描发布内容并不需要先在生产环境里安装。不过它确实说明一件事：冷静期是借来的时间，时间里得有人在看。对个人和小团队来说，这个“有人”通常是别人，所以不要把它当成自己的审查。

### 几天合适

我的判断：

| 场景 | 建议起点 |
|---|---|
| 个人项目、内部工具 | 7 天 |
| 要求快速跟进上游 | 3 天 |
| 变动本来就少的服务 | 14 天 |
| 自己组织发布的内部包 | 放行，用发布权限管住 |

这些是经验性的起点，不是标准。天数越长，挡住的越多，拿到正常修复也越慢。

![冷静期的能与不能](imgs/06.webp)

---

## 总结

想马上动手，按这个顺序做：

1. **查版本和默认值**：看看自己用的 npm 是不是 12，pnpm 有没有显式配置冷静期。
2. **写进项目配置文件**，不要只写在个人全局配置里，这样队友和 CI 读到的是同一份。
3. **提交锁文件**，CI 用按锁安装的命令。
4. **关掉不需要的安装脚本**，需要的逐个放行。
5. **写下例外规则**：谁能放行、写在哪、什么时候删。
6. **验证一次**：在没有锁文件的临时目录里把天数调得很大，确认解析到的是旧版本，或在范围内没有旧版本时报错，再删掉临时目录。不要在已有锁文件的项目里试：npm 实测按锁文件安装照样成功。pnpm 会不会这样没有实测。

最后一条别省。配置项拼错、写错文件或工具版本太旧时，你可能以为开了防线，实际没有。

依赖之外，构建产物的交付和构建机本身也是链条上的环节，可以接着看[源码私有、安装包公开](/posts/private-source-public-releases/)和[把闲置电脑变成构建机](/posts/self-hosted-runner-windows-build/)。

---

## 参考阅读

- [TanStack 供应链事故复盘（英文）](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem)，TanStack，事件日期 2026-05-11
- [We should all be using dependency cooldowns](https://blog.yossarian.net/2025/11/21/We-should-all-be-using-dependency-cooldowns)，William Woodruff，2025-11-21
- [The case for a cooldown: Why Dependabot now waits before issuing version updates](https://blog.github.com/security/supply-chain-security/the-case-for-a-cooldown-why-dependabot-now-waits-before-issuing-version-updates/)，GitHub Blog，2026-07-23
- [npm v12 安装期安全默认值公告（英文）](https://blog.github.com/changelog/2026-07-08-npm-install-time-security-and-gat-bypass2fa-deprecation/)，GitHub Changelog，2026-07-08
- [uv：Resolution](https://docs.astral.sh/uv/concepts/resolution/)，Astral，2026-12-24 访问
- [npm CLI v12：config](https://docs.npmjs.com/cli/v12/using-npm/config)，npm Docs，2026-12-24 访问
- [pnpm：Supply chain security](https://pnpm.io/supply-chain-security)，pnpm，2026-12-24 访问
- [pnpm：Dependency resolution settings](https://pnpm.io/settings/dependency-resolution)，pnpm，2026-12-24 访问
- [pnpm：Settings](https://pnpm.io/settings)，pnpm，2026-12-24 访问
- [Dependabot options reference](https://docs.github.com/en/code-security/reference/supply-chain-security/dependabot-options-reference)，GitHub Docs，2026-12-24 访问

> 本文由 AI 代理起草，经作者确认后发布；事实来源见上方“参考阅读”。

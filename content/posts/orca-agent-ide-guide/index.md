---
title: "Orca 完全使用指南：把 Claude Code、Codex 放进同一个并行编排台"
date: 2026-12-10T09:23:13+08:00
draft: false
tags: ["教程", "AI", "AI Agent", "Claude Code", "Codex", "Orca"]
categories: ["技术"]
author: "Kevin"
description: "Orca 是一个开源的 agent IDE：每个任务一个 git worktree、一个 agent、一个浏览器。本文讲清它的概念模型、上手步骤、审阅合并流程、CLI 与远程运行，以及什么场景值得用、什么场景不必用。"
---

> 多个编码 agent 同时干活，难点不是模型，而是隔离：代码、终端、浏览器、端口、审阅，每一样都要分得开、收得回。Orca 就是专门干这件事的工作台。

---

## 先说结论

1. **一句话定义**：Orca 是 Stably AI 开源（MIT）的桌面 agent IDE，让 Claude Code、Codex、Gemini CLI 等几十种 CLI agent 各自在独立的 git worktree 里并行工作，再在同一个界面里审 diff、提交、开 PR。
2. **它的价值在“收口”而不在“并行”**：开几个终端跑几个 agent 谁都会，Orca 真正省事的是状态看板、批量批注发回 agent、一键清理 worktree 这一整套闭环。
3. **适用边界很清楚**：你经常同时跑 2 个以上 agent，或者想让不同 agent 做同一题再挑最好的，就值得用；一天只跑一个 agent，tmux 加手动 `git worktree` 已经够了。

> 本文基于本机 Orca **v1.4.301**（2026-12-09 发布）和官方文档 orca.dev/docs 写成。这个项目几乎每天发版，界面和命令细节以你手上的版本为准。

---

## 背景：并行跑 agent，到底卡在哪

在 [Claude Code + Codex 协作开发心得](/posts/claude-code-codex-workflow/) 里我写过“Opus 设计、Codex 执行、Claude Code 验收”的分工。分工一旦超过两个人（两个 agent），麻烦马上出现：

| 问题 | 不隔离时的后果 |
|------|---------------|
| 代码冲突 | 两个 agent 改同一个工作目录，互相覆盖，谁也说不清哪行是谁写的 |
| 状态不可见 | 五个终端开着，不知道哪个在等你确认、哪个早就跑完了 |
| 审阅成本 | 每个 agent 的改动都要切分支、看 diff、写反馈，人成了瓶颈 |
| 环境缺失 | 新开的 worktree 里没有 `.env`、没有 `node_modules`，agent 一启动就报错 |
| 收尾混乱 | 试验性分支越积越多，删的时候怕误删没合并的成果 |

`git worktree` 解决了第一条，剩下四条才是日常真正耗时间的地方。Orca 的设计就是围绕这五条展开的。

用 [Agent 与 Harness](/posts/agent-harness-guide/) 里的说法：模型是发动机，Harness 是整台车。Claude Code、Codex 本身已经是一层 Harness，**Orca 是再往外一层——管理多台车的调度场**。

![并行智能体的调度场](imgs/01.jpg)

---

## 什么是 Orca：五个概念讲清楚

### 一句话定义

官方原话：一个“open-source desktop IDE for running Claude Code, Codex, Gemini CLI, and other coding agents side by side in isolated git worktrees”。

### 人话解释

它不做模型，也不替代 git。你用自己的 Claude、Codex 订阅；它帮你把“一个任务”打包成一个隔离的小工位，工位里有独立的代码、终端、浏览器，做完一键收工。

### 概念对照

| 概念 | 是什么 | 类比 |
|------|--------|------|
| **Repo / Project** | 一个仓库，带一个 base ref（通常是 `origin/main`） | 工厂 |
| **Worktree（Workspace）** | 一个任务 = 一个真实的 git worktree + 自己的分支 | 一个工位 |
| **Agent session** | 某个 worktree 里运行的一个 CLI agent | 工位上的工人 |
| **Tab / Pane** | 终端、编辑器、浏览器、diff、PR 都是 tab，可拖拽分屏，布局按 worktree 保存 | 工位上的屏幕 |
| **内置浏览器** | 每个 worktree 自带 Chromium tab，agent 可以通过 CLI 操作它 | 工位上的测试台 |

还有两个进阶概念：**Run / Task / Worker**（编排层，让一个 agent 指挥其他 agent），和 **Bot**（挂在 Slack、Linear、GitHub 上的长期 agent，用 `SOUL.md`、`MEMORY.md` 描述）。后者是 2026 年 11 月 v1.4.266 才成为一等公民的新方向，README 的标题也随之改成了“Bots inside your agent IDE”。

### 每个 agent 两种界面

同一个 agent 既可以开成原始 CLI 终端，也可以开成 Chat UI，两者切换不丢上下文。默认是终端，在 Settings → Agents → Open agents as 里改。我的建议是保留终端：CLI 原生的斜杠命令、hooks、skills 都在终端里最完整。

---

## 上手：从安装到第一次三 agent 并行

### 1. 安装

| 平台 | 方式 | 注意 |
|------|------|------|
| macOS 13.4+ | 官网 dmg（Apple Silicon / Intel），或 Homebrew | 已签名公证 |
| Windows | x64 / ARM64 安装包 | 签名来自 SignPath |
| Linux | AppImage / .deb / .rpm，Arch 用 AUR `stably-orca-bin` | 只有 AppImage 能自更新 |

```bash
# macOS：必须写全名！只写 orca 会装到 Plotly 的同名 cask
brew install --cask stablyai/orca/orca

# Arch Linux
yay -S stably-orca-bin
```

> **两个真会踩的坑**：Homebrew 要写 `stablyai/orca/orca`；Linux 上命令行叫 `orca-ide`，因为 GNOME 的屏幕阅读器 Orca 已经占了 `/usr/bin/orca`。

首次启动会请求访问 home 目录，并提议导入 `~/.claude`、`~/.codex` 和 Ghostty 的设置。CLI 在 Settings → General → Orca CLI 里注册，macOS 上会往 `~/.local/bin` 放一个 shim。

### 2. 官方“三 agent 首次会话”

官方把整个产品概括成一句话：**add → worktree → agent → watch → diff → ship**。展开成步骤：

1. 侧栏 **Add Repo**，选一个本地仓库，默认分支自动成为 base ref。
2. 点仓库名旁的 **+** 建 worktree：填任务名（不填会随机用海洋生物命名），选起点 ref，可关联 issue 或 PR。
3. 在 agent 下拉框里选 agent（Claude Code、Codex、Cursor CLI……）。
4. 重复 2、3 步建三个 worktree，各配一个**不同**的 agent，贴**同一条** prompt。
5. 看侧栏状态图标，`Cmd-J`（Windows/Linux 为 `Ctrl-Shift-J`）在 worktree 之间跳，把 tab 拖到边缘分屏观察。
6. 分别打开 diff，批注后 **Send to agent**，循环到满意。
7. 在 Source Control 面板 Stage → Commit → Push → Create PR。
8. 删除落选的 worktree（`Cmd-Shift-Backspace`），分支一并删除；没合并的分支会弹出 “Review N Branches” 让你确认。

侧栏状态图标的含义值得记住：转圈 = 工作中，**琥珀色问号 = 在等你**，绿色 = 完成，红色 = 出错，灰色 = 空闲。状态来自终端的 OSC 标题序列和 agent hooks，所以 **agent 要从下拉框启动，不要自己在终端里手敲 `claude`**，否则 Orca 识别不到状态。

![从添加仓库到合并上线](imgs/02.jpg)

### 3. 让新 worktree 一开就能跑

新 worktree 只有被 git 跟踪的文件，`.env`、`node_modules` 这类被 gitignore 的东西都没有。Orca 给了三种补法：

```yaml
# 仓库根目录的 orca.yaml —— 提交进仓库，团队共享（示意，完整字段见官方 orca.yaml 文档）
scripts:
  setup: |            # 每个新 worktree 创建后执行
    pnpm install --frozen-lockfile
  archive: |          # worktree 删除前执行，适合清理容器、临时数据库
    docker compose down
worktree:
  sharedDirectories:  # 以链接方式共享，不必每个 worktree 重装一遍
    - node_modules
```

```text
# 仓库根目录的 .worktreeinclude —— 列出要“复制”进新 worktree 的被忽略文件
# 只支持写死的路径，不支持通配符
.env
.env.local
```

第三种是 Settings 里的 **Worktree Shared Paths**，macOS 上用 APFS 克隆复制（几乎不占额外空间），其他系统用软链接。

> **原则**：`orca.yaml` 和 `.worktreeinclude` 提交进仓库，密钥本身留在被 gitignore 的文件里。这样新同事、新 agent 拿到的都是同一套启动方式，又不会把密钥带进 git。

---

## 审阅与合并：Orca 最值钱的部分

并行最大的反作用是：**agent 产出变快了，人审阅的速度没变**。Orca 在审阅这一环下的功夫最多。

### Annotate AI Diff：批量批注，一次发回

合并 diff 把已暂存、未暂存、未跟踪的文件放在一起看，`F7` / `Shift+F7` 跳到下一处 / 上一处改动。在任意行上写批注，最后点 **Send to agent**，所有批注合成一条 prompt 发给 agent。

官方给的理由很实在：**一条一条发，agent 会来回摇摆；一次发完，它才能整体权衡**。官方推荐的审阅循环是：

1. 逐个 hunk 问三件事：这个改动有必要吗？够小吗？和文件其余部分一致吗？
2. 批注写完整句子，不写“这里不对”这种半句话。
3. 一次性发送。
4. agent 空闲后重开 diff，修好的标 Resolve，没修好的留到下一轮。

### 提交、推送、PR

- `Cmd/Ctrl-Enter` 提交，“Generate with AI” 生成 commit message。
- **不会静默 force push**。只有一个单独的 “Force push with lease” 操作，底层是 `--force-with-lease`。
- 可以直接开 PR/MR，AI 生成标题和描述，支持 stacked PR。
- pre-commit hook 失败有 **Fix with AI**，合并冲突有 **Resolve with AI** 和三方合并界面。
- 任务来源可以直接是 GitHub、GitLab、Linear、Jira、Bitbucket 的 issue 或 PR，一键生成对应 worktree。

### 内置浏览器：让 agent 自己验证页面

每个 worktree 有自己的 Chromium tab，带 devtools。两个用法：

- **Design Mode**：你在页面上点选一个元素，它的 HTML、样式和选择器会被发给 agent。说“把这个按钮改圆一点”时，agent 不用猜你说的是哪个按钮。
- **agent 通过 CLI 驱动浏览器**：`orca snapshot` 返回带 `@e1` 这类引用的页面结构，再用 `orca click`、`orca fill`、`orca screenshot` 操作。前端改完，agent 可以自己打开页面截图自查。

![审阅闭环是最值钱的部分](imgs/03.jpg)

---

## 进阶：CLI、编排与远程运行

### 用 CLI 把任务交给另一个 agent

Orca 自带一个功能很全的 `orca` 命令（`orca --help` 能列出上百个子命令）。对 agent 最有用的是这几条：

```bash
# 查看本机装了哪些 agent CLI，以及 --agent 可用的 id
orca agent installed --json

# 新建一个独立 worktree，并把任务直接交给 Codex
orca worktree create --name fix-login --no-parent \
  --agent codex --prompt "修复登录页在 Safari 下的样式错位，改完截图自查" --json

# 跨所有 worktree 看一眼进度
orca worktree ps

# 读某个 agent 说了什么（读对话记录，不是读屏幕）
orca agent read <orca_session_id> --json
```

更方便的是给 agent 装上 Orca 的 skill，让 Claude Code 自己会用这些命令：

```bash
npx skills add https://github.com/stablyai/orca --skill orca-cli
```

装好后，你在 Claude Code 里说一句“把这个 bug 交给 Codex 在新 worktree 里修”，它就会自己调用 `orca worktree create`。`orca skills list` 还能看到随版本打包的其他 skill：编排、Linear / Jira、iOS / Android 模拟器、Computer Use 等。

### 编排（实验功能）

在 Settings → Experimental 打开后，一个 agent 可以当“协调者”，把任务拆给多个 worker：

```bash
orca orchestration run-create ...        # 建一个 Run
orca orchestration task-create ...       # 建任务
orca orchestration worker-start --environment local \
  --agent codex --worktree new-child --spec "<任务说明>"
```

worker 之间用 Orca 自带的“邮件”通信（`orchestration send / ask / reply`），还能设**决策门**（`gate-create`）让人在关键节点拍板。官方 skill 建议同时启动的 worker 控制在 4 个左右。

> 编排还在实验阶段，旧命令已经废弃过一轮。生产流程里我更推荐“人 + 多个独立 worktree”，编排只用于你确实需要 agent 回传结果的场景。

### 四种运行位置

| 方式 | 怎么用 | 适合 |
|------|--------|------|
| 本地 | 默认 | 日常开发 |
| SSH 主机 | 首次连接时在主机上装一个托管 server 和 Node | 代码和算力在服务器上 |
| Remote Orca Server | 用 `orca serve` 起服务，官方推荐配合 Tailscale | **笔记本合盖后 agent 继续跑** |
| 每 workspace 一台云 VM | 自带 Fly、Modal、Vercel Sandbox 等账号，在 `orca.yaml` 里写 recipe | 需要强隔离或干净环境 |

第三种和我在 [从一台到一群](/posts/ai-agent-machine-fleet/) 里写的思路一致：把常开的机器当 agent 的家，笔记本和手机只是遥控器。Orca 还有 iOS / Android App，出门在外也能看状态、回复等你确认的 agent。

![智能体可以在哪里运行](imgs/04.jpg)

---

## 使用场景：什么时候值得开 Orca

### 场景一：同题赛马

同一条 prompt 交给 Claude Code、Codex、Gemini 三个 agent，各在自己的 worktree 里做，最后挑最好的合并。官方的理由一句话：“Different agents make different mistakes… Where three agents agree, the answer is probably right.”

适合：方案不确定的重构、难定位的 bug、需要比较几种 UI 写法。

### 场景二：独立任务并行

一个 worktree 修 bug，一个写新功能，一个补测试，互不干扰。你像组长一样在侧栏看谁亮了琥珀色问号就去回答谁。

适合：手上积压了一串小 issue，彼此不改同一批文件。

### 场景三：异构分工

一个 agent 写，另一个 agent 审。比如 Codex 实现完，在 Claude Code 里说“让 Codex 的改动交给另一个 agent 审一遍并回报”，Orca 的编排 skill 会起一个 worker 去做。这正是我在 [Codex + Claude Code + GitHub 分阶段验收框架](/posts/codex-claude-github-collaboration-framework/) 里手工做的事，Orca 把它变成了几条命令。

### 场景四：长任务托管

大型迁移、批量改造这种要跑几个小时的活，放到 Remote Orca Server 或 SSH 主机上，合盖下班，第二天看结果。

### 场景五：前端快速迭代

内置浏览器 + Design Mode：agent 改完自己打开页面截图，你点选元素直接指出问题，比口头描述“左边那个按钮”准确得多。

![什么时候值得开启](imgs/05.jpg)

---

## 风险、边界与同类对比

### 五个需要警惕的地方

1. **权限默认档要自己确认**。官方 agents-sessions 文档写的是所有 agent 默认带“完全自主”参数启动（Claude 带 `--dangerously-skip-permissions`，Codex 带 `--dangerously-bypass-approvals-and-sandbox`），理由是“worktree 本身就是沙箱”；但 settings 文档又列出了 Manual / Auto / Yolo 三档。两处说法不一致，**装完先到 Settings → Agents 看一眼当前是哪一档再开工**。worktree 只隔离代码，不隔离你的 home 目录、SSH key 和网络。
2. **额度按 N 倍消耗**。Orca 免费，但 agent 用的是你自己的订阅。三个 agent 并行，额度就按三倍消耗。
3. **端口不自动分配**。Orca 不会给每个 worktree 分配不同端口，两个 worktree 同时 `pnpm dev` 会抢同一个端口，需要自己在 `setup` 脚本里处理。
4. **资源占用**。每个 worktree 都有文件监听，开很多浏览器 tab 的分屏布局最占内存。不用的 worktree 及时关掉或删掉。
5. **迭代太快**。4~7 月每月发 200 个左右版本（含 RC），之后放缓到每月几十个。好处是 bug 修得快，坏处是文档、命令、默认值随时会变；HN 上也有用户反馈远程模式偶尔界面卡住。

### 同类工具怎么选

| 工具 | 形态 | 协议 / 价格 | 一句话评价 |
|------|------|------------|-----------|
| **Orca** | 桌面 IDE + CLI + 移动端 | MIT，免费 | 功能最全，三平台，审阅闭环做得好 |
| **Conductor** | macOS 桌面应用 | 商业产品 | 模型和 Orca 一致，Orca 提供了官方迁移指南 |
| **Claude Squad** | 基于 tmux 的终端 UI | AGPL-3.0 | 轻量，只支持 macOS / Linux |
| **Vibe Kanban** | 看板式任务管理 | 开源，现由社区维护 | 偏任务管理 |
| **Claude Code `--worktree`** | CLI 自带参数 | 随 Claude Code | 只跑 Claude、一两个并行时最省事 |

> Conductor 在 2026 年 11 月被 Meta 收购后，服务计划有过反复，截至写稿时状态仍在变化。从 Conductor 迁移过来的话，Orca 能原地打开它的 worktree，`conductor.json` 对应 `orca.yaml` 的 scripts，`CONDUCTOR_*` 环境变量对应 `ORCA_*`。

**我的选择逻辑**：只用 Claude、偶尔并行 → Claude Code 自带 `--worktree`；纯终端党、只要 tmux 式切换 → Claude Squad；**经常混用多种 agent，或者审阅成了瓶颈 → Orca**。

![风险边界与选型](imgs/06.jpg)

---

## 总结

1. **Orca 的本质是“隔离 + 收口”**：每个任务一个 worktree、一个 agent、一个浏览器；做完在同一个界面里审、改、合、删。
2. **真正提效的是审阅环**：批量批注一次发回、状态图标告诉你谁在等你、删除时保护没合并的分支。并行只是起点。
3. **开工前做三件事**：确认权限档位；写好 `orca.yaml` 和 `.worktreeinclude`；给你的主力 agent 装上 `orca-cli` skill，让它学会把活分出去。

如果你想马上试：装好后挑一个不着急的小需求，开三个 worktree，让三个不同的 agent 同题作答，用 Annotate AI Diff 审一轮。一次下来，你就能判断这套工作方式适不适合自己。

## 参考阅读

- 官方文档：<https://orca.dev/docs>（安装、First session、orca.yaml、Annotate AI Diff、Troubleshooting）
- GitHub 仓库与 Releases：<https://github.com/stablyai/orca>
- Show HN 发布讨论（2026-03）：<https://news.ycombinator.com/item?id=47549197>
- 第三方评测（OpenReplay）：<https://blog.openreplay.com/orca-ai-coding-ide/>
- 并行 agent 工具横评：<https://andrew.ooo/answers/alternatives-to-conductor-parallel-coding-agents-2026/>
- 站内相关：[Claude Code + Codex 协作开发心得](/posts/claude-code-codex-workflow/) · [Agent 与 Harness](/posts/agent-harness-guide/) · [从一台到一群](/posts/ai-agent-machine-fleet/)

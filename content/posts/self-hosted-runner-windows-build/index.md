---
title: "把闲置电脑变成构建机：GitHub Actions 自托管 Windows Runner 实战与七个坑"
date: 2026-12-01T09:01:10+08:00
draft: false
tags: ["GitHub Actions", "工程实践", "自动化", "教程", "Windows"]
categories: ["技术"]
author: "Kevin"
description: "用一台闲置的 Windows 电脑加一台 Mac，给 Tauri 桌面应用搭自托管 CI：怎么装、怎么跑，以及七个真实踩过的坑和对应解法。"
---

> GitHub 托管的 Windows runner 额度用完那天，我把一台闲置的旧电脑变成了构建机。前后踩了七个坑，每个都写在下面。

**先讲结论**

1. **桌面应用的 Windows runner 不要装成服务。** 用“登录时启动”的计划任务，以普通权限跑在一个已登录的桌面会话里，否则桌面冒烟测试打不开窗口。
2. **构建机上原有的工具链要和 CI 的工具链隔离。** 预先放好 `setup-python` 需要的 Python 包，不让它在你的电脑上运行官方安装器。
3. **家用或办公网络的瓶颈往往在上行带宽。** 自托管 runner 不要上传 GitHub 缓存，本机磁盘本身就是缓存。

---

## 一、为什么要自托管

我维护的一个桌面应用技术栈是 **Tauri 2 + Svelte 前端 + Python sidecar 后端**，CI 有两类作业：

| 作业 | 内容 | 托管 runner 耗时 | 特点 |
|------|------|------------------|------|
| 快速检查 | pytest、ruff、前端类型检查、vitest、`cargo fmt` | 几分钟 | 每次推送都跑，要快 |
| Windows 打包 | Rust release 编译、PyInstaller 冻结后端、NSIS 安装包、桌面/安装/升级冒烟 | 30～60 分钟 | 吃 CPU 和内存，按分钟计费最贵 |

私有仓库的 Windows 分钟按 2 倍计费。某天额度用完，Actions 直接拒绝启动作业，报错是 “An Actions budget is preventing further use”。PR 卡住，合并也只能靠本地检查兜底。

手头恰好有两台机器：

- **一台 Mac**：日常开发机，基本一直开着，用来跑快速检查。
- **一台闲置的 Windows 电脑**：双核 i3、8 GB 内存，本来放着吃灰，用来跑 Windows 打包。

最后的分工如下：

```text
push / PR
  ├── 快速检查 ──> Mac 自托管 runner（标签 self-hosted, macOS, ARM64, <check-label>）
  └── Windows 打包（needs: 快速检查）──> Windows 自托管 runner（self-hosted, Windows, X64, <build-label>）
```

关键的设计是：**runner 选择写在仓库变量里，不写死在 workflow 里**。

```yaml
jobs:
  checks:
    # 变量为空时回落到托管 runner，额度恢复后改一个变量就能切回去
    runs-on: ${{ fromJSON(vars.LINUX_RUNNER || '"ubuntu-latest"') }}
  windows:
    needs: checks
    runs-on: ${{ fromJSON(vars.WINDOWS_RUNNER || '"windows-latest"') }}
```

仓库变量设成 `["self-hosted","windows","x64","<build-label>"]` 这样的 JSON 数组即可。换构建机时不改代码，只要新机器带同样的标签。

![两台闲置电脑撑起持续集成](imgs/01.webp)

---

## 二、安装 Runner：步骤本身很简单

我是从 Mac 上通过 SSH 远程操作这台 Windows 电脑的，做法见 [不用公网 IP 从 Mac SSH 到 Windows](/posts/uu-remote-ssh-mac-to-windows/)。步骤如下：

```powershell
# 1. 下载 runner，并核对官方 release 页给出的 SHA-256
mkdir C:\actions-runner; cd C:\actions-runner
Invoke-WebRequest -Uri <runner-zip-url> -OutFile runner.zip
(Get-FileHash runner.zip -Algorithm SHA256).Hash   # 与 release 页对照
Expand-Archive runner.zip -DestinationPath .

# 2. 注册。token 现取现用，一小时过期，不要写进任何文件
.\config.cmd --url https://github.com/<owner>/<repo> `
  --token <registration-token> `
  --name <runner-name> --labels <build-label> --unattended
```

注册 token 可以在 Mac 上用 `gh` 现取，比去网页上复制方便：

```bash
gh api -X POST repos/<owner>/<repo>/actions/runners/registration-token --jq .token
```

构建机上还要准备好 workflow 里用到、又不会自动下载的工具：

| 工具 | 说明 |
|------|------|
| VS 2022 Build Tools（C++ 工作负载 + Windows SDK） | Rust MSVC 目标必需，要管理员权限，需要用户在 UAC 里点确认 |
| Git for Windows | 同时提供 `bash`（`shell: bash` 的步骤要用） |
| WebView2 Runtime | Tauri 运行时，Win11 自带 |
| rustup | `dtolnay/rust-toolchain` 会自己更新 stable |
| Python / Node | 交给 `setup-python`、`setup-node`，但见第四节的坑 |

装完用 `vswhere` 确认 MSVC 和 SDK 都在，再去跑作业，免得编译到一半才报错。

到这里 runner 已经能在 GitHub 上显示 Idle 了。真正的问题从下一步开始。

![安装构建机四步](imgs/02.webp)

---

## 三、坑 1：不要装成 Windows 服务

`config.cmd` 会问你要不要装成服务。直觉上服务最稳：开机自启，没人登录也能跑。

**但服务运行在 session 0**，没有交互桌面。我的 CI 里有一步“桌面冒烟测试”，要真正启动应用、等窗口出来、等后端写出日志。在 session 0 里窗口永远起不来，作业只能超时失败。

解决办法是**用计划任务，在用户登录时启动 `run.cmd`**：

```powershell
$action  = New-ScheduledTaskAction -Execute "C:\actions-runner\run.cmd" -WorkingDirectory "C:\actions-runner"
$trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$set     = New-ScheduledTaskSettingsSet -ExecutionTimeLimit 0 `
             -RestartCount 999 -RestartInterval (New-TimeSpan -Minutes 1)
# 注意：RunLevel 用 Limited（普通权限），原因见坑 2
Register-ScheduledTask -TaskName "CI runner" -Action $action -Trigger $trigger `
  -Settings $set -RunLevel Limited
```

代价是**必须有人登录这台电脑**。重启后要有人登录，或者由机主自己决定开不开自动登录。不待机设置同理。这些属于机主的电脑设置，我的原则是只给命令，不替人改：

```powershell
powercfg /change standby-timeout-ac 0     # 插电不睡眠
powercfg /change hibernate-timeout-ac 0   # 插电不休眠
```

---

## 四、坑 2：`setup-python` 把机器上原有的 Python 弄坏了

这是代价最大的一个坑。

第一版计划任务我用了“最高权限”，想着装东西方便。结果第一次作业跑 `actions/setup-python` 时：

1. 工具缓存里没有 3.12，它去下载 python.org 的**官方安装器**；
2. 因为进程有管理员权限，安装器按“为所有用户安装”运行；
3. 安装器发现本机已有一个按用户安装的 3.12.6，判定为“旧版本需要升级”：删掉了它的卸载项，又把 3.12.10 的标准库和 `DLLs` 写进了旧目录；
4. 旧目录里的 `python.exe` 和 `python3xx.dll` 还是 3.12.6，两边版本不一致，从此 `import ctypes` 直接失败；
5. 工具缓存里只留下一个不完整的 Python，作业在 `pip cache dir` 这一步失败。

**一句话总结：CI 在机主的电脑上动了机主的东西。**

修复思路是让 `setup-python` 根本没有机会运行安装器：

| 措施 | 做法 |
|------|------|
| 预置工具缓存 | 下载 python.org 发布在 NuGet 上的 `python` 包（免安装的完整发行版），核对 SHA-512 和签名，解压到 `<toolcache>\Python\3.12.x\x64\`，旁边放一个 `x64.complete` 空文件。`setup-python` 看到缓存命中就直接用 |
| 工具缓存移出 `_work` | 在 runner 的 `.env` 里设 `RUNNER_TOOL_CACHE=C:\actions-runner-toolcache`，清理 `_work` 时不会顺手清掉缓存，也就不会再触发安装 |
| 降权 | 计划任务改为 `RunLevel Limited`。普通权限下即使误触发安装，也装不到全局 |

出事之前我先备份了受影响的目录、注册表导出和安装日志，事后才能说清楚发生了什么。**任何会在别人机器上写文件的自动化，都先备份再动手。**

![别让流水线动机主的环境](imgs/03.webp)

---

## 五、坑 3：Windows runner 不读 `.path`，`bash` 找不到

修好 Python 之后，下一步报 `bash: command not found`。

Git for Windows 明明装了，只是它的 `bin` 目录不在系统 PATH 里。我照 Linux runner 的习惯把路径写进了 runner 目录下的 `.path` 文件，结果没有任何效果。查了 runner 源码和日志才确认：**Windows 上的 runner 不读 `.path`**，只认启动时继承的环境，以及 `.env` 文件。

正确做法是把完整的 PATH 写进 `.env`，然后**重启 listener**，因为 `.env` 只在启动时读一次：

```ini
# C:\actions-runner\.env
PATH=C:\Program Files\Git\bin;C:\Program Files\Git\usr\bin;C:\Windows\system32;...
RUNNER_TOOL_CACHE=C:\actions-runner-toolcache
HTTPS_PROXY=http://127.0.0.1:<proxy-port>
HTTP_PROXY=http://127.0.0.1:<proxy-port>
```

> 改完 `.env` 记得重启计划任务。否则你会对着“明明改了”的配置排查半天。

---

## 六、坑 4：代理是硬依赖

在国内网络下，GitHub release 资产的下载（runner 自更新、`setup-python` 的 manifest、升级冒烟用的旧版安装包）经常超时。所以 `.env` 里配了本机代理。

这样代理就成了构建机的**硬依赖**：代理客户端没开，作业必然失败。上线前要确认三件事：

- 代理客户端开机自启（同样属于机主的设置，提醒对方，不替人改）；
- 直连和走代理都能访问 `api.github.com`，出问题时能分清是网络还是代理；
- 本机内网服务和 `localhost` 加进 `NO_PROXY`，避免冒烟测试访问本地后端时也被转发到代理。

---

## 七、坑 5：上行带宽被缓存上传占满，runner 掉线

新构建机跑了两次之后，出现一个奇怪的失败：**构建、打包、上传产物全部成功，作业却被标成 Abandoned**，注释是：

```text
The self-hosted runner lost communication with the server.
```

排查时间线是这样的：

1. 作业进入 post 步骤，`Swatinem/rust-cache` 和 `setup-node` 开始往 GitHub 上传缓存（Rust 的 `target` 目录动辄上 GB）；
2. 这台电脑所在网络的**上行只有约 0.4 MB/s**，缓存上传把上行跑满；
3. runner 定期发给 GitHub 的续租请求（renew job）超时，服务端认为 runner 失联，放弃了这个作业；
4. listener 随后卡住，不会自己重连，只有重启计划任务才能恢复。

修法很直接：**自托管 runner 不用 GitHub 缓存**。本机磁盘就是缓存，`target` 目录和 npm 缓存留在 `_work` 里，下次作业天然命中，比上传再下载快得多。

```yaml
- uses: Swatinem/rust-cache@<sha>
  if: ${{ !contains(runner.labels, 'self-hosted') }}   # 只在托管 runner 上用 GitHub 缓存
- uses: actions/setup-node@<sha>
  with:
    node-version-file: .nvmrc
    cache: ${{ contains(runner.labels, 'self-hosted') && '' || 'npm' }}
```

改完之后，完整的 Windows 作业（编译、打包、三种冒烟）在这台双核机器上跑了 **26.5 分钟**，一次通过。

![作业全成功却被判掉线](imgs/04.webp)

---

## 八、坑 6：内存够，但提交上限不够

更早那台构建机第一次跑 release 编译时，报的是内存不足，但任务管理器里明明还有 9 GB 空闲。

原因是 Windows 的 **commit limit（提交上限）**：物理内存加页面文件，决定能“承诺”出去多少虚拟内存。rustc 并行编译时每个进程先申请一大块地址空间，即使没真正用上，也要占提交额度。那台机器的提交额度只剩不到 3 GB。

我没有去改机主的页面文件设置，而是在 workflow 里按两者中较小的那个来算并行度：

```powershell
$os = Get-CimInstance Win32_OperatingSystem
$freeRam    = $os.FreePhysicalMemory / 1MB          # GB
$freeCommit = $os.FreeVirtualMemory / 1MB           # GB，可用提交额度
$jobs = [math]::Max(1, [math]::Min(4, [math]::Floor([math]::Min($freeRam, $freeCommit) / 2)))
"CARGO_BUILD_JOBS=$jobs" >> $env:GITHUB_ENV          # 仓库 .env 里显式设置时优先
```

每个编译作业预留 2 GB，至少 1 个、至多 4 个。单线程编译慢一些（release 约 20 分钟），但不会再出现莫名其妙的 OOM。

---

## 九、坑 7：新旧两台 runner 同时在线会抢作业

迁移期间新旧两台 Windows runner 带着同样的标签同时在线。GitHub 会把作业派给**先来认领的那台**，结果我想在新机器上验证的那次运行，被不常在线的旧机器抢走，跑到一半又因为旧机器掉线而失败。

验证新 runner 时有两个办法：

| 办法 | 做法 | 影响 |
|------|------|------|
| 停掉旧 runner | 在旧机器上 `Stop-ScheduledTask` 并结束 `Runner.Listener` | 不改仓库设置，推荐 |
| 临时摘标签 | 从旧 runner 上移除构建标签，验证完再加回 | 要改仓库的 runner 配置，记得恢复 |

验证通过后，再决定旧 runner 是注销还是留作备用。

![自托管构建机避坑清单](imgs/05.webp)

---

## 十、初始化脚本下载

我把前面几节的做法整理成了一个通用脚本：**[init-windows-runner.ps1](init-windows-runner.ps1)**（PowerShell 5.1 及以上，纯 ASCII）。它按顺序做六件事：

1. 检查前置工具。缺 Git/bash、缺 MSVC 都会提示，但不会替你安装。
2. 下载 runner，SHA-256 对不上就中止。
3. 注册 runner。令牌在提示框里输入，不写入任何文件。
4. 写 `.env`：PATH、工具缓存目录，代理可选。
5. 可选：从 NuGet 预置 Python，SHA-512 对不上就中止。
6. 注册“登录时启动、普通权限”的计划任务。

> ⚠️ **运行前请务必读完下面的安全提醒**
>
> - **先读脚本，再运行。** 来自网上的脚本都应先通读一遍，这个也不例外。
> - **校验文件完整性。** 下载后在 PowerShell 里运行 `Get-FileHash .\init-windows-runner.ps1`，结果应为：
>   `B2E4821895B2E55D5B45EE48B0D9E3FDC31A7AF94E7BFF828D5920B6A8BFBC2C`。对不上就不要运行。
> - **不要用管理员身份运行。** 脚本检测到管理员权限会直接退出，以免 `setup-python` 覆盖本机已有的 Python（见坑 2）。VS Build Tools 请你自己以管理员身份单独安装。
> - **哈希值要从官方页面复制。** runner 的 SHA-256 来自 GitHub `actions/runner` 的 release 页，Python 包的 SHA-512 来自 nuget.org，不要用别人转发的值。
> - **注册令牌当密码对待。** 它约一小时后过期，不要贴进聊天记录、截图或脚本文件。
> - **只给私有仓库用。** 公开仓库的 fork PR 可以在你的电脑上执行任意代码。
> - **用一台专用或闲置的电脑。** 构建作业会占满 CPU，测试还会安装、卸载软件，不要放在跑生产业务或存放敏感数据的机器上。
> - **系统设置脚本不改。** 电源、睡眠、自动登录、页面文件、防火墙都不碰，只在最后打印建议，由你自己决定。

用法示例：

```powershell
powershell -ExecutionPolicy Bypass -File .\init-windows-runner.ps1 `
  -RepoUrl https://github.com/<owner>/<repo> -RunnerName build-01 -Labels build `
  -RunnerVersion <版本号> -RunnerSha256 <release 页上的 SHA-256> `
  -Proxy http://127.0.0.1:<端口> `
  -PythonVersion <3.12.x> -PythonNupkgSha512 <nuget.org 上的 SHA-512>
```

最后两行参数（代理、预置 Python）可以不加。

> 这个脚本是把文中的手工步骤整理成的通用版本，**整份脚本还没有在真实机器上完整跑过**。第一次请在不重要的电脑上运行，出问题先看输出和 `_diag` 目录下的日志。

---

## 十一、上线检查清单

| 项目 | 检查方法 |
|------|----------|
| runner 在线、标签正确 | `gh api repos/<owner>/<repo>/actions/runners` |
| 运行方式 | 计划任务、登录时启动、普通权限、无时限、失败后每分钟重启 |
| 工具链 | `vswhere` 查 MSVC 与 SDK；`git`、`bash` 在 `.env` 的 PATH 里 |
| Python | 工具缓存已预置并带 `x64.complete`；`RUNNER_TOOL_CACHE` 在 `_work` 之外 |
| 网络 | 代理开机自启；直连和代理都能访问 GitHub；`NO_PROXY` 包含本地地址 |
| 缓存 | 自托管 runner 不上传 GitHub 缓存 |
| 资源 | 并行度按 min(空闲内存, 空闲提交)/2 GB 计算 |
| 机主设置 | 睡眠、自动登录、页面文件只提醒，不替人改 |
| 掉线恢复 | 重启计划任务；排查看 `_diag/Runner_*.log` 和 `Worker_*.log` |

还有一条安全提醒：**自托管 runner 只用于私有仓库**。公开仓库里任何人都能提 PR，fork 的代码会在你的电脑上执行。如果构建时还要读别的私有仓库，令牌的权限范围见 [CI 怎么安全地读另一个私有仓库](/posts/github-token-private-dependency-ci/)。

---

## 总结

自托管 runner 的安装本身只要十分钟，难的是**让 CI 和机主在同一台电脑上和平共处**：

- 运行方式上，选桌面会话里的计划任务，不选服务；
- 权限上，用普通权限，工具链预置在缓存里，不碰机器上原有的安装；
- 网络上，代理是硬依赖，上行带宽是隐形瓶颈，所以自托管 runner 不用 GitHub 缓存；
- 资源上，按提交上限而不是空闲内存来决定并行度；
- 机主的电源、登录和页面文件设置，只给命令，不替人改。

做完这些，一台闲置的双核旧电脑就能稳定地在半小时内出一个经过冒烟测试的 Windows 安装包。如果你还要把安装包发给别人，可以接着看 [源码私有、安装包公开](/posts/private-source-public-releases/)。

**参考阅读**

- GitHub Docs：About self-hosted runners / Adding self-hosted runners
- GitHub Docs：Using a proxy server with self-hosted runners（`.env` 配置）
- actions/setup-python：Using setup-python with a self-hosted runner（工具缓存目录结构）
- Microsoft Learn：Memory limits / commit charge

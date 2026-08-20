<p align="center">
  <img src="apps/desktop/assets/brand-icon.png" width="112" height="112" alt="Red Harness 图标">
</p>

<h1 align="center">Red Harness</h1>

[English](README.md) | 中文

<p align="center"><strong>为 DeepSeek Harness 打造的利物浦主题桌面客户端与插件套件。</strong></p>

<p align="center">把 DeepSeek Harness 的插件运行时装进一个专注的原生客户端，整体采用利物浦红的视觉语言，可视化管理服务商与多模态模型，并让桌面扩展继续保持为普通 Harness 插件。</p>

<p align="center">
  <a href="#快速开始">快速开始</a> ·
  <a href="#单独使用插件">插件</a> ·
  <a href="apps/desktop/README.md">架构</a> ·
  <a href="LICENSE">MIT 许可证</a>
</p>

<p align="center">
  <img alt="许可证：MIT" src="https://img.shields.io/badge/license-MIT-171717">
  <img alt="平台：macOS、Windows、Linux" src="https://img.shields.io/badge/platform-macOS%20%7C%20Windows%20%7C%20Linux-171717">
  <img alt="利物浦红" src="https://img.shields.io/badge/colour-Liverpool%20Red-C8102E">
</p>

## 为什么选择 Red Harness

DeepSeek Harness 的“一切皆插件”架构很强大，但默认体验围绕通过 CLI 启动的 Web UI 设计。Red Harness 保留这套运行时模型，采用 Pilot Harness 的桌面外壳，并把整个产品换上利物浦队的身份：

- **真正的桌面客户端**——Electron 将本地 Harness 运行时打包到 macOS、Windows 与 Linux，负责原生窗口行为，并在启动异常时提供恢复页面。
- **利物浦主题界面**——官方红 `#C8102E` 作为主色与聚焦色，带红调的暖白与「安菲尔德之夜」深色，贯穿 Token、菜单、Hover、设置卡片、Markdown、对话/轨迹切换与平台化标题栏。
- **利物鸟产品标识**——原创简化剪影，出现在空会话、侧边栏、「关于」页、恢复页与启动器图标上。
- **服务商与模型管理**——连接受支持的服务商，声明 OpenAI 兼容接口，将凭证和普通设置分开管理，浏览实时模型目录，并识别支持图片输入的模型。
- **不杂乱的工作区上下文**——对话列表可展示分支、状态、提醒摘要、模式与模型，Files 则作为真正的右侧栏打开。
- **插件优先的扩展方式**——主题、Worktree 侧栏、Schedule 摘要与 Session 日志导出仍是 Cordis/DeepSeek Harness 配置行，而不是写死在桌面端的业务逻辑。
- **可逆的定制**——停用利物浦主题行后，产品图标与视觉覆盖会一起移除，原始 Harness 样式可以重新接管界面。

Red Harness 不替换 DeepSeek Harness 的 agent loop、Session 日志、工具链、服务商契约或 RPC 实现。Electron 负责打包与原生集成，组合后的 Harness 插件树仍然是应用运行时。

## 快速开始

<p align="center"><a href="https://github.com/liverpool-harness/red-harness/releases/latest"><strong>下载 Red Harness</strong></a></p>

请从 [GitHub Releases](https://github.com/liverpool-harness/red-harness/releases/latest) 下载适合你系统的安装包：

| 平台 | 直接下载 | 安装方法与首次启动安全提示 |
|---|---|---|
| **macOS（Apple Silicon）** | [DMG 安装包](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-macOS-arm64.dmg)<br>[ZIP 应用](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-macOS-arm64.zip) | 打开 DMG，将 `red-harness.app` 拖入**应用程序**，然后正常启动。正式 Release 只有在 Developer ID 签名校验通过后才会发布。由于目前尚未启用 Apple 公证，Gatekeeper 首次仍可能阻止启动；此时进入**系统设置 → 隐私与安全性**，点击**仍要打开**，再确认**打开**即可。正式 Release 不需要执行 `xattr`，也不要关闭 Gatekeeper。如果 macOS 提示已签名应用已损坏，请删除应用、核对 Release 校验和并重新下载，不要绕过该警告。[Apple 安全说明](https://support.apple.com/102445)。 |
| **Windows（x64）** | [EXE 安装程序](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Windows-x64.exe) | 运行 EXE。如果 Microsoft Defender SmartScreen 显示**Windows 已保护你的电脑**，请先确认文件来自本 Release，再选择**更多信息 → 仍要运行**。不要全局关闭 SmartScreen。受管理的电脑可能不显示该选项，此时请联系管理员。[Microsoft SmartScreen 说明](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation)。 |
| **Linux（x64）** | [AppImage](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Linux-x86_64.AppImage)<br>[DEB](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Linux-amd64.deb)<br>[RPM](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Linux-x86_64.rpm) | DEB：<code>sudo apt install ./Red-Harness-Linux-amd64.deb</code><br>RPM：<code>sudo dnf install ./Red-Harness-Linux-x86_64.rpm</code><br>AppImage：执行 <code>chmod +x Red-Harness-Linux-x86_64.AppImage</code>，再执行 <code>./Red-Harness-Linux-x86_64.AppImage</code>。如果文件管理器阻止运行，在文件属性中启用**允许作为程序执行**。预览包尚未签名，因此只有确认来自官方 Release 后才应接受包管理器警告。 |

上表指向提供给普通用户的正式 Release，不是仅保留七天的 Actions 预览产物。正式 macOS 文件必须通过 Developer ID 校验才能发布；在尚未公证期间，预期只需在系统设置中点击一次**仍要打开**。Actions 中的 macOS 预览产物仅使用临时签名供 CI 验证，不属于普通安装路径。以后启用 Apple 公证后，正常情况下将不再需要**仍要打开**，届时必须随发布流水线同步更新本指引。Windows 与 Linux 预览安装包仍未签名。只有对从本仓库 [GitHub 官方 Release](https://github.com/liverpool-harness/red-harness/releases/latest)下载的文件才应覆盖操作系统警告；不要全局关闭平台安全功能。

安装后打开 Red Harness，选择工作区，再前往**设置 → 服务商**连接服务商，并选择它提供的模型。桌面客户端无需另外安装 DeepSeek Harness。源码启动和打包说明放在[开发](#development)部分，不再占用普通用户的安装流程。

## 包含哪些内容

| 范围 | Red Harness 增加的能力 | 所属模块 |
|---|---|---|
| 桌面外壳 | 原生窗口、本地运行时生命周期、目录选择、恢复页、安装包与平台图标 | Electron 应用 |
| 视觉系统 | 利物浦风格设计 Token 与组件契约 | <code>@deepseek-ai/dsh-client-ui-liverpool-theme</code> |
| 工作区文件 | 右侧栏、文件数量、分支摘要、条目操作与 <code>@path</code> 插入 | <code>@deepseek-ai/dsh-ui-worktree</code> |
| 提醒摘要 | Session Hover 详情中的生效提醒数量与最近时间 | <code>@deepseek-ai/dsh-ui-schedule-summary</code> |
| Session 导出 | 轨迹工具栏与 <code>/export</code> 提供的单 Session ZIP 导出 | <code>@deepseek-ai/dsh-session-log-export</code> |
| 服务商与模型 | 可配置服务商 Adapter、凭证/设置 UI、实时目录与多模态标记 | 现有 Harness 插件加 Red Harness 桌面 profile |

服务商/模型体验有意采用 **profile 组合**，而不是重新实现一个服务商插件。它挂载现有 Adapter、Settings 与 Credentials 契约，并且只在真实服务商返回可用模型后替换桌面的默认模型占位项。

## 单独使用插件

桌面客户端已经内置下面所有插件。如果你使用本地 DeepSeek Harness Web profile，只需用一条命令安装想要的功能；每个 Release 产物都是预构建的 <code>dsh.bundle</code>，不需要克隆仓库、手写 YAML 或在本地构建。

### 利物浦主题

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-client-ui-liverpool-theme-0.1.0-rc.1.tgz
~~~

应用 Red Harness 视觉系统、利物浦色板与利物鸟产品图标。移除插件后会恢复 Harness 原始界面。详见[主题说明](packages/client/ui-liverpool-theme/README.md)。

### 文件侧栏

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-ui-worktree-0.1.0-rc.5.tgz
~~~

增加限制在工作区内的右侧文件栏、文件数、分支摘要、条目操作与 <code>@路径</code> 插入。详见[文件插件说明](packages/workspace/ui-worktree/README.md)。

### 提醒摘要

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-ui-schedule-summary-0.1.0-rc.5.tgz
~~~

在 Session 悬浮详情中增加活动提醒元数据，上游 Schedule 插件仍然是提醒状态权威。详见[提醒插件说明](packages/schedule/ui-schedule-summary/README.md)。

### Session 日志导出

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-session-log-export-0.1.0-rc.7.tgz
~~~

在**轨迹**工具栏和 <code>/export</code> 命令中增加单 Session ZIP 导出。详见[导出插件说明](packages/session-query/session-log-export/README.md)。

安装后重启 Web profile，并用 <code>dsh --profile web --dump-config</code> 确认新增配置行。文件侧栏和提醒摘要依赖 Red Harness v0.1.0 内置的 UI Slot 契约；较旧的上游 Harness 可以安装这两个 bundle，但无法呈现它们的 UI。

移除插件时使用其详情页显示的同名包，例如：

~~~sh
dsh plugin --profile web remove @deepseek-ai/dsh-ui-worktree
~~~

<a id="development"></a>

## 开发

~~~sh
git clone https://github.com/liverpool-harness/red-harness.git
cd red-harness
pnpm install
pnpm run desktop:dev
~~~

运行桌面检查：

~~~sh
pnpm run desktop:test
pnpm --filter @deepseek-ai/dsh-desktop run typecheck
pnpm --filter @deepseek-ai/dsh-desktop run test:e2e
~~~

正式安装包不会在开发者电脑上构建或上传。每次通过验证并推送到 `main` 的提交，以及未填写 Release Tag 的手动触发，都会在原生 macOS、Windows 与 Linux runner 上生成保留七天的 Actions 预览产物。版本一致的 `v*` Tag 才会进入正式发布路径，校验各平台产物和 macOS Developer ID 签名、生成 `SHA256SUMS.txt`，再发布 GitHub Release。

在 Windows 上，无需任何 Node 依赖即可重新生成利物鸟图标集：

~~~sh
pwsh -File apps/desktop/scripts/generate-liverpool-icons.ps1
~~~

底层系统资料见 [DeepSeek Harness 架构](docs/architecture.md)、[开发指南](docs/development.md)与[桌面架构](apps/desktop/README.md)。

## 相关工作流

Red Harness 沿用的是这些项目确立的 DSH 粉丝主题标准工作流与桌面打包路线：

- [Pilot Harness](https://github.com/op7418/pilot-harness) —— 本项目 fork 并改造的 Electron 桌面壳与插件套件。
- [dsh-endfield-ui](https://github.com/rison114514/dsh-endfield-ui) —— 以标准 `dsh.bundle` 插件 + 可选 Electron 壳发布的工业风粉丝主题；两阶段工作流（先做标准插件、桌面壳再消费 bundle）的范本。
- [Catppuccin-dsh-theme](https://github.com/zhijun-dai/Catppuccin-dsh-theme) —— 纯主题插件，其组件级强调（消息气泡、工具调用行、代码标签、渐变 headline）与零侵入式拆除启发了利物浦强调层。
- [dsh-oh-my-theme](https://github.com/zhxqc/dsh-oh-my-theme) —— 手写、无构建步骤的主题 + 文件工作台插件，支持多皮肤切换。
- [deepseek-harness-desktop](https://github.com/ucas-liumk/deepseek-harness-desktop) —— Tauri + WebView 桌面打包路线，带每次启动生成的 API 凭据与原生发布矩阵。

利物浦色板（官方红 `#C8102E`、白、金、绿与「安菲尔德之夜」深色）在 [docs/liverpool-palette.md](docs/liverpool-palette.md) 中统一记录。

## 上游、署名与商标说明

Red Harness 是一个独立社区项目，派生自 MIT 许可的 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness)，并采用 MIT 许可的 [Pilot Harness](https://github.com/op7418/pilot-harness) 桌面外壳与插件套件，后者本身的视觉语言又参考了 [CodePilot](https://github.com/op7418/CodePilot)。它不是 DeepSeek 官方产品，也不是利物浦足球俱乐部或任何足球组织的官方产品，未获得它们的背书或附属关系。“DeepSeek”“DeepSeek Harness”“CodePilot”“Liverpool”“Liverpool FC”与利物浦队徽归各自权利人所有。应用内利物鸟标识是受利物浦城市公共象征启发的原创简化剪影，并非官方队徽。

## 许可证

Red Harness 使用 [MIT 许可证](LICENSE)开源。第三方软件及许可证见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

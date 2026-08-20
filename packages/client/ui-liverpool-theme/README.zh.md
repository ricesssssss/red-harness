# `@deepseek-ai/dsh-client-ui-liverpool-theme`

[English](README.md) | 中文

这是一个普通的 DeepSeek Harness Client 插件：它应用利物浦足球队 / Red Harness 的视觉语言，但不替换 Harness 的状态与交互逻辑。

样式表和启用标记都由插件自行管理。插件被卸载或停用时，两者会一并清理，界面会重新使用 Harness 原始主题。浅色与深色分支定义完全相同的 Pilot 颜色/平台表面，以及 Harness 语义、组件和阴影 Token 集合，因此加载顺序更靠后的插件样式不会让浅色文字、侧栏材质、Markdown、控件、滚动条或阴影值残留在深色界面中。桌面标题栏适配仍由桌面 preload 标记限定；设计 Token 与组件样式也可以用于浏览器版 Harness。

品牌色板取自利物浦俱乐部身份：官方红 `#C8102E` 作为主色与聚焦色，带一点红的暖白用于浅色表面，深色则使用带红调的「安菲尔德之夜」。几何（圆角层级、侧栏宽度、密度）沿用自 CodePilot 参考样式，因此 Red Harness 的外观保持了与 Pilot Harness 相同的布局纪律，只是把中性的单色色板换成了利物浦红。

在桌面客户端中，插件还会通过可选的 preload 桥接同步所选的 `system`/`light`/`dark` 偏好。Electron 原生材质、非透明窗口背板和 Windows 标题栏按钮会与应用内主题保持一致。主进程只接受 Electron 支持的三种主题来源；普通浏览器不存在该桥接，只应用相同的 CSS 样式，不会与桌面逻辑耦合。

空对话、展开与折叠侧边栏以及「关于」页使用的 Red Harness 利物鸟产品图标也由本插件管理。生成后的 data URL 会随 Client bundle 一起分发，不依赖 Electron 资源路径，并会在插件卸载时随主题一起消失。系统启动器图标会另行加入平台光学校准留白；应用内标识使用铺满画布的派生资源，因此不会因 Dock 的留白规则而在组件中显得过小。侧边栏收起时，品牌按钮与「对话」「添加工作区」和「搜索」共用同一水平中心线和 36px 控件槽位。

## 安装

把预构建 bundle 安装到本地 DeepSeek Harness Web profile：

```sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-client-ui-liverpool-theme-0.1.0-rc.1.tgz
```

重启 Web profile，再用 `dsh --profile web --dump-config` 确认 `liverpool-theme`。执行 `dsh plugin --profile web remove @deepseek-ai/dsh-client-ui-liverpool-theme` 即可移除本包并恢复原始界面。

### 离线构建 bundle

发布流水线用 `pnpm --filter @deepseek-ai/dsh-client-ui-liverpool-theme pack` 打包本包。在无法完整执行 `pnpm install` 的机器上，`scripts/pack-theme-bundle.ps1` 可以直接从 `src/` 生成 `lib/index.js`、`lib/invariant.js` 与兼容 loader 的 `lib/client.js`（除 PowerShell 外无任何构建工具），再执行 `npm pack` 产出同样的 `deepseek-ai-dsh-client-ui-liverpool-theme-<版本>.tgz`。该兜底方案已端到端验证：`dsh plugin --profile web add <tgz>` 后执行 `dsh --profile web --dump-config` 会挂载 `id: liverpool-theme`。

## 模型体验

无。这个浏览器端视觉主题不注册任何面向模型的上下文、工具、事件或请求内容。

#### KV Cache 影响

无；加载或卸载主题只改变客户端呈现。

## 已知限制与待办

- 每当该脚本中的利物鸟绘制发生变更，需要用 `pwsh -File apps/desktop/scripts/generate-liverpool-icons.ps1` 刷新生成的品牌样式表。装有 `pnpm` 的机器上，`pnpm --filter @deepseek-ai/dsh-desktop run icons` 重新生成的是 CodePilot 时代的资源；两条管线的产物需要保持一致。
- 品牌席位使用继承自 Pilot Harness 外壳的显式 `data-pilot-brand-mark` 呈现钩子。新的上游品牌位置需要先补钩子并做视觉审计，主题才能可逆地替换它们。
- 利物鸟标识是原创的简化剪影，并非利物浦足球俱乐部的官方队徽；它刻意避开俱乐部商标，同时保持「枝头利物鸟」的可辨识度。

# Liverpool Palette

Red Harness 的视觉身份来自利物浦足球俱乐部的标准配色。本文件是色板的唯一权威来源：主题插件、桌面壳、图标与文档都从这里取色，不再在代码里散落魔数。

## 官方色板

来源：[Team Color Codes – Liverpool FC](https://teamcolorcodes.com/liverpool-fc-colors/)（球队标准色）与俱乐部公开视觉资产。

| 名称 | HEX | 用途 |
|---|---|---|
| Liverpool Red | `#C8102E` | 主品牌色：主按钮、聚焦环、选中态、图标底 |
| Deep Red | `#A30D26` | 主色 hover/pressed（浅色模式） |
| Bright Red | `#E0405A` | 深色模式主色（在深底上保持对比度） |
| White | `#FFFFFF` | 主色前景、浅色表面 |
| Warm White | `#FDF8F9` / `#FBEaED` 系 | 侧栏、红调浅表面 |
| Gold | `#E8B33D` | 警示/强调（深色模式沿用，呼应队徽金） |
| Green | `#00A85A` 系 | 成功状态（呼应利物鸟绿） |
| Anfield Night | `#161012` | 深色模式背景（带红调的近黑） |

## Token 映射

主题插件 `packages/client/ui-liverpool-theme/src/client/theme.module.css` 把上述色板映射为 `--pilot-*` 设计 Token，再转发到 Harness 的 `--dsw-*` 语义别名：

| 语义 | Light | Dark |
|---|---|---|
| `--pilot-primary` | `#c8102e` | `#e0405a` |
| `--pilot-background` | `#ffffff` | `#161012` |
| `--pilot-card` / `--pilot-popover` | `#ffffff` | `#21181b` |
| `--pilot-sidebar` | `#fdf8f9` | `#1c1416` |
| `--pilot-foreground` | `#261a1e` | `#f6edef` |
| `--pilot-muted` | `#f6ecee` | `#2c1e22` |
| `--pilot-border` | `#eadfe2` | `rgb(255 255 255 / 10%)` |
| `--pilot-ring` | `#c8102e` | `#e0405a` |
| 警示 `--dsw-alias-state-warn-primary` | `#b97d10` | `#e8b33d` |
| 成功 `--dsw-alias-state-success-primary` | `#1d7f4f` | `#3dbf7a` |

## 可访问性约束

- 主色上的文字使用 White（浅色模式）或 `#261a1e`（深色模式），保证 WCAG AA 对比度。
- 深色模式主色使用 `#E0405A` 而非 `#C8102E`：`#C8102E` 在 `#161012` 上的对比度不足 3:1，不适合作为按钮/链接文字色。
- 金色只用于警示与强调，不作为大面积表面。

## 新增取色规则

1. 浅色模式优先使用 `#C8102E` 系；深色模式使用 `#E0405A` 系。
2. 中性色一律带一点红/暖调（`#261a1e` 前景、`#eadfe2` 边框），不要回退到纯灰。
3. 改色先改本文件与 `theme.module.css` 的 Token，再让组件消费 Token，禁止组件内写死颜色。

# 设计系统与 Token 基础

用于 Intake 已确定平台后的 Profile 和 token 决策。具体数值核实于 2026-12-23；采用前重新核对官方版本。

## 1. 唯一数值基准

每个项目 Profile 必须选择：

- `one-official-system`：继承一个官方系统的特定版本、单位和刻度；或
- `project-owned`：明确为项目自有数值，不冒充任何官方标准。

优先级：平台硬性要求与可访问性 → 用户任务 → 现有项目 → Profile → token → 组件示例 → 外部品牌参考。

禁止同时从 Material 拿断点、Carbon 拿间距、Atlassian 拿列数、Ant 拿 gutter，再称为一套“通用规范”。更换基准时整体迁移并更新视觉回归，不逐组件混搭。

## 2. 三层 Token 契约

```text
Primitive：项目拥有的原始色板、刻度、字体、时长等
    ↓ 只在此处记录原始数值
Semantic：surface、text.primary、action.primary、space.layout.section
    ↓ 引用 primitive，支持 theme/density/platform 映射
Component：button.primary.bg.hover、dialog.padding、table.row.height
    ↓ 引用 semantic，组件不得再散落任意值
```

- `space`、`size`、`grid`、`layer`、`motion` 是不同域。
- 所有 token 有单位、平台、版本、来源、模式和适用域；不做 `px ↔ pt ↔ dp` 自动换算。
- token 引用必须可解析、无循环；主题和密度映射完整。
- 光学修正记录原因、范围和截图，不能成为隐式刻度。

## 3. Microsoft Fluent 2

适用：选择 Fluent 的项目；不是所有 Web、Windows 和移动项目的通用默认值。

已核实：

- 常见 12 列便于 halves/thirds/fourths/sixths，不是强制所有页面使用。
- 基础单位 4；iOS、Android、Web React 分别处于 PT、DP、PX 语境。
- Web 间距刻度：`0, 2, 4, 6, 8, 10, 12, 16, 20, 24, 28, 32, 36, 40, 48, 52, 56 px`。
- 宽度范围：small `320–479`、medium `480–639`、large `640–1023`、x-large `1024–1365`、xx-large `1366–1919`、xxx-large `1920+ px`。
- 技术包括 reposition、resize、reflow、show/hide、re-architect。

来源：https://fluent2.microsoft.design/layout

边界：Web React PX 刻度不能未核实就当作 WinUI、iOS 或 Android 的原生数值。

## 4. IBM Carbon

固定间距 token：

```text
01=2, 02=4, 03=8, 04=12, 05=16, 06=24, 07=32,
08=40, 09=48, 10=64, 11=80, 12=96, 13=160 px
```

对应 `$spacing-01` 至 `$spacing-13`，官方同时给出 rem。固定 token 不随屏幕自动变化，响应式是在刻度中换档。

来源：

- https://www.carbondesignsystem.com/building-blocks/foundations/spacing/overview
- https://carbondesignsystem.com/elements/2x-grid/overview/

边界：8px mini unit、固定 sizing scale、fluid column width 和 spacing token 不是同一个概念，不能统称“8px 间距系统”。

## 5. Atlassian

- 基础单位 `space.100 = 8px`。

```text
space.0 / .025 / .050 / .075 / .100 / .150 / .200 /
.250 / .300 / .400 / .500 / .600 / .800 / .1000

0 / 2 / 4 / 6 / 8 / 12 / 16 /
20 / 24 / 32 / 40 / 48 / 64 / 80 px
```

- 小间距用于组件内部，中间档用于组件和卡片，较大档用于主要页面布局。
- 光学调整小且仍使用刻度；负 token 前评估 Bleed。
- Grid 使用 2/6/12 列；断点看完整视口，网格只约束主内容区。

来源：

- https://atlassian.design/foundations/spacing/
- https://atlassian.design/foundations/grid/
- https://atlassian.design/components/primitives/bleed/example

边界：`space.100` 后缀不是 100px；Atlassian 的视口断点不能静默改成容器断点。

## 6. Ant Design Grid

查询时官方页面为 v6.7.4：

- 设计区分为 24 等份，`Col span={8}` 表示三分之一。
- 一行 span 总和超过 24 时整体换行，`span={0}` 对应 `display: none`。
- `xs < 576`、`sm ≥ 576`、`md ≥ 768`、`lg ≥ 992`、`xl ≥ 1200`、`xxl ≥ 1600`、`xxxl ≥ 1920 px`。
- `Row gutter` 默认 0，支持响应式对象和 `[horizontal, vertical]`。
- 官方推荐 gutter 为 `(16 + 8n) px`，n 为自然数。

来源：https://ant.design/components/grid/

边界：24 是 Ant span 分配基数，不要求其他系统渲染 24 个 CSS Grid 列；采用时继承实际 Ant 版本和主题配置。

## 7. Apple HIG

适合 Apple 平台的 safe area、尺寸类别、Dynamic Type、语义/动态颜色、系统控件和 Reduce Motion。不要把 HIG 转写成通用 Web px 栅格，也不要把 Apple 平台材质称为官方 Web CSS。

官方入口：

- https://developer.apple.com/design/human-interface-guidelines/layout
- https://developer.apple.com/design/human-interface-guidelines/typography
- https://developer.apple.com/design/human-interface-guidelines/color
- https://developer.apple.com/design/human-interface-guidelines/accessibility
- https://developer.apple.com/design/human-interface-guidelines/motion

本次未取得足够动态页正文，因此不写未核实的 Apple 具体尺寸、字号、时长或断点。

## 8. Google Material 3

适合用窗口尺寸类别、canonical layout 和 pane 行为描述内容重组；布局变化保持任务连续性。Android dp 不直接复制为 Web px。

官方入口：

- https://developer.android.com/develop/ui/compose/layouts/adaptive
- https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes
- https://m3.material.io/foundations/layout

本次未从动态页直接核实断点数值，因此不填 Material 数值。

## 9. 品牌独立性

`awesome-design-md` 和 Stringers 的品牌 DESIGN.md 只用于观察信息组织：

- 可抽象密度、层级、布局行为和 token 结构。
- 不复制完整色板、字体、圆角、阴影、图像风格的组合。
- 不把 `linear.purple`、`apple.blue` 等品牌值变成项目 token。
- 根许可证不自动授予第三方商标、字体、图片、文案和视觉资产权利。
- 样本里缺少的状态、动效、读屏或焦点规范要标为缺口，不由模型补齐成“官方事实”。

# Desktop 控件策略

只在 Intake 已确认桌面平台和技术栈后读取。控件选择同时决定视觉质量、系统一致性、可访问性和长期技术债。

## 1. 四种策略

| 策略 | 优势 | 成本与使用条件 |
| --- | --- | --- |
| 官方原生控件，默认推荐 | 系统外观、键盘、读屏、DPI、主题和维护最可靠 | 品牌个性主要通过 token、内容和布局表达 |
| 主题化现有控件 | 保留真实行为和项目测试，改造风险较低 | 先审计控件是否已覆盖所有状态，不为了换肤重写 |
| Headless/Web 控件 + 桌面外壳 | 适合 Electron/Tauri 复用 Web 组件，同时自建视觉 | 必须补桌面菜单、窗口、快捷键和系统集成；Web 可访问不代表桌面体验原生 |
| 完全自定义控件 | 能表达默认控件无法实现的核心交互和独特视觉 | 需要完整语义、键盘、读屏、焦点、触控、DPI、主题、国际化和长期测试预算 |

选择完全自定义前，先回答“官方控件具体缺什么？”不能只用“想更高级”作为理由。

## 2. 平台实现原则

### WinUI 3

- 优先 Windows App SDK 当前提供的 Fluent 控件、样式和模板机制。
- 自定义外观优先修改已有 control template/token，而不是从零伪造按钮、文本框、菜单、对话框或窗口。
- 验证 Windows 高对比度、显示缩放、键盘、触控、笔和系统主题。
- 官方控件参考从 WinUI 3 Gallery 和 Microsoft Learn 当前版本获取。

### Electron / Tauri

- 可以复用 Web 的 Radix/React Aria 等行为底座，但最终要验证桌面键盘、菜单、窗口和焦点。
- OS 菜单、窗口控制、通知、文件对话框、托盘和全局快捷键使用所选框架的真实能力，不能用页面 div 假装系统功能。
- 自定义标题栏必须明确拖拽区域、双击、窗口按钮、焦点、全屏和各平台差异。
- 不因 UI 使用 Web 技术就跳过 Electron/Tauri 的进程、安全和原生权限审查。

### macOS

- 优先 macOS 原生菜单、窗口和控件；iOS Sheet、Tab 和触控手势不能原样搬到桌面。
- 自定义控件遵循 Apple HIG 与当前 SwiftUI/AppKit 文档。

## 3. 自定义控件契约

每个控件在实现前写清：

```text
Anatomy：图标、标签、输入、辅助内容、浮层
Semantic role / accessible name / value / state
Variants × sizes/densities × themes
default / hover / focus-visible / active / selected /
disabled / loading / error / read-only / expanded
Keyboard：Tab、方向键、Enter、Space、Escape、快捷键
Pointer：click、double-click、right-click、drag、touch/pen（如适用）
Focus：进入、约束、返回、窗口切换
Localization：长文本、CJK、RTL、系统文字缩放
Tokens：颜色、间距、字体、圆角、阴影、层级、动效
Verification：真实 OS、辅助技术、窗口和 DPI 组合
```

- 不用 `outline: none` 后不给替代焦点。
- disabled 不只降低透明度；状态同时有程序化表达。
- hover 不能是唯一入口，图标按钮必须有可访问名称。
- 弹层打开时焦点进入合理位置，关闭后返回触发控件；全局快捷键不能劫持辅助技术。
- 视觉顺序、DOM/控件顺序和键盘顺序一致。

## 4. 控件来源卡

```yaml
platform: <windows | macos | cross-desktop>
control: <name>
strategy: <native | themed | headless | custom>
official_source: <url>
version_or_sdk: <actual-version>
reason_not_native: <required-for-custom-only>
states_and_keyboard: <contract-link>
tokens: <semantic-token-references>
license: <verified-license>
verification: <actual-os-and-assistive-tests>
maintenance_owner: <project-owner>
```

## 5. 验收矩阵

至少在目标平台验证：

- 最小/舒适/宽窗口，最大化和分屏。
- 100%/高显示缩放、系统文字缩放和高 DPI。
- 纯键盘完成核心任务，无焦点陷阱，无快捷键冲突。
- 鼠标、触控板和声明支持的触控/笔。
- light/dark/high contrast/reduced motion，按平台适用。
- 长文本、CJK、空/加载/错误/只读/禁用和异步成功。
- 屏幕阅读器抽查导航、表单错误、动态更新、菜单和对话框。

任一项未运行就标为未验证，不把静态 XAML/Web 截图当成控件行为证明。

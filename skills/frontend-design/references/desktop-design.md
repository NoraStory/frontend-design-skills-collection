# Desktop 设计

仅在 Intake 确认 Windows、macOS、Electron、Tauri 或其他桌面交付后读取。桌面不是放大的 Web 页面，也不是接键盘的移动 App；窗口、DPI、多显示器、键鼠、菜单和系统集成决定布局。

## 1. Desktop Profile

```yaml
platform: <windows | macos | cross-desktop>
stack: <winui3 | electron | tauri | swiftui-appkit | existing>
numeric_basis: <fluent-2 | apple-hig | project-owned>
unit_policy: <native-stack-policy | css-for-web-renderer>
window_classes: <project-defined-minimum-and-comfortable-windows>
input: <keyboard-mouse-touch-pen>
verified_at: <date>
```

- Web renderer 内部使用 CSS 单位；WinUI、SwiftUI/AppKit 使用各自原生测量与布局体系，不能自动互换。
- 多端共享品牌语义，不共享所有控件和窗口行为。
- 官方系统数值按平台版本采用；Fluent Web React 的 PX 刻度不能未核实就当成 WinUI 的原生 token。

## 2. 技术栈的实际边界

### WinUI 3 / Windows App SDK

- Microsoft 当前推荐用于新 Windows 桌面应用的原生 UI 框架，使用 Fluent、XAML，支持 C# 和 C++。
- 适合需要 Windows 原生控件、窗口、键盘/鼠标/触控/笔和系统集成的项目。
- 只面向 Windows；遵循现有 Windows App SDK 和目标系统，不根据示例虚构 API。
- 官方：https://learn.microsoft.com/en-us/windows/apps/winui/winui3/

### Electron

- 使用 JavaScript、HTML、CSS 构建 Windows、macOS、Linux 桌面应用，嵌入 Chromium 和 Node.js。
- 适合复用 Web 团队、组件和跨端代码；需要认真处理包体、资源、主/渲染进程、安全和自动更新。
- 不能把浏览器安全模型直接当成桌面安全模型。
- 官方：https://www.electronjs.org/docs/latest/

### Tauri

- Web 前端生成 HTML/JS/CSS，Rust 提供 native core，使用操作系统已有 WebView。
- 适合需要 Web UI 与原生集成、并愿意管理 Rust/平台工具链的团队。
- 不同系统 WebView 行为、平台依赖和插件/Swift/Kotlin 工作必须实测；不能只凭最小包体宣传判断整个应用成本。
- 官方：https://v2.tauri.app/start/

### macOS 原生

- 评估 SwiftUI/AppKit、Apple HIG、菜单栏、窗口、键盘快捷键和 macOS 控件；不要把 Fluent 或 iOS 交互直接照搬。

### PWA

- 分发与 Web 复用成本低，但窗口、离线、更新、文件系统和系统集成功能必须按目标平台核实，不冒充完整原生能力。

## 3. 窗口驱动布局

- 定义最小可用窗口、舒适窗口和宽屏窗口，而不是只写设备断点。
- 检查用户连续拖拽窗口时的重排、最小宽度/高度、最大化、分屏、全屏和恢复。
- 验证高 DPI、显示缩放、多显示器、不同宽高比和系统文本缩放。
- 主任务优先；辅助面板可收起，但关键操作仍有可发现入口。
- 列表/详情、导航/内容、工具栏/画布随窗口重新分配，不统一按比例缩小。
- 固定工具栏、状态栏和浮动面板不能遮挡内容；滚动区域和焦点在窗口变化后仍合理。
- 多窗口场景明确对象、选中状态和通知归属，不假设只有一个全局页面。

### Fluent 2 的布局参考

- 常见 12 列便于二等分、三等分、四等分和六等分，但不是所有 App 的强制列数。
- 使用 reposition、resize、reflow、show/hide、re-architect，而不是只缩小内容。
- 基础单位是 4；2、6、10 等细粒度值用于图标 padding 和对齐，不是“只能 4 的整数倍”。
- 具体刻度与宽度范围见 [foundations.md](foundations.md)，采用前核对应用平台 token。
- 官方：https://fluent2.microsoft.design/layout

## 4. 桌面交互与视觉层级

- 键盘快捷键、菜单、上下文菜单和鼠标/触控/笔按平台设计；核心功能不能只在 hover 出现。
- 焦点顺序、焦点返回、弹窗约束、Escape/Enter 和快捷键冲突必须验证。
- 高密度工具可以有，但用分组、对齐、分隔和排版建立层级，不靠卡片套卡片。
- 二级功能按需展开；常用动作保持可见，危险动作不伪装成主 CTA。
- 窗口标题栏、工具栏、内容区和状态栏各有明确角色，不堆叠无意义 Slogan 或装饰小字。
- 浅色、深色、高对比度和 reduced transparency/motion 按目标平台验证；不简单反转颜色或复制 Web 阴影。
- 使用真实文档、文件、数据和窗口状态，不用假文件名、假分析或虚构系统状态填充。

## 5. 动效

- 动效用于窗口/面板状态、空间连续性、即时反馈和关键完成，不为桌面工具增加持续背景噪声。
- 面板进入/退出要保留对象连续性，动画结束焦点仍在合理控件。
- 高频操作保持短促且可中断；拖曳、缩放和画布操作不应等待动画。
- 遵循目标系统的 Reduce Motion、透明度和动画设置；没有统一 Web media query 可覆盖所有原生桌面。
- 在最低目标硬件和远程桌面/虚拟化等实际环境验证，不以开发机流畅作为全部结论。

## 6. 验收

按 [quality.md](quality.md) 的 Desktop 节检查窗口、DPI、键鼠、菜单、焦点、系统主题和自定义控件。没有真实 Windows/macOS 运行时，不得声称完成对应原生视觉验证。

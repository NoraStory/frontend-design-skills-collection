# Mobile 设计

仅在 Intake 确认 iOS、Android、Expo/React Native 或 Flutter 后读取。移动端不是窄版网页：平台导航、触控、safe area、动态字体、键盘和系统能力必须先确定。

## 1. Mobile Profile

```yaml
platform: <ios | android | cross-platform>
stack: <swiftui | expo-react-native | flutter | jetpack-compose>
os_or_sdk_range: <confirmed-existing-or-target-version>
numeric_basis: <apple-hig | material-3 | project-owned>
unit_policy: <ios-pt | android-dp | stack-specific>
reduce_motion: <required-behavior>
verified_at: <date>
```

- iOS 使用 pt，Android 使用 dp；不做 `px ↔ pt ↔ dp` 数值换算。
- 多端共享品牌语义和真实数据，分别定义平台导航、控件、密度和验收。
- 项目已有 SDK/API 版本优先，不为了套规范擅自升级。Flutter 的具体 API 必须查当前官方文档；Stringers 的移动栈参考并不提供完整 Flutter 规则。

## 2. 平台优先的布局与导航

### Apple / SwiftUI

- 优先原生 `NavigationStack`、`TabView`、sheet、search 和系统工具栏，只有明确设计理由才自定义 chrome。
- 依据 Apple HIG 的 safe area、尺寸类别、Dynamic Type、语义颜色和 Reduce Motion；不把 HIG 转写成通用 Web px 栅格。
- 固定底部主动作使用 safe-area 机制，并给滚动内容留相应空间，避免遮挡。
- 优先 Stack/Grid 等声明式布局，不用大量几何计算模拟网页栅格。
- 官方入口：https://developer.apple.com/design/human-interface-guidelines/layout

### Android / Material 3

- 用窗口尺寸和面板行为而不是设备型号或横竖屏名称决定布局。
- canonical layout、面板增减和导航变化必须保持当前对象、输入、选择和返回路径。
- Android dp 和 Material 组件语义不能直接复制成 Web px token。
- 官方入口：
  - https://developer.android.com/develop/ui/compose/layouts/adaptive
  - https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes
  - https://m3.material.io/foundations/layout

### Expo / React Native

- 遵循现有 Expo SDK、React Native 和 Router 的实际 API，不假定最新版本。
- safe area 使用项目当前的 safe-area 机制，不写死刘海尺寸。
- 优先原生 stack、tabs、sheet/modal，不用 `useState` 和绝对定位模仿系统导航。
- 集中 theme tokens，使用一致矢量图标家族；按压反馈不能造成布局移动。

## 3. 触控、排版和内容

- 最低触控目标：iOS **44×44 pt**，Android **48×48 dp**。它们是平台底线，不与 Web 24 CSS px 的 WCAG 最低标准互相替代。
- 正文及次级文字对比度至少 4.5:1；大字和有意义图标至少 3:1。
- 文本不得裁切、重叠或在单词内部断行；验证系统字体放大、长文本、本地化和软键盘。
- SF Rounded、SF Mono 和 Latin display fonts 不包含完整 CJK 字形；中文回退 PingFang SC，用字重、字号和行高延续视觉性格，不强行套用 Latin-only 字体。
- 避免标题/副标题最后一行只剩一两个 CJK 字：删减或主动分行，标题一般不超过两行。
- 价格、计时器和计数器使用适合的平台等宽数字能力。
- 使用一个矢量图标家族，保持字重一致，不用 emoji 充当 UI 图标。
- 副标题和 caption 删除冗余，能一行说清就不拖成两行，但不能删掉任务必需信息。

## 4. 状态、交互和产品表面

- 提供真实 empty/loading/error/success 状态；不能用虚构评分、用户总量、倒计时或统计制造完整感。
- 控件立即给出按压反馈，但不产生布局抖动。
- 手势必须有可发现的替代操作，不让核心功能只能靠滑动或长按。
- 键盘弹出、底部固定栏、safe area 和系统返回不能遮挡或丢失当前任务。
- 列表到详情、sheet 开关和 tab 变化要保留对象、滚动、输入与焦点上下文。
- 日常操作克制，关键完成可有仪式感；haptics 只用于吸附、阈值和完成等有意义事件，不每次点击都震动。

### Onboarding 与 Paywall

- 即使用户只看一次，也值得用真实流程迭代多个版本，而不是最后用一张模板补齐。
- Paywall 与全 App 使用同一设计语言，不在深色产品里突然插入强制浅色模板。
- 实际收费金额最清晰，试用条件和续费频率靠近主 CTA；Close 和 Restore Purchases 易找到。
- 不制造虚假紧迫感，不隐藏价格，不用装饰性皇冠、钻石或闪光代替真实权益说明。

## 5. 移动反模板清单

除非品牌有明确理由，不采用：

- 卡片套卡片。
- 默认蓝紫渐变、渐变文字或无功能 frosted blur。
- 每个列表行都有彩色圆角图标底。
- 整屏重复的“图标 + 标题 + 副标题”SaaS 卡片。
- 装饰性进度环、迷你曲线或大数字代替真实内容。
- 所有容器、chip 和按钮完全同一圆角而没有角色规则。
- 每个标题上方都有 kicker/eyebrow。
- 在明亮或高饱和背景上放小号白字；Stringers 的硬底线是 **17 pt 以下白字禁止用于此类背景**。

## 6. 验收

按 [quality.md](quality.md) 的 Mobile 节在真实设备或模拟器验证 safe area、触控、键盘、动态字体、导航、Reduce Motion 和实际性能。没有运行模拟器时只能报告静态检查，不伪造截图或真机结论。

# Mobile 动效与 Stringers

> Source: https://github.com/komako-workshop/stringers and https://stringers.io/en/motion/
> License for the upstream repository code: MIT. Copyright (c) 2026 stringers.io.
> This is a modified, platform-separated adaptation with stricter real-data and verification rules. See `THIRD_PARTY_NOTICES.md` in the repository root. Stringers website articles, teardowns and datasets are not relicensed here.

仅在 Intake 确认移动端和相应栈后读取。Stringers 是面向 AI coding agents 的独立移动 App 工具栈，不是通用 Web 特效库；本文件只采用其移动设计和动效部分，不把 ASO、广告、市场研究或 MCP 接入混入前端设计主流程。

## 1. 平台与版本边界

截至 2026-12-23，上游参考声明：

- SwiftUI：iOS 18–26。
- Expo / React Native：Expo SDK 54–58。
- 可能使用 Reanimated、Gesture Handler、Skia、Expo Haptics 或 Metal shader。
- 插件清单、Skill 文档和 GitHub Release 使用不同版本号，不能混写成一个版本。

项目已有版本优先，必须查看实际 manifest 和官方 API。Skia 等原生依赖新增前需要明确告知并获得项目授权。

## 2. Motion Gallery 的完整类别快照

上游在查询日声明共 100 个动效：82 个 signature、18 个 essential；100 个 SwiftUI、97 个 Expo 实现、66 个交互 preview。数量和“60fps/真机验证”均为项目方声明，本次未逐项复测。

| Category ID | 数量 | 实际内容 |
| --- | ---: | --- |
| `card_3d_physics` | 13 | tilt、flip、stacked deck 和物理触感 |
| `kinetic_typography` | 11 | morphing clocks、rolling digits、文字入场 |
| `shader_material` | 11 | Metal/Skia liquid glass、金属反射、折射表面 |
| `fluid_matrix_micro` | 10 | fluid morph、dot matrix、微状态 |
| `gesture_drawer_nav` | 10 | spring drawer、可关闭 sheet、弹性导航 |
| `feedback_celebration` | 10 | confetti、streak burst、完成反馈与 haptics |
| `ai_orb_living` | 9 | voice/thinking orb、nebula pulse、AI presence |
| `narrative_onboarding` | 8 | 连续 Onboarding 和 hero transitions |
| `menus_sheets` | 5 | morphing context menu、展开 action sheet |
| `numbers_pricing` | 4 | drum counter、paywall price flip、metric ticker |
| `card_layout` | 4 | hero-card expansion、bento 重排 |
| `action_buttons` | 3 | spring CTA、hold-to-confirm、morphing submit |
| `controls_nav` | 2 | tactile toggle、spring segmented pill |

### 不把帖子形容词伪造成组件名

- 可确认 `card_3d_physics`、`shader_material`、`ai_orb_living` 和 `fluid_matrix_micro` 类别。
- 未核实到独立命名的 water ripple、liquid metal、流光边框、particle loading 或 jelly 条目。
- “fluid”不自动等于水波纹，“spring/elastic”不自动等于名为 jelly 的组件，confetti/streak 不等于加载器。
- 可以保留这些词作为用户语义别名，但最终必须映射到真实 slug 或明确标为自定义实现。

## 3. 选择与获取流程

1. 按 category、gesture（tap/drag/hold/ambient）、tier 和 stacks 筛选，**一次选择 1–3 个**。
2. 基础控件优先 essential；展示性时刻才用 signature。
3. 探索阶段给三个真正不同的候选和 preview，不给十个近似皮肤。
4. 用户指定实现时，再读取对应单文件源码并检查 `stacks`；没有 Expo 文件时不能把 SwiftUI 源码直接塞给 RN。
5. 采用前记录 slug、来源 URL、获取日期、SDK、许可证、本地修改、Reduce Motion 和验证结果。

官方入口：

- Gallery：https://stringers.io/en/motion/
- Catalog：https://stringers.io/motion/index.tsv
- Interactive preview：`https://stringers.io/en/motion/?m=<slug>`
- SwiftUI source：`https://stringers.io/motion/code/swiftui/<slug>.swift`
- Expo source：`https://stringers.io/motion/code/expo/<slug>.tsx`

这些是来源模板，不要求在普通设计任务中下载整个目录。任何服务端 URL 请求都必须遵守运行环境的 URL 安全约束。

## 4. 集成规则

- **移除 demo 外壳**：SwiftUI 的 `@main` 示例 App、Expo 的演示计时器/自动循环不能直接带入产品；提取可复用 view/component，暴露真实值、回调和状态。
- **检查依赖**：先查项目 manifest 再决定 Reanimated、Gesture Handler、Skia 或 Haptics；缺 Expo 实现时评估纯 Reanimated 替代或明确移植，不盲目安装。
- **替换 demo 视觉**：颜色、字体、圆角、间距和动效参数来自宿主 theme/DESIGN.md，保留现有功能、导航和数据绑定。
- **保持帧更新轻量**：RN 用适合的 UI-thread/worklet 机制，不用 React state 驱动每帧布局；SwiftUI 审慎使用 drawing group、TimelineView 和 Metal。
- **Reduce Motion**：使用当前栈官方机制提供 fade 或立即呈现的最终状态，信息与功能等价。
- **Haptics 克制**：只用于 snap、threshold、completion，不每次 tap 都震动。
- **真机验证**：上游“60fps”只是声明；在目标设备对比有无动效的流畅度、功耗和交互。

## 5. Nebula Liquid Orb：真实案例

- Preview：https://stringers.io/en/motion/?m=nebula-liquid-orb
- SwiftUI source：https://stringers.io/motion/code/swiftui/nebula-liquid-orb.swift

已核实的机制包括 Metal color-effect shader、噪声纹理、折射球体 ray marching、发光核心、星点、虹彩边缘、冲击波和弹簧物理。

必须保留的限制：

1. 它是程序化视觉与手势 demo，**不是完整 AI thinking 状态组件**；没有模型、推理、网络、音频或真实 AI 状态。
2. 源码没有现成的完整 Reduce Motion 和无障碍处理。
3. 自动播放时间线、全屏外壳和 demo App 都是需要拆除或改造的 scaffolding。
4. 产品化时必须绑定真实状态、提供文本状态、静态/淡化替代和实际性能测试。

## 6. 移动栈细节

### SwiftUI

- 优先原生导航和系统 chrome；底部操作正确处理 safe area。
- 统一 Theme、语义颜色、SF Symbols 的字重和 rendering mode。
- 价格/计时/计数使用 `monospacedDigit()`。
- iOS 26 系统 bars/toolbars/sheets 已有系统材质时，不叠加仿 CSS 模糊卡片。
- 少用例行 `GeometryReader`，优先 Stack、Grid 和容器机制。

### Expo / React Native

- 集中 theme tokens，避免分散 inline hex。
- safe area 使用 `react-native-safe-area-context` 的当前 API，不写死 notch。
- 选择 `expo-symbols`/`SymbolView`、`@expo/vector-icons` 或 `lucide-react-native` 之一，保持统一。
- `Pressable` 用 opacity/scale/background 提供反馈，并通过 `hitSlop` 保证目标区域。
- 价格/计时/计数使用 `fontVariant: ['tabular-nums']`，细分隔线使用 `StyleSheet.hairlineWidth`。

上述 API 只在与项目当前 Expo/RN 版本相符时使用；否则查当前官方文档，不强行升级。

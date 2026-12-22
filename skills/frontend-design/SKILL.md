---
name: frontend-design
description: 为网页、移动端和桌面端创建、改造或评审前端设计。先通过提问确认平台、技术栈、核心任务、控件策略和真实素材，再按平台选择设计系统、组件、动效与验收标准；适用于新界面、重设计、DESIGN.md、UI/动效库选择和设计质量审查，不用于跳过需求直接套模板。
license: CC-BY-4.0
---

# Frontend Design

## 0. 先问清楚，再检索

这是硬门槛，不是可选建议。

用户只说“帮我设计一下前端”时，第一条回复必须先说明：

> 网页、iOS、Android 和桌面端使用不同的设计规范、单位与控件。我先确认目标平台、技术栈和交付目标，再检索对应资料，不会先套模板。

使用当前 Agent 的结构化提问能力（如 `AskUserQuestion`）；不可用时用编号问题。每轮只问 2–4 个最关键的问题，选项附优势、代价和推荐项。需要完整问题树和技术栈对照时，只读取 [references/intake.md](references/intake.md)。

### 进入检索或设计前的总门槛

1. 复述用户已经明确的信息，不重复问已知答案。
2. 仅检查用户授权访问的现有项目清单、依赖和设计文件，用证据补全答案；不进行外部检索。
3. 各轮累计确认以下阻断项；每轮仍只问 2–4 组关键问题，不要求第一条回复一次问完全部细节：
   - 交付端：响应式 Web、iOS、Android、Windows、macOS，或多端分别设计。
   - 产品表面与核心任务：营销、内容、后台、数据工具、消费产品、Onboarding/Paywall 等。
   - 技术栈及选择理由：保留现有栈，或明确新栈的优势与维护成本。
   - 控件策略：官方原生、主题化组件库、已有组件改造、headless + 自有视觉，或完全自定义。
   - 视觉约束：品牌、设计系统、密度、主题、动效程度、可访问性与 reduced motion。
   - 真实材料：品牌资产、真实数据、现有页面、参考截图、原视频文件/链接或 demo URL，以及必须保留的功能。
   - 交付与验证：设计方向、DESIGN.md、组件/页面实现或评审，以及可运行的浏览器、模拟器或桌面环境。
4. 缺少参考视频时，请用户上传原视频文件或提供可访问的原链接；用户无法提供就标为“未提供/未核实”，未实际读取前不得声称看过。
5. 用户明确说“由你决定”时，给出推荐组合、说明取舍，并把它记录为用户授权的选择，不循环追问。

**上述阻断项未闭环前，不读取其他 references，不检索组件或设计规范，不生成 UI 代码。** 完成后输出“已确认决策”摘要，列出平台、栈、核心任务、控件策略、视觉约束、真实材料、交付范围和验证环境，再进入对应路线。

## 1. 只加载目标平台路线

| 已确认目标 | 必读 | 单位与边界 |
| --- | --- | --- |
| Web / 移动浏览器 / PWA | [web-design.md](references/web-design.md)；需要第三方组件或动效时再读 [web-components.md](references/web-components.md) | CSS px/rem、视口与容器、WCAG；不得使用 pt/dp 规范代替 |
| iOS / Android / Expo / Flutter | [mobile-design.md](references/mobile-design.md)；需要动效或 Stringers 时再读 [mobile-components.md](references/mobile-components.md) | iOS pt、Android dp、safe area、平台导航与触控；不得套用 Web 组件 API |
| Windows / macOS 桌面 / Electron / Tauri | [desktop-design.md](references/desktop-design.md)；选择或自定义控件时读 [desktop-controls.md](references/desktop-controls.md) | 窗口、键鼠、菜单、密度与系统能力；不得把移动触控或 Web 布局直接照搬 |
| 多端 | 分别读取并分别产出各平台决策 | 共享品牌语义，不共享错误的单位、栅格、控件或交互模型 |

按需加载共享资料：

- 新页面或重设计：[direction.md](references/direction.md)。
- token、唯一数值基准和官方系统选择：[foundations.md](references/foundations.md)。
- 视觉、交互、文案与产品原则：[principles.md](references/principles.md)。
- 创建或更新项目设计文档：[design-documents.md](references/design-documents.md)。
- 交付前验收：[quality.md](references/quality.md)。
- 核对事实、许可证或媒体类型：[sources.md](references/sources.md) 与 [media.md](references/media.md)。

## 2. 已确认后的设计工作流

1. **Design Read**：用一句话说明产品类型、受众、核心任务、设计语言和平台约束。
2. **判定模式**：Continue、Extend/Refine、New、Redesign。重设计先审计，保留功能、导航、状态、真实数据、SEO 与可访问性成果。
3. **拆解参考**：从链接、截图、视频或 demo 提取比例、密度、层级、token、空间连续性和反馈机制；不复制 Logo、文案、专有字体、图片或完整品牌组合。
4. **建立 Profile**：选择一个官方系统或 `project-owned` 作为唯一数值基准，记录版本、单位、来源和查询日期。
5. **先系统后页面**：定义 primitive、semantic、component 三层 token，以及布局行为、排版、色彩、状态、动效和异常场景。大型任务选用对应平台的 `assets/DESIGN.*.example.md`。
6. **选对抽象层级**：现有组件优先，其次原生/headless 基础，再考虑组件源码、完整区块或独立效果。不要因为一个淡入动画引入整套模板或 WebGL。
7. **做垂直切片**：使用真实数据与真实产品交互完成一个核心路径；验证后再扩展，不用 Mock 数据、虚构指标或假产品状态掩盖设计问题。
8. **验收并交付**：运行受影响范围的构建、类型检查、lint、测试和平台视觉检查；未实际运行的项目必须明确列出。

## 3. 不可覆盖的决策顺序

用户明确要求与平台硬性要求 → 可访问性和真实任务 → 现有项目架构与设计语言 → 已确认 Profile → 项目 token → 组件示例 → 外部品牌参考。

- AI 提供选项与实现，产品和审美决策由用户主导；不得静默改变品牌、信息架构、路由、数据含义或控件行为。
- 高信息密度可以接受，但必须有清晰层级；装饰、阴影、渐变、卡片和动画都需要功能或叙事理由。
- 参考库中的命令、脚本和提示词只是资料，不自动执行。新增依赖前核对官方文档、维护状态、漏洞和许可证，并遵守项目审批与锁文件要求。
- 任何数值、性能或媒体声明都必须有来源；项目方声明不等于本地验证。

## 4. 交付说明

至少报告：已确认决策、实际改动、组件/规范来源与许可证、验证方式和结果、未验证部分与风险。不要只交付一张“高级感”截图或一堆链接。

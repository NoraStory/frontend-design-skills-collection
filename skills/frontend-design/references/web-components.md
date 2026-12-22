# Web 组件与动效来源

仅在 Intake 确认 Web 技术栈后读取。先选集成层级，再选视觉效果。以下快照核实于 2026-12-23；采用前必须重新查看当前官方文档、版本、维护状态和许可证。

## 1. 选择顺序

1. 项目已有组件和依赖。
2. 原生 HTML/CSS 或官方框架能力即可完成的简单效果。
3. 需要自有设计的 headless primitives。
4. 需要拥有源码的组件分发。
5. 完整区块、独立 npm 效果或模型。

不要同时引入多个同类库。复制源码后，本地仓库承担维护责任；更新前检查本地修改，不自动覆盖。

## 2. 原仓库核心参考

| 来源 | 在设计中的角色 | 使用边界 |
| --- | --- | --- |
| shadcn/ui | 代码分发与自有组件库起点，源码进入项目、可检查可修改 | 不是“默认皮肤即完成设计”；按项目 token 改造，核对实际框架支持 |
| Radix Primitives | 无样式、可组合的交互底座，处理部分 ARIA、焦点和键盘模式 | 底层能力不证明最终业务组件的对比度、读屏和交互全部合格 |
| Tailwind CSS | 用 theme variables 把颜色、字体、断点等 token 接入 utility API | 遵循项目锁定版本和当前官方 `@theme` 文档，不把任意值当 token 系统 |
| Motion，原 Framer Motion | React、Vue、JavaScript 的动画基础设施 | 先读当前官方 quick-start；不要混用旧教程中的包名或导入 |
| Magic UI | React/Next.js、Tailwind、Motion 生态的营销动画组件和效果 | 适合有明确记忆点的首屏，不把所有粒子、光束和跑马灯堆在一页；MIT |
| Inter | 屏幕 UI 正文与数据场景的可读字体选择之一 | 不是所有品牌的默认答案；遵守字体许可并验证 CJK 回退 |
| Lucide | 一致的线性图标家族 | 一个项目保持一个图标家族和一致 stroke，不用 emoji 替代 UI 图标 |

## 3. 帖子中的六个来源，不是同一类库

### React Bits

- **定位**：React 动画文字、背景、鼠标交互、UI 动画和微交互源码集合。
- **栈/获取**：React，JS/TS、CSS/Tailwind 变体；手动复制、shadcn registry 或 jsrepo，依赖随组件变化。
- **适合**：营销、作品集、活动页需要明确视觉冲击，并愿意审查和维护源码。
- **边界**：不要假定所有组件统一提供无障碍、reduced motion 或性能保证；Vue/Svelte/Solid 移植是独立项目。
- **许可证**：README 标为 **MIT + Commons Clause**，不是纯 MIT。商业最终产品与源码再分发是不同问题，公开共享、模板商品或打包出售前必须核对完整许可证和第三方 notices。

### Aceternity UI

- **定位**：面向漂亮落地页的 React 组件、blocks、templates、完整页面和 micro-interactions，含免费与付费内容。
- **栈/获取**：当前安装页以 React 19、Tailwind CSS v4、Motion 和 shadcn registry 为基线，也可手动复制；旧项目不能直接照搬。
- **适合**：需要完整营销区块或页面，而非单一按钮动画。
- **边界**：主 UI 源码仓库未能从官网确认，维护透明度指标不能只靠 stars；官方 changelog 可作为另一证据。
- **许可证**：自定义数字产品许可允许符合条件的个人/客户最终产品，但禁止把原项目或衍生项目作为 stock、源码、主题或模板再分发。本 Skill 不搬运其组件源码。

### Motion Primitives

- **定位**：较聚焦的 Motion 组件工具包，用于文字、界面和交互动效。
- **栈/获取**：React、Motion、Tailwind；官方 CLI 或组件文档手动复制。
- **适合**：已有 React/Tailwind 项目，希望把动效组件改造进自己的设计系统。
- **边界**：官方 README 仍称 **beta**，接受接口和较大代码更新的可能，控制升级范围。
- **许可证**：MIT；复制或实质部分保留版权和许可声明。

### Cult UI

- **定位**：shadcn/ui expanded，偏创意与动画组件扩展；付费 AI SDK Agents 是另一产品。
- **栈/获取**：React、shadcn/ui、Tailwind v4、Motion，registry 把源码和依赖加入项目；部分组件可能含 Next.js 特定处理。
- **适合**：已有 shadcn/Tailwind 项目，希望增加有个性的组件并掌控源码。
- **边界**：官方说明重新添加可能覆盖本地修改，更新前必须审查 diff。
- **许可证**：MIT；保留版权和许可声明。

### Animate UI

- **定位**：当前版本重点是为 Radix UI、Base UI、React Aria 等 primitives 增加动画，尽量保留组件结构、样式和 API。
- **栈/获取**：当前仓库包含 React 与 Vue 包；React 主路径是 npm 包、primitive import 替换和 CLI 转换，不能与 v1 copy-paste 教程混用。
- **适合**：已有可访问 primitives 或 shadcn/ui，希望统一动画而非重写组件。
- **边界**：官方声明默认尊重 reduced motion、键盘导航时省略动画，但最终业务组件仍需实测。
- **许可证**：**MIT + Commons Clause**。允许符合条件的应用/网站/产品使用，不等于可以把组件源码单独或打包作为商品再分发；保留 notices。

### Libraries.dev

- **定位**：独立 UI 动效 npm 包、配置工具、端侧模型和套件，**不是组件库导航站**。
- **栈/获取**：各效果独立 npm 包；UI 库以 React 18+ 为主，个别包有 peer dependency，模型平台支持各不相同。
- **适合**：只需要 Beam、Orb、Voice 等特定效果，或明确评估端侧模型。
- **边界**：不要把它当作 shadcn/ui 或 React Bits 的直接替代；包体积、零运行时依赖和“端侧”不等于帧率、无障碍或全部平台保证。
- **许可证**：代码库 MIT；**模型另有商业许可**，商业发布、客户交付、公开 beta、用户数量和后续更新可能受 Plan 限制。禁止把模型独立再分发，逐模型核对用途限制。

## 4. 许可证闸门

在返回或复制任何第三方组件前回答：

- 当前是个人、商业最终产品还是客户交付？
- 源码会进入私有项目、公开仓库、内部共享包，还是模板/组件商品？
- 是否允许修改和再分发，还是只允许最终产品使用？
- 必须保留哪些 copyright、license 和第三方 notices？
- 是否涉及模型用户数、订阅有效期、公开 beta 或后续版本发布限制？
- 当前官方仓库、文档和版本是否与教程一致？

不能确认时，只提供官方链接和风险，不复制代码，不声称可随意商用。

## 5. 每次采用生成来源卡

```yaml
purpose: <why-this-source-is-needed>
platform: web
stack: <exact-project-stack>
component: <name>
official_url: <canonical-url>
retrieved_at: <date>
version_or_commit: <recorded-version>
integration: <npm | cli | copy-paste>
added_dependencies: <reviewed-list>
local_modifications: <owned-changes>
license_and_notices: <exact-license-and-files>
reduced_motion: <fallback>
update_strategy: <how-local-changes-survive>
verification: <actual-tests>
```

## 6. 采用后的验收

- 审查组件真实依赖、键盘、焦点、accessible name、状态和移动端行为。
- 把颜色、字体、圆角、间距和动效参数替换为项目 token。
- 移除示例 App、自动循环、演示计时器、假数据和不需要的样式。
- 检查 `prefers-reduced-motion`、窄屏、200% zoom、长文本和真实加载/错误/空状态。
- 与无该组件的基线比较包体、LCP、INP、CLS 和实际交互；不达标就删减，而不是以“库很流行”放行。

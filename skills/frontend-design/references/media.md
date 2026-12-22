# 视频、Demo 与视觉材料状态

本文件保留媒体证据，不把“看过链接标题”写成“看过视频”。

## 状态词

- `VIDEO_OFFICIAL`：已核实发布者、标题、URL 和实际主题。
- `VIDEO_ORIGINAL_POST_UNVERIFIED`：帖子提到视频，但没有原始 URL 或内容未核实。
- `INTERACTIVE_DEMO`：可以操作的浏览器/产品 preview，不是教学视频。
- `STATIC_IMAGE`：WebP、JPG、PNG、海报或截图。
- `ANIMATED_IMAGE_UNVERIFIED`：声称为 GIF/动画图，但尚未核实实际媒体。
- `ADVERTISING_RESEARCH`：广告研究素材，不等同于设计教学视频。

## 原帖媒体清单

| 来源 | 状态 | 处理 |
| --- | --- | --- |
| 六个 UI 库帖子 | `VIDEO_ORIGINAL_POST_UNVERIFIED` | 当前文本没有原视频 URL，Intake 时向用户追问，不猜测 |
| 大厂设计规范帖子 | `VIDEO_ORIGINAL_POST_UNVERIFIED` | 帖子称部分规范做成视频，但未提供链接；不能冒称已观看 |
| Stringers / 设计原则帖子 | `VIDEO_ORIGINAL_POST_UNVERIFIED` | 保留原帖媒体缺口，等待用户补充 |

截至 2026-12-23，本次没有成功核实可新增为 `VIDEO_OFFICIAL` 的 Apple WWDC 或 Material 教学视频标题与页面，因此不编造 session 编号或频道链接。这只表示“未核实”，不表示官方视频不存在。

## 已核实的 Stringers 交互与视觉入口

| 类型 | URL | 可以提取什么 | 不能声称什么 |
| --- | --- | --- | --- |
| `INTERACTIVE_DEMO` | https://stringers.io/en/motion/ | 按类别、手势和栈比较移动动效 | 不是视频，不代表所有效果已本地复测 |
| `INTERACTIVE_DEMO` | https://stringers.io/en/motion/?m=nebula-liquid-orb | 液态膜、折射、星云球、手势和弹簧机制 | 不是完整 AI thinking 功能，不是教学视频 |
| `INTERACTIVE_DEMO` | https://stringers.io/en/styles/?pick=midnight-flyer,ivory-tide,rust-letterbox,tide-lamp | 比较比例、密度、视觉重量和风格差异 | 不复制品牌组合，不把参考图当视频 |
| `INTERACTIVE_DEMO` | https://stringers.io/en/flows/ | Onboarding/Paywall 的真实流程与屏幕组织 | 不批量搬运网站内容，不代替真实产品流程 |
| `ADVERTISING_RESEARCH` | https://stringers.io/en/ads/ | 只作为独立广告研究入口 | 不称为动效教学视频，不默认授权转载广告媒体 |

Stringers README 中的 WebP 属于 `STATIC_IMAGE`。仓库 README 和 motion 参考中未核实到直接的 MP4、YouTube、Vimeo 或 GIF 教学 URL。

## 组件库官方视觉入口

这些是组件/demo 文档，不自动标为视频：

- React Bits：https://reactbits.dev/
- Aceternity UI：https://ui.aceternity.com/
- Motion Primitives：https://motion-primitives.com/
- Cult UI：https://cult-ui.com/
- Animate UI：https://animate-ui.com/
- Libraries.dev：https://libraries.dev/
- Magic UI：https://magicui.design/

## 新收录媒体的字段

```yaml
title: <verified-title>
publisher: <official-publisher>
file_or_url: <local-upload-or-exact-original-url>
media_type: <status-above>
platform: <web | mobile | desktop | shared>
verified_at: <date>
actual_access: <watched | interacted | metadata-only | unavailable>
timestamp_or_frame: <only-if-verified>
learn: <specific-mechanism-to-extract>
rights: <license-or-link-only>
notes: <limitations>
```

原帖后续提供视频时逐条添加，不用一个频道首页替换原链接，不删除“未核实”的历史状态而不说明新证据。

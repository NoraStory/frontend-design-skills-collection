# Mobile DESIGN.md Example

> 用真实项目值替换所有 `<...>`；iOS pt、Android dp，不与 Web px 换算。

## 1. Metadata

```yaml
schema_version: "1.0"
platform: <ios | android | cross-platform>
stack: <swiftui | expo-react-native | flutter | jetpack-compose>
os_or_sdk_range: <confirmed-version>
profile_id: <project-profile>
numeric_basis: <apple-hig | material-3 | project-owned>
unit_policy: <ios-pt | android-dp | stack-specific>
owner: <decision-owner>
verified_at: <date>
```

## 2. Goals / Non-goals

- Primary user and task: `<...>`
- Real data and product states: `<...>`
- Required native capabilities: `<...>`
- Non-goals / do-not-copy: `<...>`

## 3. Decision precedence

`User brief -> platform requirements -> accessibility -> existing app -> Profile -> tokens -> components -> external references`

Changes requiring renewed approval: `<navigation | data | paywall | native-dependencies | ...>`

## 4. Token contract

```yaml
primitives:
  source: <official-version-or-project-owned>
  theme_module: <central-theme-file>
semantic:
  color.surface: <reference>
  color.text.primary: <reference>
  color.action.primary: <reference>
  space.layout.section: <reference>
  motion.duration.enter: <reference>
components:
  button.primary.bg.pressed: <reference>
  bottom_action.inset: <reference>
appearances: <light | dark | system>
densities: <platform-specific>
```

## 5. Navigation, safe area and adaptive behavior

- Native navigation pattern: `<stack | tabs | sheet | compose-navigation>`
- Safe-area and keyboard behavior: `<...>`
- Size/window classes and pane behavior: `<...>`
- Gesture alternatives and system back: `<...>`

| Condition | Main | Secondary | Navigation/actions | Preserved context |
| --- | --- | --- | --- | --- |
| `<limited-space>` | `<...>` | `<...>` | `<...>` | `<object/input/scroll/selection>` |
| `<expanded-space>` | `<...>` | `<...>` | `<...>` | `<task/return-path>` |

## 6. Typography, icons and touch

- Platform text roles and Dynamic Type/font scaling: `<...>`
- CJK fallback and line-breaking: `<...>`
- Tabular numbers: `<...>`
- One vector icon family and weight: `<...>`
- iOS minimum 44×44 pt / Android minimum 48×48 dp: `<actual-mapping>`

## 7. Color, surfaces and states

- Semantic surfaces and feedback: `<...>`
- Native materials and platform-specific usage: `<...>`
- Real empty/loading/error/success: `<...>`
- Onboarding/Paywall pricing, trial, renewal, Close and Restore: `<...>`

## 8. Component and motion contracts

| Component / motion | Source / stack / license | Purpose | Native dependencies | Reduced-motion fallback |
| --- | --- | --- | --- | --- |
| `<...>` | `<url + slug + version>` | `<...>` | `<...>` | `<fade/instant/static>` |

For Stringers: record slug, tier, gesture, supported stacks and removed demo scaffolding. No demo wrapper, auto timer, fake AI state or per-frame React state.

Haptics only for: `<snap | threshold | completion>`

## 9. Acceptance matrix

| ID | When | Must / Should | Verification | Pass evidence |
| --- | --- | --- | --- | --- |
| MOB-TOUCH-01 | `<...>` | Must | `<44pt/48dp-real-targets>` | `<actual-result>` |
| MOB-SAFE-01 | `<...>` | Must | `<safe-area/keyboard/back>` | `<actual-result>` |
| MOB-TYPE-01 | `<...>` | Must | `<font-scale/CJK/long-text>` | `<actual-result>` |
| MOB-MOTION-01 | `<...>` | Must | `<reduce-motion/device-performance>` | `<actual-result>` |

## 10. Exceptions / Known gaps / Provenance

- Unsupported devices / SDKs: `<...>`
- Unrun simulator or real-device checks: `<...>`
- Official sources and versions: `<...>`
- Stringers and other notices: `<...>`
- Changes since the prior approved design: `<...>`

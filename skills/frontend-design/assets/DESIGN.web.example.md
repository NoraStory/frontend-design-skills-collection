# Web DESIGN.md Example

> 用真实项目值替换所有 `<...>`；未知值保留 `unknown` 并回到 Intake，不猜。

## 1. Metadata

```yaml
schema_version: "1.0"
platform: web
stack: <confirmed-stack>
profile_id: <project-profile>
numeric_basis: <one-official-system | project-owned>
unit_policy: <css-px-rem-policy>
owner: <decision-owner>
verified_at: <date>
```

## 2. Goals / Non-goals

- Primary user and task: `<...>`
- Required content and real data source: `<...>`
- Success behavior: `<...>`
- Non-goals / do-not-copy: `<...>`

## 3. Decision precedence

`User brief -> accessibility -> existing architecture -> Profile -> tokens -> components -> external references`

Changes requiring renewed approval: `<routes | brand | data | legal | analytics | ...>`

## 4. Token contract

```yaml
primitives:
  source: <official-version-or-project-owned>
  values: <central-token-file>
semantic:
  color.surface: <reference>
  color.text.primary: <reference>
  color.action.primary: <reference>
  space.layout.section: <reference>
  motion.duration.enter: <reference>
components:
  button.primary.bg.hover: <reference>
  dialog.padding: <reference>
themes: <light | dark | system>
densities: <comfortable | compact | project-owned>
```

No unresolved or circular references. No unapproved raw values inside components.

## 5. Layout and responsive behavior

- App shell: `<navigation | sidebar | main | overlays>`
- Grid basis: `<one-system-or-project-owned>`
- Viewport vs container rules: `<...>`
- Reading width / data width: `<...>`

| Condition | Main | Secondary | Navigation/actions | Preserved context |
| --- | --- | --- | --- | --- |
| `<space-limited>` | `<reflow>` | `<drawer/later>` | `<primary-task>` | `<input/selection/focus/scroll>` |
| `<space-available>` | `<columns>` | `<panel>` | `<reduced-steps>` | `<task/return-path>` |

WCAG reflow at 320 CSS px and text-spacing overrides are separate acceptance cases.

## 6. Typography and localization

| Role | Family | Size / line-height | Weight / tracking | Usage |
| --- | --- | --- | --- | --- |
| display | `<token>` | `<token>` | `<token>` | `<...>` |
| body | `<token>` | `<token>` | `<token>` | `<...>` |
| label | `<token>` | `<token>` | `<token>` | `<...>` |
| code/numeric | `<token>` | `<token>` | `<token>` | `<...>` |

CJK / long words / zoom / truncation rules: `<...>`

## 7. Color, surfaces and layers

- Canvas/surface/raised/overlay/modal: `<semantic tokens>`
- Action/focus/success/warning/error: `<semantic tokens + non-color cues>`
- Layer scale: `<sticky | overlay | modal | toast>`
- Image/gradient text fallback: `<...>`

## 8. Component contracts

| Component | Source / license | Semantic element | Variants and states | Keyboard / focus | Tokens |
| --- | --- | --- | --- | --- | --- |
| `<...>` | `<url + version>` | `<...>` | `<...>` | `<...>` | `<...>` |

Real loading / empty / error / read-only / success sources: `<...>`

## 9. Motion

| ID | Purpose | Trigger and spatial path | Token | Reduced-motion fallback |
| --- | --- | --- | --- | --- |
| `<...>` | `<feedback/continuity/attention>` | `<...>` | `<...>` | `<fade/instant/static>` |

Immediate state feedback must not wait for animation. No fake progress or AI state.

## 10. Acceptance matrix

| ID | When | Must / Should | Verification | Pass evidence |
| --- | --- | --- | --- | --- |
| WEB-A11Y-01 | `<...>` | Must | `<contrast/keyboard/target/reflow>` | `<actual-result>` |
| WEB-VIS-01 | `<...>` | Must | `<real-browser-visual-check>` | `<actual-result>` |
| WEB-PERF-01 | `<...>` | Should | `<baseline-comparison>` | `<actual-result>` |

## 11. Exceptions / Known gaps / Provenance

- Exceptions and owners: `<...>`
- Unverified media or data: `<...>`
- Official sources and versions: `<...>`
- Third-party licenses and notices: `<...>`
- Changes since the prior approved design: `<...>`

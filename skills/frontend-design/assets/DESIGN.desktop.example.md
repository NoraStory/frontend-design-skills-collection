# Desktop DESIGN.md Example

> 用真实项目值替换所有 `<...>`；Web renderer 与原生桌面单位分开记录。

## 1. Metadata

```yaml
schema_version: "1.0"
platform: <windows | macos | cross-desktop>
stack: <winui3 | electron | tauri | swiftui-appkit | existing>
os_or_sdk_range: <confirmed-version>
profile_id: <project-profile>
numeric_basis: <fluent-2 | apple-hig | project-owned>
unit_policy: <native-stack-policy | css-for-web-renderer>
owner: <decision-owner>
verified_at: <date>
```

## 2. Goals / Non-goals

- Primary user and task: `<...>`
- Real files/documents/data and states: `<...>`
- Required OS integrations: `<...>`
- Non-goals / do-not-copy: `<...>`

## 3. Decision precedence

`User brief -> platform requirements -> accessibility -> existing app -> Profile -> tokens -> controls -> external references`

Changes requiring renewed approval: `<windowing | menus | shortcuts | native-permissions | ...>`

## 4. Token and theme contract

```yaml
primitives:
  source: <official-version-or-project-owned>
  theme_module: <central-theme-file>
semantic:
  color.surface: <reference>
  color.text.primary: <reference>
  color.action.primary: <reference>
  space.layout.section: <reference>
  layer.overlay: <reference>
components:
  toolbar.height: <reference>
  dialog.padding: <reference>
appearances: <light | dark | high-contrast | system>
motion_preferences: <platform-specific>
```

## 5. Window and layout behavior

| Window class | Main | Secondary | Toolbar / menus | Preserved context |
| --- | --- | --- | --- | --- |
| `<minimum>` | `<...>` | `<...>` | `<...>` | `<object/focus/scroll>` |
| `<comfortable>` | `<...>` | `<...>` | `<...>` | `<...>` |
| `<wide>` | `<...>` | `<...>` | `<...>` | `<...>` |

Continuous resize / maximize / split / full-screen / restore: `<...>`
DPI / display scaling / multiple monitors / text scaling: `<...>`
Multi-window behavior: `<...>`

## 6. Input and OS integration

- Keyboard map and conflict policy: `<...>`
- Pointer / trackpad / touch / pen: `<...>`
- OS menus / context menus: `<...>`
- Window controls / custom title bar: `<...>`
- Notifications / file dialogs / tray / global shortcuts: `<...>`

## 7. Control strategy

| Control | Native / themed / headless / custom | Reason and source | States / keyboard / focus | Tokens |
| --- | --- | --- | --- | --- |
| `<...>` | `<...>` | `<reason-not-native-if-custom>` | `<...>` | `<...>` |

Custom controls also document accessible role/name/value, screen reader, DPI, localization, high contrast and maintenance owner.

## 8. Content, typography and states

- Text roles and system scaling: `<...>`
- CJK / long path / long document names: `<...>`
- Icon family and platform rendering: `<...>`
- Real empty/loading/error/read-only/success: `<...>`

## 9. Motion

| ID | Purpose | Window / panel path | Token | System reduced-motion fallback |
| --- | --- | --- | --- | --- |
| `<...>` | `<feedback/continuity>` | `<...>` | `<...>` | `<fade/instant/static>` |

No continuous background motion without a user/task reason. Focus remains valid after transitions.

## 10. Acceptance matrix

| ID | When | Must / Should | Verification | Pass evidence |
| --- | --- | --- | --- | --- |
| DESK-WIN-01 | `<...>` | Must | `<window-resize-dpi>` | `<actual-result>` |
| DESK-KEY-01 | `<...>` | Must | `<keyboard-focus-shortcuts>` | `<actual-result>` |
| DESK-OS-01 | `<...>` | Must | `<menus-window-controls>` | `<actual-result>` |
| DESK-A11Y-01 | `<...>` | Must | `<high-contrast-screen-reader>` | `<actual-result>` |

## 11. Exceptions / Known gaps / Provenance

- Unsupported OS / window environments: `<...>`
- Unrun native-platform checks: `<...>`
- Official sources and SDK versions: `<...>`
- Third-party licenses and notices: `<...>`
- Changes since the prior approved design: `<...>`

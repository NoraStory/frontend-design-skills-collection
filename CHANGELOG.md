# Changelog

All notable changes to this repository are documented here. Versions follow Semantic Versioning.

## 1.1.0 - 2026-12-23

### Added

- Add an original `frontend-design` Agent Skill with a mandatory intake gate that asks for platform, technology stack, product task, control strategy, real assets and delivery scope before research.
- Add separate Web, Mobile and Desktop routes, design rules, component guidance, motion guidance and acceptance criteria. CSS px, iOS pt and Android dp remain platform-specific.
- Add independent Web, Mobile and Desktop `DESIGN.md` example templates.
- Integrate the collection's shadcn/ui, Radix, Tailwind, Motion, Magic UI, Inter and Lucide guidance with six additional Web UI/motion sources and Stringers' mobile guidance.
- Preserve official design-system values, licenses, source cards, media types and verification limits in progressive references.
- Add `THIRD_PARTY_NOTICES.md` with Stringers attribution and the full MIT notice.
- Add validation for nested Agent Skills, frontmatter, required platform resources and local Markdown links.

### Changed

- Generate the original Skill section in README through `scripts/build-docs.ps1`; derive the project count from repository data and keep flat card generation separate from nested Skills.
- Clarify CC BY 4.0 coverage for original Skill documentation and MIT coverage for original scripts.
- Expand `.gitignore` coverage for environment files, secrets, local configuration and build artifacts.
- Update package metadata and lockfile identity for the original Skill plus collection repository.

### Verification notes

- `npm run build:docs` passed and generated the 293-line README plus 73 unchanged top-level cards.
- Offline and full `npm run verify` passed for README, data, cards, Agent Skill resources and the workbook. The live run reported 72 star-drift warnings and no license-change or archived-repository errors; collection data was intentionally not refreshed.
- Independent read-only forward tests passed for the vague-request intake gate, an existing React Web product, and separate Expo/iOS plus Windows desktop routing. The intake retest also passed after clarifying cumulative questions and local video uploads.
- The collection data and `目录索引.xlsx` are intentionally unchanged by this feature.
- No browser, native simulator or desktop UI implementation is included; visual/runtime validation claims are limited to checks actually run and reported with the change.

### Known risks

- The pre-existing ExcelJS 4.4.0 dependency chain reports two high-severity findings involving `exceljs`/`unzipper` (installed `unzipper` 0.10.14) and one moderate `uuid` finding (installed 8.3.2) under `npm audit`. The suggested forced fix would downgrade ExcelJS to 1.7.0 and was not applied during this unrelated feature change.

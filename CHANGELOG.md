# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Upgraded the `loofah` dependency (pulled in by `rails-html-sanitizer`) to 2.25.3, with `nokogiri` 1.19.7, to pick up upstream fixes for URI sanitising
- Upgraded the `rexml` dependency (pulled in by `selenium-webdriver`) to 3.4.2 to pick up upstream fixes for parsing malformed XML
- Upgraded the `sqlite3` development dependency to `~> 2.10` (>= 2.10.2) to pick up upstream memory-safety and long-string fixes
- Bumped `design_system` to `~> 0.17.0`; HDI summary cards inherit the new `heading_level:` option
- The HDI layout's sidebar logo now links to the overridable `ds_root_path` instead of `main_app.root_path`
- Updated the code of conduct to Contributor Covenant 3.0
- Reworded the ADR template to avoid wording that alex flags

### Fixed

- `ds_alert` now HTML-escapes a plain string message (as the generic alert does) and renders block content unchanged, instead of filtering both through a narrow tag allowlist that dropped `<strong>`, `class` and other design system markup
- Fixed the HDI `PaginationRenderer` emitting ARIA attributes as a stringified Ruby hash (e.g. `aria="{:current=>...}"`)

### Added

- Added the Way of Working code of conduct and inclusive language pages
- Added alex inclusive language checks (`.alexrc`, `.alexignore` and an Inclusive Language GitHub workflow)
- Added grouped HDI sidebar navigation: items with an `options[:group]` label are rendered under collapsible (`<details>`) section headings
- Added the paragraph builder to mirror `design_system`'s `ds_paragraph`
- Added the inset text builder, inheriting the `NHS UK` implementation
- Added the grid builder, inheriting the generic implementation
- Added the code builder, inheriting the generic implementation
- Added the action link component
- Added the details component
- Added an adapter for Health Data Insight (HDI)

### Changed

- Upgraded the `sqlite3` development dependency to `~> 2.10` (>= 2.10.2) to pick up upstream memory-safety and long-string fixes
- Migrated HDI `code` and `fixed_elements` adapters from PORO builders to ViewComponents to match `design_system` 0.15.2; raised minimum Rails to 7.2
- Updated `design_system` dependency to `~> 0.15.2`
- Added HDI component tests for fixed elements and lead paragraph, mirroring `design_system` coverage
- Moved HDI breadcrumb home/divider icons from inline SVG markup into `hdi-frontend` CSS (`::before`), matching GOV.UK/NHS separators and `.hdi-back-link`
- Migrated remaining HDI PORO builders (`button`, `grid`, `paragraph`, `inset_text`, `link`, `notification`/`alert`, `summary_list`, `tab`, `table`, breadcrumbs) to ViewComponents to match `design_system` 0.15.1; empty subclasses inherit parent markup where HDI structure matches
- Made `FixedElements` an empty `NHS UK` subclass (caption-m comes from GOV.UK headings)
- Updated `design_system` dependency to `~> 0.15.1`
- Migrated the HDI `panel`, `callout`, `details`, `heading`, and `action_link` adapters from PORO builders to ViewComponents, and added `list` and `start_button` components, to match `design_system` 0.14.0 (no API change)
- Updated `render_notice` to accept `content_heading:` (replacing `header:`) and render it, matching the `design_system` 0.14.0 notification API
- Updated `render_alert` and `render_notice` signatures to match `design_system` 0.11.0+ API, adding block support and keyword arguments

[unreleased]: https://github.com/HealthDataInsight/structured_store/compare/...HEAD

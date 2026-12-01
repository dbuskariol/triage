# AGENTS.md

This file is the repository-wide operating guide for coding agents working on Triage. Direct user instructions always take precedence.

## Product state

Triage is a local-first AI-assisted GitHub personal-work triage app. It deliberately targets macOS 26 only; do not add availability branches or compatibility UI for older systems. Preserve its Core discovery/store/AI/engine boundaries and native Workspace views.

Preserve these baseline invariants:

- Native macOS 26 app built with Swift 6, SwiftUI, Observation, and AppKit only where Mac-specific behavior requires it.
- Local-first and privacy-preserving. Work, decisions, rules, topics, instructions, saved searches, and local feedback stay on the Mac in per-account SQLCipher vaults keyed in the Keychain. Do not add telemetry, analytics, advertising, tracking, or uploaded diagnostics.
- Read-only on GitHub. Triage never comments, approves, merges, or mutates GitHub state.
- Fail-closed Copilot boundary. Copilot is opt-in per organization and runs only through the authenticated `TriageCopilotXPC` service and `TriageCopilotHelper` Rust binary with fixed prompts (`triage`, `draft`, `suggest_rules`).
- Universal `arm64` and `x86_64` Developer ID distribution with Hardened Runtime, notarization, and Sparkle EdDSA update verification.
- Standard Mac windows, menus, Settings, menu-bar behavior, keyboard navigation, accessibility, appearance, and state restoration.
- Third-party dependencies require a concrete need. Sparkle and the version-locked GRDB/SQLCipher vault are the only baseline dependencies.

## Native Mac quality bar

“Native” is a product requirement, not just an implementation language. Triage should feel designed for macOS 26 rather than like a web, mobile, or cross-platform interface placed in a window.

- Prefer current Apple frameworks and system behavior: SwiftUI and Observation (`@Observable`) for interface state, AppKit only where Mac-specific control is needed, and standard system controls, menus, alerts, sheets, popovers, and panels.
- Use standard Mac structure: real windows and scenes, toolbars, sidebars, split views, lists, native search fields, menus, Settings, context menus, ShareLink, and state restoration.
- Respect window resizing, compact and expansive layouts, multiple displays, full screen, focus, first-responder behavior, appearance, accent color, increased contrast, and reduced motion.
- Keyboard use is first-class. Commands need conventional menu placement, discoverable shortcuts, correct enabled state, focus traversal, Escape/Return behavior, and the same result whether invoked from a button, menu item, shortcut, context menu, or accessibility action.
- Accessibility is part of the control contract. Preserve semantic roles and values, useful grouping and reading order, non-color status cues, and real button semantics rather than pointer-only tap gestures.
- Do not duplicate the same action or message in one context. Establish one visual primary action and one authoritative presentation of status, progress, validation, errors, and confirmation.
- Keep workspaces coherent across Briefing, Weekly Review, section lists, saved searches, Focus, menu bar, and Settings.

## Performance and resource discipline

- Keep SwiftUI invalidations narrow with `@Observable` and compact presentation values; avoid recomputing derived collections or sorting inside view bodies or inner comparator loops.
- Keep database, Keychain, network, and filesystem work off the main actor, and publish UI state on it.
- Cancel stale asynchronous work when account, organization, selection, search, or shutdown state changes; avoid untracked detached tasks.
- Prefer event-driven observation (GRDB value observation, `AsyncStream`, system notifications) over polling. Any repeating timer needs a clear cadence, owner, and teardown path.
- Keep GitHub discovery independent of Copilot availability so saved work and GitHub refreshes never block on Copilot sign-in or model listing.

## Repository map

- `Triage/Core`: contracts, GitHub personal-work discovery, GRDB store, AI triage, engine, rules, and presentation.
- `Triage/CopilotXPC`, `TriageCopilotXPC`, and `TriageCopilotHelper`: fail-closed authenticated Copilot boundary. Its inference operations are `triage`, `draft`, and `suggest_rules`, each with a fixed system prompt in the helper; adding another needs the same treatment in the Rust protocol, the XPC frame allowlist, and the Swift wire types.
- `Triage/Views`: SwiftUI workspace, detail, rules, settings, onboarding, and menu bar.
- `Triage/Models` and `Triage/Services`: app state, preferences, and platform services.
- `TriageTests`: deterministic unit tests.
- `Package.swift`: command-line compilation and test mirror.
- `Configuration`: bundle metadata.
- `Documentation`: architecture, handoff, performance, release notes, and release operations.
- `scripts`: app-specific build and verification helpers (Copilot Rust helper build, vendored GRDB/SQLCipher verification, XPC SwiftPM mirror check, GitHub API schema check, performance benchmarks).
- `.github/workflows`: thin callers to `dbuskariol/macos-release-kit` for CI and tag-driven releases.
- `Makefile`: standardized local dev entrypoint (`make build`, `make test`, `make run`, `make verify`, `make clean`).

## Working in the checkout

- Search before introducing abstractions or dependencies.
- Keep Swift 6 strict-concurrency checks clean. Avoid `@unchecked Sendable`, detached tasks, or global mutable state unless the safety argument is documented and tested.
- Prefer current Apple frameworks and system controls.
- Keep user-facing errors explicit and actionable.
- Add tests for behavior changes.
- Keep generated products and DerivedData outside the repository.
- Never commit signing keys, certificates, notarization credentials, or release secrets.
- Run `xcodegen generate` after adding or removing source files.
- Copilot wire fields must change in the Rust schema, the Swift Codable types, and the strict `CopilotWireSchema` allowlist together.
- Bump `TriageRules.promptVersion` when the built-in prompt changes materially; never make it user-editable.
- Keep observed database tables as rowid tables so live updates fire.
- Update `README.md` and `Documentation/` when behavior or settings change.

## Verification

Run:

```sh
make verify
```

This regenerates the Xcode project if needed, runs the Debug test suite, checks `git diff --check`, and builds an unsigned universal (`arm64` + `x86_64`) Release app. Use `make build`, `make test`, and `make run` for day-to-day development.

For UI changes, also exercise the built app with keyboard, pointer, VoiceOver semantics, resizing, light/dark appearance, and the menu bar.

## Release safety

Releases are tag-driven (`v<MARKETING_VERSION>`) through `dbuskariol/macos-release-kit` in GitHub Actions (`.github/workflows/release.yml`). Do not tag, push, publish, or rotate release credentials without explicit user approval.

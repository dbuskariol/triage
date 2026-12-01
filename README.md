# Triage

**Your GitHub work, prioritized by Copilot.** Triage is a native macOS app that finds every issue and pull request that involves you in an organization, asks GitHub Copilot what needs your attention and why, and gives you a calm, keyboard-driven Inbox of exactly that.

It is private by design: your data stays on your Mac in an encrypted database, Triage never changes anything on GitHub, and there is no telemetry.

> Native macOS 26 · Swift 6 · SwiftUI · Apple silicon and Intel

---

## Highlights

- **An Inbox you can trust.** Only work that needs your action or is worth a look. Everything else is sorted into *Waiting on Others* and *No Action Needed*.
- **Specific calls to action.** Every item says what to do and why now: *“@bob has waited 3 days for your review; CI is green.”*
- **Knows when you've handled it.** Comment, review, or push, and Copilot checks whether you completed its suggested step. Done work comes back only when someone *else* responds.
- **Your rules win.** Hide noisy repos or bots, keep critical work in the Inbox, and tell Copilot what matters to you in plain English.
- **Start the day with a Briefing.** What needs you, what's waited longest, quick wins, follow-ups to nudge, and what you finished today. End the week with a Weekly Review.
- **Get through it fast.** Focus mode works through a list one item at a time, Copilot drafts replies in your voice for you to edit and post, and effort estimates surface the quick wins.
- **Fast and fluid.** Mail-style keyboard navigation, saved searches, instant Done and Snooze, notifications and a Dock badge for what needs you.
- **Private and read-only.** Encrypted local storage, Keychain credentials, no analytics, no GitHub writes.

## How it works

```mermaid
flowchart LR
    A[GitHub search<br/>review requests, assigned,<br/>authored, mentions, comments] --> B[(Encrypted local store)]
    B --> C{Changed since<br/>last decision?}
    C -- yes --> D[Copilot triage<br/>batches of 10]
    D --> B
    B --> E[Your rules applied]
    E --> F[Inbox · Waiting · No Action · Done]
```

1. **Find.** On every refresh, Triage runs a handful of GitHub searches scoped to you (review requests, assignments, your PRs, recent mentions and comments). No organization-wide crawling.
2. **Store.** Results are saved in an encrypted SQLCipher database. The list appears immediately from saved data.
3. **Decide.** Only new or changed items go to Copilot, most urgent first. Copilot returns a disposition, priority, summary, next step, and reason for each.
4. **Apply your rules.** Hard rules are applied on top of Copilot's decision, instantly and deterministically.
5. **Repeat** on your chosen interval, or when you press ⌘R.

## Using Triage

### Briefing and Weekly Review

**Briefing** (⌘0) is the overview for the start of your day: counts of what needs your action, quick wins, and overdue follow-ups, then cards for *Needs Your Action*, *Waiting on You Longest*, *Quick Wins*, *Follow Up* (waiting on others with no movement), *New Since Yesterday*, and *Handled Today*. **Focus on What Needs You** works through the action items one at a time.

**Weekly Review** (⌘9) shows what you got through in the last 7 days, open work by repository, what's waited on you longest, and work that has gone quiet.

Both fill the window. Clicking an item opens it in its list with its details; **Show All** and the headline numbers open the filtered list behind them. **Back** and **Forward** (⌘[ ⌘]) return you, like Finder.

### Sections

| Section | What's in it |
|---|---|
| **Inbox** | Needs your action (●) or worth a look (○), ordered by Copilot's priority. |
| **Waiting on Others** | The next move belongs to someone else. |
| **No Action Needed** | FYI, stale, or informational. |
| **Analyzing** | Copilot's queue: new work, items being re-checked after new activity, and retries. |
| **Snoozed** | Work hidden until the time you chose; it returns sooner if someone responds. |
| **Muted** | Work you muted. It returns when someone @mentions you, requests your review, assigns you, or requests changes on your pull request (appears only when non-empty). |
| **Done** | Work you finished or that Triage marked *Handled by You*. Filter by how it was finished. |
| **Hidden by Rules** | Work your Hide rules match, with the rule that hid it (appears only when non-empty). |

A **blue dot** means unread: you haven't viewed the item since someone else last commented, reviewed, or pushed. Your own activity never marks work unread. An **orange flag** means Copilot says it needs your action. The Inbox shows how many items it holds, and any list with unread work adds a blue unread count. Times are compact (`25m`, `2h`, `5d`, `3mo`); hover for the exact date.

**Select several items** with ⌘-click, ⇧-click, or ⌘A to mark them done, snooze, restore, mark read or unread, open them on GitHub, or work through them in Focus, from the right-click menu, the Item menu, the keyboard, or the summary that replaces the detail panel.

Each row reads top to bottom in order of importance: **repository, number, and why it's yours**, then the **title**, then **Copilot's next step**, then any **blockers** (conflicts, failing checks, changes requested).

Select an item to see the full recommendation (including Copilot's effort estimate: *Quick*, *Under an hour*, or *Deep work*), pull request status, people, related work it references or is referenced by, the formatted description, and recent activity. **Group By** in the sort menu groups any list by effort, repository, or why it's yours.

### Focus

Focus (⇧⌘F, or the target button above the list) shows one item at a time from the current list. **J**/**K** move, **E** marks done, **S** snoozes until tomorrow, **O** opens on GitHub, and **Esc** exits. Items you finish anywhere drop out of the queue.

### Draft Reply

**Draft Reply…** (⌥⌘D) asks Copilot for a reply that accomplishes the item's next step, written as you and in your writing style. Edit it, then **Copy** or **Copy and Open on GitHub**. Triage never posts for you; bracketed placeholders such as *[ETA]* mark details only you can supply.

### Search

The search field at the top of the list filters instantly (⌘F). Type words to match titles, descriptions, comments, people, labels, and Copilot's notes, or use GitHub-style filters. Search, saved searches, and rules share one filter language:

| Filters | Examples |
|---|---|
| Places and people | `repo:acme/*` `author:dependabot[bot]` `assignee:@me` `commenter:github-actions[bot]` `reviewer:alice` `team:acme/core` `label:security` |
| Type and relationship | `is:pr` `is:issue` `is:draft` `is:review` `is:direct` `is:team` `is:assigned` `is:mine` `is:mentioned` `is:unread` `is:read` |
| Pull request status | `status:failing` `status:required-failing` `status:passing` `status:pending` `status:conflicts` `status:approved` `status:changes` · `check:build` `check:"unit tests":failing` (`failing` `passing` `pending` `skipped`) |
| Text | `title:release` `body:"approval required"` `comment:"approval required"` |
| Time and size | `updated:>14d` `created:<2w` `size:>500` |
| Copilot | `in:action` `in:inbox` `in:waiting` `in:none` `priority:high` `priority:>70` `effort:quick` · `signal:ci-failing` `signal:approval-gate` `signal:blocked-on-you` `signal:question-for-you` `signal:security` `signal:release-blocker` `signal:deadline` `signal:waiting-on-author` `signal:bot-noise` `signal:stale` · `topic:"Your topic"` |

Combine filters with spaces (all must match), `OR`, parentheses, and `-` to exclude: `is:review status:failing -author:@me`, or `repo:acme/* (label:security OR label:incident)`. Mistakes are explained under the field (“Unknown filter `stauts:`. Did you mean `status:`?”).

**Save** keeps the current search in the sidebar as a saved search that stays up to date across all your work. Type in the search field to narrow it further; right-click it to rename or delete.

Or pick filters from the **Filter** menu (⊜) beside the field; applied filters appear as chips you can click to remove. While searching, choose **This Section** or **All Work**; results across all work show which section they're in. Press **Esc** to clear the search, and Esc again (or Return) to go back to the list.

### Keyboard

| Action | Keys |
|---|---|
| Next / previous item | ↓ ↑ or J K, ⌥⌘↓ ⌥⌘↑ |
| Back / forward | ⌘[ ⌘] |
| Briefing / Weekly Review | ⌘0 / ⌘9 |
| Focus on the current list | ⇧⌘F |
| Draft reply | ⌥⌘D |
| Mark done (restore in Done) | E or ⌫, ⌘E |
| Snooze until tomorrow | S, ⇧⌘S |
| Mute until you're mentioned | M, ⇧⌘M |
| Mark as read or unread | U, ⇧⌘U |
| Mark all as read | ⌥⇧⌘U |
| Open on GitHub | ↩ or ⌘O, or double-click |
| Select several | ⌘-click, ⇧-click, ⇧↓ ⇧↑, ⌘A |
| Switch section | ⌘1 – ⌘8 |
| Refresh | ⌘R |
| Search | ⌘F |
| Create rule from item | ⌥⌘R |
| Settings | ⌘, |

Marking done or snoozing moves selection to the next item instantly.

## Copilot, rules, and instructions

Triage uses **three layers** you control, on top of a fixed built-in policy:

| Layer | What it does | When it applies |
|---|---|---|
| **Rules** | *When* a filter matches → *then* **Hide**, **Move** to a section, or **Rank** higher or lower. | Instantly, always. Rules override Copilot. Rules on GitHub facts that hide work also stop it being sent to Copilot. |
| **Instructions** | Plain-English guidance, e.g. *“Production incidents matter more than refactors.”* Up to 2,000 characters. | On the next analysis. Copilot re-checks affected work in the background. |
| **Topics** | Things Copilot should recognize, each a name and a plain-English description, e.g. *Compliance approvals: blocked on a FedRAMP or other compliance deployment approval.* Up to 20. | Copilot tags matching work on its next analysis; use `topic:"Compliance approvals"` in rules and search. |

A rule's *when* is a filter in the same language as [search](#search), so anything you can find you can act on:

| Rule | Effect |
|---|---|
| `is:team` → Rank lower (medium) | Team-wide review requests sit below the ones addressed to you. |
| `author:dependabot[bot] -status:failing` → Hide | Bot updates disappear unless their checks fail. |
| `is:review status:required-failing -author:@me` → Move to Waiting on Others | Reviews wait until required checks pass. |
| `signal:approval-gate` → Move to Waiting on Others | Work blocked on a deployment, release, or compliance approval waits until it clears. |
| `topic:"Compliance approvals"` → Hide | Anything Copilot tags with your topic stays out of the way. |

Rules apply in a fixed order: **Hide** wins; then the first matching **Move**; then all matching **Rank** rules add up (small ±10, medium ±20, large ±35, at most ±40 in total). *Move to Inbox* never downgrades work Copilot says needs your action. Hidden work goes to **Hidden by Rules**, never to the Inbox, Briefing, Weekly Review, notifications, or the menu bar. Settings flags Move rules that conflict.

### Suggested rules

Triage remembers, on this Mac only, how you handle its recommendations: work you mark done without opening, mute, snooze, leave unopened for a week, or say is *Not right?*. When it sees a pattern — say, you set aside 14 of 15 Dependabot updates — **Settings ▸ Rules ▸ Suggestions ▸ Suggest Rules** asks Copilot to turn it into a rule, with the evidence, Copilot's reasoning, and what the rule would match now. **Add Rule**, **Edit…**, or **Don't Suggest This**; nothing changes until you choose. When a pattern is strong, the Weekly Review mentions it, at most once a week.

### Why this rank

Click **Priority** on a recommendation to see exactly how it was ranked: Copilot's assessment, then a few fixed, explainable factors (asked to review directly +6, only through a team −6, waiting on you for 3+ days +4 or 7+ days +8, a required check failing on your pull request +6, mentioned since you last acted +5, no activity for a month −6; at most ±20 in total), then your Rank rules. To change how something ranks, add a Rank rule.

Create a rule from any item with **Create Rule…** (detail view, right-click, or ⌥⌘R). **Not right?** on a recommendation asks what should happen instead — *Don't show me work like this*, *Hide just this until I'm mentioned*, *Move work like this…*, or *Rank work like this…* — and opens the rule editor with that action chosen. The editor starts from the most specific thing about the item (something Copilot noticed, a failing check, then your relationship to it), offers its other filters — repository, author, failing checks, bot commenters, labels — as checkboxes, shows the filter as editable text with an **Add Filter** menu, and previews what the rule matches and where that work is now. **Settings ▸ Rules** groups rules into **Hide**, **Move**, and **Rank**, flags Move rules that conflict, and manages Topics and instructions. Rules from earlier versions are converted automatically; *Mute* rules become *Hide* rules. The recommendation shows which rules applied, what Copilot noticed, and how your instructions changed the decision.

The built-in prompt is intentionally not editable: it enforces the output format, treats GitHub content as untrusted (so text in an issue can't change your instructions), and improves with app updates. See [Architecture › Prompting](Documentation/ARCHITECTURE.md#prompting).

### Handled detection

When you act on an Inbox item (comment, review, or push), Copilot receives its previous next step plus what you did, and decides whether you handled it:

- **Handled** → moved to Done, labeled **Handled by You** with the evidence (*“You approved the PR and replied to @bob”*) and **Move Back to Inbox**.
- **Partially handled** → stays in the Inbox with an updated next step.

Your own activity never brings done work back; a reply, review, or push from someone else does. Turn automatic handling off in **Settings ▸ Inbox**.

## Settings

Open with ⌘, or **Settings** at the bottom of the sidebar.

| Tab | Options |
|---|---|
| **General** | Open at login · Show in menu bar · Show on launch (Briefing, Inbox, or where you left off) · Show scroll bars · Refresh every 2/5/10/15/30 min, hourly, or manually · Refresh when Triage becomes active · Privacy and local data · Keyboard reference |
| **Inbox** | Default sort and order · *Later Today* length · Morning snooze time (Tomorrow, In 3 Days, Next Week, In 7 Days) · When to suggest a follow-up · Mark work done when you handle it · Mark items as read immediately, after 2 seconds, or only manually |
| **Notifications** | Notify when work newly needs your action · Daily follow-up reminder · Quiet hours · Dock badge |
| **Accounts** | Connected GitHub accounts, their status, and when each personal access token expires · Replace a token in place · Which organization's work to show |
| **Copilot** | Status, account, runtime · Use Copilot for this organization · Model, reasoning effort, and long context (offered when the model supports them) · Re-analyze all · Draft Replies: the same model or a separate one, and your writing style |
| **Rules** | Suggestions, Hide / Move / Rank rules, Topics, Instructions for Copilot, and Learning, per organization |
| **Updates** | Automatic checks and installs · Current version · Check now |

## Privacy and security

- **Local-first.** Work, decisions, rules, topics, instructions, saved searches, and the history Triage learns from live in a SQLCipher database whose key is in your Keychain. Work not seen for 30 days and learning history older than 90 days are pruned; clear the history any time in **Settings ▸ Rules ▸ Learning**.
- **Read-only.** Triage only reads from GitHub. It never comments, approves, merges, or edits.
- **Copilot is opt-in per organization.** When on, Copilot receives titles, descriptions, recent comments, pull request status and checks, your instructions, and your topics for work involving you — and, only when you ask for rule suggestions, a summary of how you've handled recommendations with a few example items — through an isolated helper process with no tools, files, or network beyond the Copilot runtime.
- **No telemetry.** No analytics, tracking, advertising, or crash uploads.
- **Signed updates.** Developer ID signed, notarized, and Sparkle EdDSA-verified.

## Getting started

Download and open Triage (macOS 26 or later). The Setup Assistant walks you through everything in about two minutes:

1. **GitHub.** Connect with your browser, or a personal access token (see [GitHub access](#github-access)).
2. **Organization.** Choose whose work to show.
3. **Copilot.** Allow Copilot for the organization, install the verified runtime, and sign in.
4. **Notifications.** Allow notifications and the Dock badge, and choose what you hear about.
5. **Your Mac.** Open at login, the menu bar, and how often to check GitHub.

Only GitHub and an organization are required; everything else can be set up later in Settings. Run the assistant again anytime from **Help ▸ Setup Assistant**. When you finish, Triage opens your Briefing.

Requires a GitHub account with GitHub Copilot access for AI prioritization.

### GitHub access

Triage only reads from GitHub; it never posts, comments, or changes anything. Copilot signs in separately, so the token below is used only to find your work. The token sheet links to GitHub's token page with this access already selected.

| Token | What to select |
|---|---|
| **Fine-grained** (recommended) | Resource owner: your organization (it must allow fine-grained tokens, and may need to approve yours). Repository access: all repositories, or the ones you work in. Repository permissions, read-only: Metadata, Issues, Pull requests, Commit statuses, Contents, Actions. Organization permissions, read-only: Members. Fine-grained tokens can't read check runs, so Triage reads GitHub Actions jobs instead; without Actions, Triage still works but can't filter on checks by name. |
| **Classic** | Scopes `repo` and `read:org`. Classic tokens have no read-only scope for private repositories. If your organization uses SAML single sign-on, authorize the token for it. |

Triage shows each token's expiration in **Settings ▸ Accounts**, warns you a week before it expires, and lets you replace it without removing the account.

## Building from source

Requires Xcode 26, [XcodeGen](https://github.com/yonaskolb/XcodeGen), and a Rust toolchain (for the Copilot helper).

```sh
make build    # regenerate project.yml (if present) and build Debug for host arch
make test     # run the Xcode test suite (no signing required)
make run      # build and open the Debug app
make verify   # run tests, git diff --check, and an unsigned universal Release build
```

`swift test` runs the Swift unit tests from the command line via `Package.swift`, which mirrors the app target. The Xcode project (`project.yml` → `Triage.xcodeproj`) is the shipping definition.

### Project layout

| Path | Contents |
|---|---|
| `Triage/Core` | Contracts, GitHub discovery, encrypted store, Copilot decider, engine, rules, presentation |
| `Triage/Views` | SwiftUI: workspace, detail, rules, settings, onboarding, menu bar |
| `Triage/Models` | App state, navigation, preferences |
| `Triage/CopilotXPC`, `TriageCopilotXPC`, `TriageCopilotHelper` | The sandboxed Copilot boundary (Swift XPC service and Rust helper) |
| `Triage/Database`, `Triage/GitHub`, `Triage/Authentication` | Vaults and schema, GitHub clients, account connection |
| `TriageTests`, `TriageUITests` | Unit and UI tests |
| `Makefile`, `scripts`, `.github/workflows` | Standardized local dev commands, app-specific build/check helpers, and `macos-release-kit` CI/release workflows |

## Documentation

- [Architecture](Documentation/ARCHITECTURE.md): how the pieces fit, data model, prompting, observability
- [Releasing](Documentation/RELEASING.md): signing, notarization, Sparkle, and release automation
- [Performance](Documentation/PERFORMANCE.md): expected timings and how to measure them
- [Release notes](Documentation/RELEASE_NOTES.md)
- [Handoff](Documentation/HANDOFF.md) and [AGENTS.md](AGENTS.md): guidance for contributors and coding agents

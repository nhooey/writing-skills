---
name: writing-hygiene-declarative-statements
description: Load before writing or editing docs, code comments, skills, plan nodes, commit messages, pull request bodies, release notes, or replies. Classifies each artifact as a snapshot or a delta, states outcomes and before-to-after changes declaratively, and cuts narration and filler.
tags: [writing, style]
---

# Declarative statements

_Write every artifact as state: a snapshot says what is true, a delta says what became true (`before → after`), and neither narrates the steps that got there._

## Snapshot or delta: classify first

| Kind     | States                                  | Artifacts                                                   |
| -------- | --------------------------------------- | ----------------------------------------------------------- |
| Snapshot | What is true, read at any time          | Docs, code comments, `SKILL.md` files, plan end-state nodes |
| Delta    | What became true, read against a before | Commits, pull requests, turn replies, release notes         |

A snapshot read a year later must still be true or plainly wrong, never "true as of when it was written".
A delta is anchored to its change, so it states what changed from before to after.

## State, not steps

- **Snapshot:** `"Retries cap at 5"`, not `"we set retries to 5"`.
- **Delta:** `"Retries: 3 → 5, because the upstream rate-limits at 6/min"`, not `"I checked the logs and bumped retries"`.
- **Steps belong only where steps are the content:** a how-to, a runbook, or a plan's implementation node.

## Notation, postconditions, and semantic scope

- **Before → after notation:** write changed values as `key: old → new` (`timeout: 30s → 60s`, `default branch: main → trunk`), additions as `→ new`, and removals as `old →` (or state `"added"` and `"removed"` outright in a delta).
- **Checkable postconditions and invariants:** state outcomes as present-tense claims a test can check (`"after apply, every repository has a ruleset named default"`), never `"should work"`, `"improved"`, or `"cleaned up"`.
- **Semantic, not textual:** describe the behavior that changed (`"Requests with a BOM parse"`), not the edit (`"changed the regex on line 40"`).
  When nothing semantic changed, say `"formatting only"` and stop.

## Signal-to-noise and word lists

Cut filler that adds words without adding state:

- **Throat-clearing intros:** drop `"In this document we will…"`, `"Let's take a look at…"`, and `"Below is a summary of…"`.
- **Restated diffs and redundant closings:** skip file-by-file change inventories and closing paragraphs that repeat the opening.

Keep timeless-breaking words out of **snapshots**:

- `currently`, `now`, `new`, `no longer`, `existing`, `latest`
- `soon`, `yet`, `used to`, `previously`, `as of`
- dates and versions used as markers of when (`"since v3"`, `"in 2026"`)

Keep narration out of **deltas** (author and date are already recorded; `"now"` is fine only to mark the after side of a change):

- `I`, `we`, `this commit`, `this change`
- `tonight`, `today`, `this morning`, `yesterday`
- `"as requested by"` (put credit in a trailer or byline)

## Credit

The timeless word list follows the [Google developer documentation style guide's "Timeless documentation"](https://developers.google.com/style/timeless-documentation) page, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Related skills

When one of these applies and it's in your skill listing, load it without asking.
If it isn't in your listing, tell the user which skill is missing and ask whether to install it from the same collection this skill came from; don't apply it from memory.

- `writing-hygiene-information-shape`: turning a run of `before → after` changes into a list or table.
- `writing-hygiene-refer-by-canonical-label`: naming the things a delta changed by their canonical labels.
- `git-hygiene-commit-message-format`: commit message structure and length limits.
- `git-hygiene-no-history-in-tracked-files`: tracked files hold current state; history belongs in commit messages.

# Declarative statements

_Write every artifact as state: a snapshot says what is true, a delta says what became true (`before → after`), and neither narrates the steps that got there._

## Snapshot or delta

| Kind     | States                                  | Artifacts                                                   |
| -------- | --------------------------------------- | ----------------------------------------------------------- |
| Snapshot | What is true, read at any time          | Docs, code comments, `SKILL.md` files, plan end-state nodes |
| Delta    | What became true, read against a before | Commits, pull requests, turn replies, release notes         |

A snapshot read a year later must still be true or plainly wrong, never "true as of when it was written".
Steps belong only where steps are the content: a how-to, a runbook, or a plan's implementation node.

## Notation, postconditions, and semantic scope

- **Before → after notation:** write changed values as `key: old → new` (`timeout: 30s → 60s`), additions as `→ new`, and removals as `old →` (or state `"added"` and `"removed"` outright in a delta).
- **Checkable postconditions:** state outcomes as present-tense claims a test can verify (`"after apply, every repository has a ruleset named default"`), never `"should work"`, `"improved"`, or `"cleaned up"`.
- **Semantic, not textual:** describe the behavior that changed (`"Requests with a BOM parse"`), not the edit (`"changed the regex on line 40"`).
  When nothing semantic changed, say `"formatting only"` and stop.
- **Cut filler:** drop throat-clearing intros, file-by-file diff inventories, and closing paragraphs that repeat the opening.

## Word lists

Keep timeless-breaking words out of **snapshots**:

- `currently`, `now`, `new`, `no longer`, `existing`, `latest`
- `soon`, `yet`, `used to`, `previously`, `as of`
- dates and versions used as markers of when (`"since v3"`, `"in 2026"`)

Keep narration out of **deltas** (`"now"` is fine only to mark the after side of a change):

- `I`, `we`, `this commit`, `this change`
- `tonight`, `today`, `this morning`, `yesterday`
- `"as requested by"` (put credit in a trailer or byline)

## Credit

The timeless word list follows the [Google developer documentation style guide's "Timeless documentation"](https://developers.google.com/style/timeless-documentation) page, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

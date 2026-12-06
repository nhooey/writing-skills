---
tier: standard
min-era: 2024
---

# Worked examples

Concrete before/after patterns for the rules in [`references/`](../SKILL.md).

## Concrete context

```text
Before: Every later command needs the steps, so they must come from the plan and a snapshot alone.
After: `bumpwave status` and `bumpwave retry` rebuild the pull-request queue from `bumpwave.toml` and `.bumpwave/snapshot.json` alone, since `bumpwave run` may stop before opening every pull request.
```

## Hierarchy, counted groups, and margin markers

```text
Open pull requests (7):
- 🔴 checks failing (2)
- 🟡 waiting on review (3)
- 🟢 ready to merge (2)

Yours (4)
- 🔴 Bump the parser to 4.0
- 🟡 Cache the index between runs
- 🟢 Drop the legacy flag

Platform team (3)
- 🔴 Pin the base image
- 🟡 Retry flaky uploads
- 🟢 Rename the config key
```

## Comparison table with uniform properties pulled out

```markdown
| Manager                             | License     | Self-hostable                | Family plan         |
| ----------------------------------- | ----------- | ---------------------------- | ------------------- |
| [Bitwarden](https://bitwarden.com/) | GPL-3.0     | ✅<br/>Official Docker image | ✅<br/>$40/yr for 6 |
| [1Password](https://1password.com/) | Proprietary | ❌                           | ✅<br/>$60/yr for 5 |
| [KeePassXC](https://keepassxc.org/) | GPL-2.0+    | ✅<br/>Local-file database   | ❌<br/>Single-user  |

Shared by all three: Linux, macOS, and Windows desktop apps; TOTP code generation.
```

## Progressive disclosure (four layers with folds)

```text
Dependency update (dry run, 12/12 services checked, nothing changed): 2 fail to build, 2 need a decision, 8 need nothing.

Fails to build (2)
- catalog: parser 4.0 removes `parse_legacy` (3 files)
- reports: parser 4.0 removes `parse_legacy` (1 file)

Needs a decision: major version (2)
- gateway: router 6
- payments: router 6

▸ Patch updates, safe to apply (4)
▸ Already current (4)
▸ Full run log, 212 lines
```

## Refer by canonical label and pinned SHA permalink

```markdown
Before: Per the 2026-10-16 comment, item 3 in docs/adr/0007.md is done; see client.py for the retry fix above.
After: Per [the maintainer's reply agreeing to Q2 (2026-10-16)](https://github.com/acme/widget/issues/190#issuecomment-123456), "Add `--dry-run`" (item 3) in ["ADR 7: Store sessions in Redis"](docs/adr/0007.md) is done; backoff resets in [`send_with_retry`](https://github.com/acme/widget/blob/4f2c9e1a7b3d5e8f0a1c2b3d4e5f6a7b8c9d0e1f/client.py#L42-L58).
```

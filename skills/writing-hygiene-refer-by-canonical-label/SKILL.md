---
name: writing-hygiene-refer-by-canonical-label
description: Load before writing or editing plan nodes, reports, pull request bodies, READMEs, commit messages, issues, or replies that mention a file, document, person, event, list item, or code. Names each by one canonical readable label with machine IDs in parentheses and links code by pinned commit-SHA permalinks.
tags: [writing, style]
---

# Refer by canonical label

_Each thing defined elsewhere has one canonical readable label, used word for word every time, with its machine identifiers in parentheses after it and a link when it has an address._

## Choosing and using the label

- **Use the label the reader sees where they would look:** a document's title (or filename if untitled), a section's heading, a person's name, an issue or pull request's title, a commit's subject.
  When nothing has a title, coin a short descriptive name at first mention and keep it verbatim throughout.
- **Machine IDs in parentheses after the label:** place paths, numbers, branch names, SHAs, and dates in parentheses after the readable label, never in its place (`"Add --dry-run" (item 3)`, not `"item 3"`).
  Exception: GitHub issues, pull requests, and commits lead with `#N` or the short SHA (`#206 "Fix copy test on macOS…"`), as `github-hygiene-refer-to-issues-and-pull-requests` specifies.
- **Truncate only at a word boundary with `…`:** never paraphrase, abbreviate, or reorder a canonical label so the reader can search for its exact words.
- **Expand acronyms at first use:** write the acronym followed by its expansion in parentheses (`CRP (C-reactive protein)`).
- **Name events by what happened plus date:** `"the maintainer's reply agreeing to Q2 (2026-10-16)"`, not `"the 2026-10-16 comment"`.
- **Link anything with an address:** make the canonical label clickable to its URL, repository path, or message permalink.
- **No vague pointers back:** replace `"the fix above"`, `"those PRs"`, `"that branch"`, or `"two turns ago"` with the canonical label.

## Pointing at code

Describe what a change achieves and why; never repeat the diff as a file-by-file or commit-by-commit inventory.
When a specific spot in code matters, link its file and line range with a permalink pinned to a full commit SHA (`https://github.com/<owner>/<repo>/blob/<sha>/<path>#L10-L20`), using the function, setting, or file name as the link text.
Use a branch link (`blob/<branch>/<path>`) only when intentionally pointing at the moving tip.

```markdown
Before: Per the 2026-10-16 comment, item 3 in docs/adr/0007.md is done; see client.py for the retry fix above.
After: Per [the maintainer's reply agreeing to Q2 (2026-10-16)](https://github.com/acme/widget/issues/190#issuecomment-123456), "Add `--dry-run`" (item 3) in ["ADR 7: Store sessions in Redis"](docs/adr/0007.md) is done; backoff resets in [`send_with_retry`](https://github.com/acme/widget/blob/4f2c9e1a7b3d5e8f0a1c2b3d4e5f6a7b8c9d0e1f/client.py#L42-L58).
```

## Your preferences

!`cat "${CLAUDE_SKILL_DIR}/../writing-hygiene-refer-by-canonical-label.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene-refer-by-canonical-label.preferences.md" 2>/dev/null || true`

If your agent doesn't run the line above, read `writing-hygiene-refer-by-canonical-label.preferences.md` next to this skill's folder, then `.agents/skills/writing-hygiene-refer-by-canonical-label.preferences.md` in the project.
A project's file overrides the user's, and the user's overrides this skill's defaults.

## Related skills

When one of these applies and it's in your skill listing, load it without asking.
If it isn't in your listing, tell the user which skill is missing and ask whether to install it from the same collection this skill came from; don't apply it from memory.

- `github-hygiene-refer-to-issues-and-pull-requests`: exact formats for GitHub issues, pull requests, commits, and branches.
- `writing-hygiene-concrete-context`: qualifying ambiguous terms and keeping one term per concept.
- `git-hygiene-commit-message-format`: cutting diff paraphrases from commit bodies.
- `coding-agent-skill-references`: the preferences files this skill reads.

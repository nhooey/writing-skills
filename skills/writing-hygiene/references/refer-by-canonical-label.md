# Refer by canonical label

_Refer to each thing by one canonical readable label verbatim, with machine IDs in parentheses after it and a link when it has an address._

## Labels and links

- **Use the visible title:** a document's title (or filename if untitled), section heading, person's name, issue or pull request title, or commit subject; if untitled, coin a short descriptive name at first mention and keep it verbatim.
- **Machine IDs in parentheses after the label:** place paths, numbers, branch names, SHAs, and dates in parentheses after the label (`"Add --dry-run" (item 3)`, not `"item 3"`).
  Exception: GitHub issues, pull requests, and commits lead with `#N` or the short SHA (`#206 "Fix copy test on macOS…"`), per `github-pull-requests`.
- **Exact words only:** truncate only at a word boundary with `…`; never paraphrase, abbreviate, or reorder a canonical label.
- **Expand acronyms at first use:** `CRP (C-reactive protein)`.
- **Name events by what happened plus date:** `"the maintainer's reply agreeing to Q2 (2026-10-16)"`, not `"the 2026-10-16 comment"`.
- **Link anything with an address:** make the canonical label clickable to its URL, repository path, or message permalink.
- **No vague pointers back:** replace `"the fix above"`, `"those PRs"`, `"that branch"`, or `"two turns ago"` with the canonical label.

## Pointing at code

Describe what a change achieves and why; never repeat the diff as a file-by-file or commit-by-commit inventory.
When a specific spot in code matters, link its file and line range with a permalink pinned to a full commit SHA (`https://github.com/<owner>/<repo>/blob/<sha>/<path>#L10-L20`), using the function, setting, or file name as the link text.
Use a branch link (`blob/<branch>/<path>`) only when intentionally pointing at the moving tip.

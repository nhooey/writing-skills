---
name: writing-hygiene-concrete-context
description: Load before writing or editing a commit message, PR body, GitHub issue, report, message to another project, subagent brief or reply. Opens with what the project does and which part the change concerns, before any mechanism, and names every file, command, flag, field and value instead of pointing at it, with an example input for each behaviour. Also for "add context", "I can't follow this" or "be concrete".
tags: [writing, style]
---

# Concrete context

_Open with what the project is and which part of it the text concerns, then name every thing the text mentions, so a reader who has never seen the repository can follow each sentence._

The writer of a commit message or report has the whole project in their head, and the reader often has none of it.
A text that starts at the mechanism, such as "the parser folds a merge key's mapping into its parent while it builds the marked tree", makes the reader guess what the parser is for, what a marked tree is and why folding matters.
A text that points instead of naming, such as "every later command needs the steps", makes the reader guess which commands and what a step is.
Each guess is a place the reader stops, or reads on with the wrong picture.

The two rules below fix the two failures.

## Context first

Open with what the project or system does, in a sentence or two.
Then say which part of it this change or report concerns, and why that part matters to someone using it.
Only then describe the mechanism.

**Why:** a mechanism makes sense only against the job it does.
A reader who knows the job can judge the change; a reader who doesn't can only take it on trust.
A commit message is read years later by someone who arrived from `git blame`, and an issue or a message to another project is read by someone who has never seen the repository, so neither can count on the reader knowing the project.

**The test:** after the first paragraph, a reader who has never seen the repository can say what the thing is and what changed.

### Before

```text
Fold merge keys after marking

The YAML parser folds a merge key's mapping into its parent while it
builds the marked tree, so a merged value carries the anchor's mark.
Folding after marking keeps the merge's own mark.
```

### After

```text
Report a merged config value at the line that merged it

bumpwave bumps a dependency's version across many repositories, and
reads each repository's settings from its `.bumpwave.yaml`. An invalid
setting is reported with the line that set it, such as
`.bumpwave.yaml:14: schedule: "weekly-ish" is not a schedule`, so the
repository's owner can find it.

A setting taken from a shared block through a YAML merge key, such as
`<<: *defaults` on line 14 pulling in a `&defaults` block on line 3,
was reported at line 3, a block the owner may not have written. The
YAML parser folds the block into the section that merges it while it
records each value's line, so the merged value kept line 3. Folding
after the lines are recorded keeps line 14.
```

The first paragraph says what bumpwave is and why the line numbers matter, so the mechanism in the second paragraph has a job to be judged against.
"The marked tree" was a term the project coined; the rewrite says what it holds, each value's line, and drops the coined name, since nothing else in the message uses it.

### Checklist

- The first sentence says what the project or system does.
- The first paragraph says which part of it the text concerns, and what a person using that part sees.
- No mechanism comes before the reader knows what it is for.
- The amount of context fits the reader: a commit message, an issue, a message to another project or a subagent brief starts from nothing, while a reply in a conversation can lean on what the conversation already established.

## Name, don't point

Every reference names its thing:

- a file by its path, such as `.bumpwave/snapshot.json`;
- a command with its arguments, such as `bumpwave retry api`;
- a flag with its value, such as `--max-open 5`;
- a config key with its value, such as `schedule = "weekly"`;
- a function or field by its name, such as `parse_schedule` or `lockedVersion`.

A term the project coined is defined at its first use, or replaced by what it means.
A behaviour is shown with an example input and what happens to it.

**Why:** a pointer such as "later commands", "the shape", "the rule", "the fix above" or "inputs it doesn't model" is clear to the writer, who knows what it points at, and empty to everyone else.
A name lets the reader search for the thing, and an example lets them check the claim against their own case.

**The test:** each sentence still makes sense read alone, out of the text around it.

`writing-hygiene-refer-by-canonical-label` sets the format of each label, for files, pull requests, people, events and earlier messages, and `github-hygiene-refer-to-issues-and-pull-requests` sets it for issues, pull requests and commits.
This rule asks only that a thing be named at all, rather than pointed at.

### Before

```text
Build the steps from the plan and the snapshot

Every later command needs the steps, so they must come from the plan
and a snapshot alone. Replaying the journal, as the fix above did,
broke on inputs it doesn't model.
```

### After

```text
Build the steps from the plan file and the snapshot

`bumpwave run` opens one pull request per repository to bump a
dependency; each of those pull requests is a step. `bumpwave status`
and `bumpwave retry` read the steps after `run` has stopped, so they
build the list from two files alone: the plan file, `bumpwave.toml`,
which names the dependency and the repositories, and the snapshot,
`.bumpwave/snapshot.json`, which records each repository's locked
version when `run` started.

Building the list by replaying `.bumpwave/journal.jsonl` left out
each repository `run` never reached. For example, with
`repositories = ["api", "web"]` in `bumpwave.toml` and a run stopped
after `api`, `bumpwave status` listed `api` alone; it now lists `web`
as not started.
```

"Every later command" became `bumpwave status` and `bumpwave retry`, "the steps" became one pull request per repository, and "the plan" and "a snapshot" became two named files with what each holds.
"The fix above" and "inputs it doesn't model" became the one input that failed, shown as an example.

### Checklist

- Each "it", "this", "those", "the rule" and "the shape" is replaced by the name of what it points at.
- Each file, command, flag, key, function and field is named, in backticks.
- Each term the project coined is defined at its first use.
- Each behaviour has an example input and what happens to it.
- Read alone, each sentence still says something a reader can check.

## When to apply

- Writing a commit message, a pull request body, a GitHub issue, a report, a message to another project, a subagent brief or a reply.
- Reviewing one of those that opens on mechanism, or that points with "later", "above", "the rule" or "the shape".
- The user says they can't follow a text, or asks for context or for it to be concrete.

## Your preferences

!`cat "$(dirname "${CLAUDE_SKILL_DIR}")/writing-hygiene-concrete-context.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene-concrete-context.preferences.md" 2>/dev/null || true`

If your agent doesn't run the line above, read these files yourself if they
exist: `writing-hygiene-concrete-context.preferences.md` next to this skill's folder, then
`.agents/skills/writing-hygiene-concrete-context.preferences.md` in the project. A project's
file overrides the user's, and the user's overrides this skill's defaults.

## Related skills

When one of these applies and it's in your skill listing, load it
without asking. If it isn't in your listing, tell the user which skill is
missing and ask whether to install it from the same collection this skill
came from; don't apply it from memory.

- `writing-hygiene-refer-by-canonical-label`: the format of each label once a thing is named, for files, branches, people, events and earlier messages.
- `github-hygiene-refer-to-issues-and-pull-requests`: the format of a reference to an issue, pull request or commit.
- `writing-hygiene-progressive-disclosure`: the layers of a long document; the context goes in the first, with the summary.
- `writing-hygiene-declarative-statements`: the context states what is true and what became true, never the steps the writer took.
- `git-hygiene-commit-message-format`: the rest of a commit message's rules, of which an opening with context is part of the body's why.
- `github-hygiene-pull-request-mirrors-commit`: the PR body is the commit body, so the commit's context opens the PR too.
- `coding-agent-skill-references`: the preferences files this skill reads.

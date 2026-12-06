# Information shape

_Match the shape of the writing to the structure of the data._

## Choosing a shape

| Content structure                                                      | Default shape                            | Plain-text or terminal fallback             |
| ---------------------------------------------------------------------- | ---------------------------------------- | ------------------------------------------- |
| Cause, argument, or narrative                                          | Prose                                    | Prose                                       |
| Three or more parallel items or steps                                  | Bulleted or numbered list                | Bulleted or numbered list                   |
| Two or more items across shared properties, or many label → value rows | Table                                    | Boxed table or aligned list                 |
| Graphs, flows, state machines, or sequences                            | Mermaid diagram                          | Indented list or short prose                |
| Risks, warnings, or load-bearing caveats                               | Callout (`> [!WARNING]`, `> [!CAUTION]`) | Bold lead-in (`**Warning:**`) or blockquote |

Reshape prose-heavy source or reference material on the first pass instead of mirroring its layout.

## Lists

Convert an inline run of three or more parallel items into a flat or nested list regardless of separator (commas, semicolons, slashes, `·`, or `<br/>`), including in code that prints Markdown reports, CLI summaries, or pull request bodies.

- **Scannable lead-ins:** open multi-part items with a bold label (`- **Label:** detail`), move parentheticals or "such as" tails to child bullets, and keep sibling grammar parallel.
- **Leave inline when:** clauses form genuine narrative, there are only two items, it is a short inline sequence (`"clone, build, run"`), or it sits in a single dense line or Markdown table cell (`<br/>`).

## Tables

Use a table for comparing two or more items across shared properties, or for long reference sets of parallel label → value rows; leave short 2–3 row sets, single items, sequences, and paragraph-length cells as prose or a list.

- **Items in rows, named first:** put each item in a row with its linked canonical name in column 1; transpose to items-as-columns only for 2–3 items across 6+ properties.
- **Differing columns only:** keep 4–8 load-bearing columns that at least half the items share and whose values actually separate them.
- **Pull uniform properties out:** move properties every item shares or lacks into a `"Shared by all: …"` or `"None of these: …"` line below the table.
- **One main table:** merge fragmented tables unless dimensions are orthogonal, fill every cell (`—` or `N/A` when absent), normalize units down each column, and place caveats below the table.

## Diagrams and callouts

- **Mermaid diagrams:** use where relationships branch, loop, or cross boundaries in Mermaid-capable media; replace with an indented list or short prose in terminals or plain text.
- **Callouts:** reserve for genuine hazards, breaking changes, and caveats; stacking several on one screen flattens their signal.

# Time strategy: how Claude logs moments

The user tells Claude, in chat, about moments that made them feel **lonely** or **loved**. Claude saves each one. Keep it simple: no daily log, no questionnaire.

## Where moments go
Claude artifact "Connection and alone time", slug `7d82be69-19b1-4630-bf19-877eddd2f726`, via the claude-artifacts db tools.
- One document per moment: `moments/<YYYY-MM-DD>-<HHMM>-<short-slug>`, written with `set`.
- Categories are private, in `settings/tags` (`lonely`, `loved`). Read it and reuse those exact names. If nothing fits, add a short new category there.

## Fields
| field | meaning |
|---|---|
| `kind` | `"lonely"`, `"loved"`, or `"people"` (real time spent with people: no tag or strength needed, put who/what and rough hours in `text`) |
| `date` | `YYYY-MM-DD`, the user's local date |
| `text` | the moment in the user's own words, lightly trimmed |
| `tag` | one category from `settings/tags` |
| `strength` | 1–5; use the number they give, otherwise estimate from their words and say so |
| `savedAt` | ISO timestamp |

One message can hold several moments; save each one. Don't ask follow-up questions unless kind or meaning is truly unclear. Indecision unsettles the user, so keep replies short and concrete.

After saving, reply in one line with what was saved, and end every reply with the link: https://claude.ai/artifact/GVvHZHdidf6QUYbjLUx2Fo

`people` moments let the page show how many days alone the user usually goes before a lonely moment. Log one whenever they mention real time with people.

Insights and open questions live in `settings/notes` (`insights`, `questions`); add to them when the user states something they've learned about themselves.

When asked for patterns, read `moments` with `db_list` and say what hits hardest, what lifts most, and one concrete thing to do or avoid this week.

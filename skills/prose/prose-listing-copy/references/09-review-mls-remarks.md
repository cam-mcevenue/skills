# Review the MLS Remarks

A fresh agent checks the MLS Remarks against the final Feature Sheet they were cut from, and lists problems in `09-review-mls-remarks.md`. It reports; it doesn't rewrite.

1. Dispatch a subagent with the prompt below, filled in. Pass paths only, not this conversation.
2. Write its return to `09-review-mls-remarks.md`.
3. Walk the operator through it. They decide what to fix. Apply accepted fixes to `08-draft-mls-remarks.md`.
4. Once the operator approves, write `final-mls-remarks.md`: the remarks under `## Description`, nothing else.

**Done when** the operator has ruled on every problem, approves `09-review-mls-remarks.md`, and `final-mls-remarks.md` is written.

## Prompt for the review agent

> Review the MLS Remarks in `<folder>/08-draft-mls-remarks.md`, cut from the final Feature Sheet in `<folder>/final-feature-sheet.md`. Read `<folder>/04-brief.md` for the Hook and Emphasis. Read the Vocabulary in [[prose-listing-copy]] for the terms below, and `work/prose/_ai-docs/listings/`'s `STRUCTURE.md`, `CONVENTIONS.md` and `HARD-RULES.md` for the character limit, Conventions and Hard Rules. Read the Style named in `04-brief.md` and the voice the listings `CONVENTIONS.md` names, for their Avoid Lists.
>
> Run every one of these checks:
>
> 1. **Length**: count the characters with a script, including spaces and line breaks. Report the count against the limit.
> 2. **Kept**: the Hook and every Emphasis item survive the cut.
> 3. **Faithful**: every claim appears in the Feature Sheet; the cut added nothing new.
> 4. **Reads whole**: cuts left no broken sentences, dangling references or abrupt jumps; shorthand reads naturally.
> 5. **Rules**: every Hard Rule, every listings Convention, every Avoid List.
>
> Return a numbered list. Each item: the exact quoted text, the check it fails, and a suggested fix. If a check finds nothing, say so in one line. Don't rewrite the remarks.

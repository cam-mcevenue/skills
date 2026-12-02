# Review the Feature Sheet

A fresh agent reads the Feature Sheet cold, the way a buyer would, and lists problems in `07-review-feature-sheet.md`. It reports; it doesn't rewrite.

1. Dispatch a subagent with the prompt below, filled in. Pass paths only, not this conversation.
2. Write its return to `07-review-feature-sheet.md`.
3. Walk the operator through it. They decide what to fix. Apply accepted fixes to `06-draft-feature-sheet.md`; offer another review if the fixes were substantial.
4. Once the operator approves, write `final-feature-sheet.md`: the chosen headline under `## Headline` and the description under `## Description`, nothing else. This is the Feature Sheet from here on.

**Done when** the operator has ruled on every problem, approves `07-review-feature-sheet.md`, and `final-feature-sheet.md` is written.

## Prompt for the review agent

> Review the Feature Sheet in `<folder>/06-draft-feature-sheet.md`. Read `<folder>/01-intake.md` through `05-outline.md` for what's true and what was agreed. Read the Vocabulary in [[prose-listing-copy]] for the terms below. Read `work/prose/_ai-docs/ROUTER.md`, `work/prose/_ai-docs/GLOSSARY.md`, every file `work/prose/_ai-docs/listings/ROUTER.md` lists, the Style named in `04-brief.md`, and the voice the listings `CONVENTIONS.md` names.
>
> Run every one of these checks:
>
> 1. **Facts**: every claim traces to a Fact in `01-intake.md` or a confirmed (`✔`/`✎`) Finding in `02-research.md`.
> 2. **Brief**: the Hook leads; every Emphasis item is present; the copy speaks to the Audience.
> 3. **Outline**: the copy follows it paragraph by paragraph.
> 4. **Rules**: every Hard Rule, every Convention (the voice's, the listings', the Style's), every Avoid List.
> 5. **Flow**: per the Style. Words repeated in nearby sentences; paragraphs that read like lists; sentences tacked on.
> 6. **Machine tells**: filler intensifiers ("genuinely", "truly"), reflexive groups of three, superlatives with no Fact behind them, stock real-estate phrasing.
>
> Return a numbered list. Each item: the exact quoted text, the check and the rule or Fact it fails, and a suggested fix. If a check finds nothing, say so in one line. Don't rewrite the copy.

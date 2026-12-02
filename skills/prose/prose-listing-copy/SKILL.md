---
name: prose-listing-copy
description: "Write a real estate listing's Feature Sheet and MLS Remarks, one approved step at a time, resuming wherever the listing's folder left off."
disable-model-invocation: true
---

# Writing listing copy

Turns a property into its Feature Sheet and MLS Remarks in nine steps. Each step writes one file in the listing's folder, reads every earlier file, and ends on the operator's approval. Context builds up in the folder, so any agent can pick up where another stopped.

## Docs

Everything about the business lives in `work/prose/_ai-docs/`: the listings content type in `listings/`, and the voice its `CONVENTIONS.md` names. Once setup has run, read `work/prose/_ai-docs/ROUTER.md`, `work/prose/_ai-docs/GLOSSARY.md` and `work/prose/_ai-docs/listings/ROUTER.md` before any step. Each step's reference names the files it needs from there.

## Vocabulary

**Campaign**: every written piece for one listing: the Feature Sheet, the MLS Remarks, and any social posts and ads. What to lead with and what to highlight are settled once, in the Brief, so every piece says the same thing about the property.

**Feature Sheet**: the full written copy for a listing, with everything worth saying about the property. Every other piece in the Campaign is cut or adapted from it.

**MLS Remarks**: the public remarks field on MLS: the Feature Sheet cut to the board's character limit, with shorthand allowed.

**Fact**: something true about the property, stated by the operator as their own knowledge, or a Finding they confirmed. Only Facts reach the copy; memory and guesswork never do.

**Finding**: something that might be true about the location, a condo's building, or a red flag on public record at the address, from web research or research the operator pasted from elsewhere. Everything about the property itself comes from the operator. It carries a source and a confidence, **High** (an official or primary source, or two independent ones) or **Low** (one secondary source, inferred, or possibly dated). A Finding becomes a Fact only when the operator confirms it.

**Selection**: every Fact marked **Candidate** (may appear in the copy), **Context** (informs claims, never appears), or **Omit**.

**Brief**: the strategy, settled with the operator before any prose:
- **Main Draw**: what mainly sells the property: Location, Property, or Both.
- **Hook**: the single best highlight within the Main Draw. The copy opens on it.
- **Audience**: who it's for, named specifically.
- **Emphasis**: the few Candidates that get the most weight after the Hook.
- **Style**: which of the listings Styles to write in.

**Outline**: the paragraph-by-paragraph plan agreed after the Brief: each paragraph's job and the Candidates that land in it, in order. Its labels never appear in the copy.

## The listing folder

`work/prose/listings/<slug>/`, where the slug is the address in lowercase with hyphens, unit last: `45-southport-st-1007`. Each step writes the file named after its reference:

| Step | Reference and file |
|---|---|
| Intake | [01-intake.md](references/01-intake.md), plus `images/`, and `01-intake-questionnaire.md` when answered by questionnaire |
| Research | [02-research.md](references/02-research.md) |
| Selection | [03-selection.md](references/03-selection.md) |
| Brief | [04-brief.md](references/04-brief.md) |
| Outline | [05-outline.md](references/05-outline.md) |
| Draft the Feature Sheet | [06-draft-feature-sheet.md](references/06-draft-feature-sheet.md) |
| Review the Feature Sheet | [07-review-feature-sheet.md](references/07-review-feature-sheet.md), then `final-feature-sheet.md` on approval |
| Draft the MLS Remarks | [08-draft-mls-remarks.md](references/08-draft-mls-remarks.md) |
| Review the MLS Remarks | [09-review-mls-remarks.md](references/09-review-mls-remarks.md), then `final-mls-remarks.md` on approval |

Every file except the two final files opens with frontmatter holding `status:`

- `draft`: written, not yet approved. Every file starts here.
- `approved`: the operator approved it. Set it only on their word.
- `stale`: an earlier step was redone after this file was approved.
- `skipped`: Research only, when the operator declines it.

The final files hold only the approved copy, under the sections the steps name. Later steps read them, never the drafts.

Until `06-draft-feature-sheet.md`, every file is terse bullets: one fact or decision per line, no prose, no filler. The operator skims these to agree before any prose exists.

## Find the step

1. If `work/prose/_ai-docs/listings/` doesn't exist, set it up first: read [references/00-setup.md](references/00-setup.md).
2. If the operator named a step ("redo the Brief"), that is the step.
3. Otherwise, walk the table in order: the first file that is missing, `draft` or `stale` is the step. `approved` and `skipped` count as done.
4. Read that step's reference in full and every earlier file in the folder, then work through the reference.

When the step's file is approved, set `status: approved`, name the next step, and stop. Once `09-review-mls-remarks.md` is approved, the next step is Finish.

## Finish

When the operator says the listing is published, link both final files, with the address, from `examples/listings/INDEX.md` in the voice the listings `CONVENTIONS.md` names. A linked listing is done.

## Redo a step

Before rewriting an approved file, tell the operator which later files the redo makes stale, by name. Once they confirm, set those files to `status: stale`. Rebuild each stale file from its old version: keep what still holds under the new earlier files, and ask about what changed. A stale review step rewrites its final file when it's approved again.

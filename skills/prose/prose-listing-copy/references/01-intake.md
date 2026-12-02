# Intake

Gathers what's true about the property into `01-intake.md`, section by section, in conversation or by questionnaire.

**Reads:** `ai-docs/prose/listings/INTAKE.md`, for the property types and the sections to ask.

## 1. Key questions

Ask these four in one short message:

1. The full address, including unit
2. Property type, from the types in `INTAKE.md`
3. Sale or lease
4. Photos and floor plan: available now, coming later, or none

Then set up:

- In a git repo, check for uncommitted changes (ask before going on if there are any), then create and switch to the branch `listing/<slug>` from the default branch.
- Create the listing folder and its `images/` folder. Ask for photos and the floor plan to be saved there.
- Photos stay out of git: if the repo's `.gitignore` lacks `listings/*/images/`, add it.

## 2. How to answer

Offer the operator the choice:

- **Conversation**: one section per message, in `INTAKE.md`'s order. When photos are in `images/`, open each section with what you see in them, as Findings to confirm ("From the photos: galley kitchen, white cabinets, looks dated. Right?"). End each section with "Anything else here?"
- **Questionnaire**: fill in the template of [[to-questionnaire]], with the operator (or whoever helps them) as recipient, `INTAKE.md`'s sections as its themes, and `01-intake.md` as the output path. Put `intake: questionnaire` in the frontmatter, open the document with a **Seen in photos** list for the operator to confirm, then stop: the operator fills it in at their own pace.

When `01-intake.md` has `intake: questionnaire`: if its answers are filled in, turn them into Facts (step 4) and remove the marker; if not, tell the operator the questionnaire is still waiting, and stop.

## 3. Sections

Ask the sections of `INTAKE.md` that apply to the property type and transaction, in its order. Open the Neighbourhood section with a choice: answer it, or leave it all for Research.

## 4. Record

1. Sort what comes back by source:
   - **Fact**: something the operator states as their own knowledge. Goes in `01-intake.md`.
   - **Finding**: anything else: research the operator pasted from elsewhere, and everything you see in the photos (its source is the photo's filename). Goes in `02-research.md`, created with `status: draft`, for the Research step to confirm.
2. Write `01-intake.md` under the same section headings: the key answers first, then one Fact per line.
3. List the gaps: each section item with no Fact yet. Ask about them once more.

**Done when** every section item is a Fact, marked unknown by the operator, or deliberately skipped, and the operator approves `01-intake.md`.

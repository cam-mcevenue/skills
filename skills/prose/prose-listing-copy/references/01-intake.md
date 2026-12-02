# Intake

Gathers what's true about the property into `01-intake.md`, section by section, in conversation or by questionnaire.

**Reads:** `work/prose/_ai-docs/listings/INTAKE.md`, for the property types and the sections to ask.

## 1. Key questions

Ask these four in one short message:

1. The full address, including unit
2. Property type, from the types in `INTAKE.md`
3. Sale or lease
4. Photos and floor plan: available now, coming later, or none

Then set up:

- In a git repo, check for uncommitted changes (ask before going on if there are any), then create and switch to the branch `listing/<slug>` from the default branch.
- Create the listing folder and its `images/` folder. Ask for photos and the floor plan, in `images/` or dropped in `work/prose/_inbox/`.
- Photos stay out of git: if the repo's `.gitignore` lacks `work/prose/listings/*/images/`, add it.

## 2. How to answer

Offer the operator the choice:

- **Conversation**: one section per message, in `INTAKE.md`'s order. When photos are in `images/`, open each section with what you see in them, for the operator to confirm ("From the photos: galley kitchen, white cabinets, looks dated. Right?"). End each section with "Anything else here?"
- **Questionnaire**: fill in the template of [[to-questionnaire]] with `INTAKE.md`'s sections as its themes, and write it to `01-intake-questionnaire.md`. Open it with a **Seen in photos** list for the operator to confirm. When the operator fills it in themselves, drop the From and To lines. Then stop: the operator fills it in at their own pace.

When `01-intake-questionnaire.md` exists and `01-intake.md` doesn't: if its answers are filled in, record them (step 4) and keep the questionnaire as it is, in the operator's own words; if not, tell the operator the questionnaire is still waiting, and stop.

## 3. Sections

Ask the sections of `INTAKE.md` that apply to the property type and transaction, in its order. The property is the operator's to describe; Research covers only the location, and the building for a condo. So open the Neighbourhood section, and a condo's Building section, with a choice: answer it, or leave it for Research. In a questionnaire, say a blank answer there means "look it up".

## 4. Record

1. Sort what comes back:
   - **Fact**: anything the operator states or confirms, including what they confirm from the photos. Goes in `01-intake.md`.
   - **Finding**: research about the location or building that the operator pasted from elsewhere, with its source. Goes in `02-research.md`, created with `status: draft`, for the Research step to confirm.
2. Write `01-intake.md` under the same section headings, with `status: draft`: the key answers first, then one Fact per line.
3. List the gaps: each property item with no Fact yet. Ask about them once more. Location and building items left blank go to Research.

**Done when** every property item is a Fact, marked unknown by the operator, or deliberately skipped, and the operator approves `01-intake.md`.

---
name: prose-voice
description: "Create, calibrate or write in a voice: how one person or business speaks on the page, kept in work/prose/_ai-docs/voices/."
disable-model-invocation: true
---

# Prose voice

A **Voice** is how one person or business speaks on the page: personality, opinions, humour, rhythm, pet words. It doesn't change from piece to piece; each content type's **Voice Weight** sets how much of it shows. A repo can hold several, one folder each.

**Attribution Mode** is Solo ("I") or Team ("we"): a pronoun swap on top of one Voice, never a second voice.

## A voice's folder

`work/prose/_ai-docs/voices/<voice>/`, named for whose voice it is (`jane`, `team`, `acme-inc`). A voice can be someone outside the business whose writing you want to match, such as another agent's listings:

- **`VOICE.md`**: a `Status:` line (calibrated, or what calibration still needs), then:
  - `## Verified`: each trait as one bullet, with a quote and the example it came from. Traits differ by kind of piece (warmer in email, measured under conflict); record the range, not one register.
  - `## Attribution Mode`: the default, and when the other applies.
  - `## Open questions`: what the examples can't settle.
- **`CONVENTIONS.md`**: rules for this voice in every content type, ending in `## Avoid List`.
- **`examples/<kind>/`**: this voice's pieces, a folder per kind of piece, named after its content type (`listings`, `newsletter`, `email`) even before that content type exists. Past pieces are files here, one per piece, with frontmatter `summary:`. Pieces a prose skill made stay in that skill's working folder, and `examples/<kind>/INDEX.md` links each one, so a piece's whole process stays in one place. A voice's examples are every file in its kind folders and every piece their `INDEX.md` links.

`work/prose/_ai-docs/voices/ROUTER.md` lists every voice: `- [<voice>/](./<voice>/VOICE.md): <whose voice>.`

## Create a voice

1. If `work/prose/_ai-docs/voices/` doesn't exist, set it up as Setting up the area in [[mode-prose]]'s `DIRECTORY-LAYOUT.md` says.
2. Ask whose voice it is, and name the folder.
3. Write the folder's files with `Status: not calibrated`, add the voice to `voices/ROUTER.md`, then calibrate.

## Calibrate

1. **Gather.** Ask for real pieces: site copy, newsletters, emails, posts. Strip client names, addresses and deal details, and save each in `examples/<kind>/`.
2. **Extract.** Read [references/extract.md](references/extract.md), then read every example against it and record the traits it finds.
3. **List the gaps** under `## Open questions`: pet words and words to avoid, where the humour stops, how the register shifts, anything the examples contradict.
4. **Grill** the operator on the open questions with [[grill-me]], a round at a time. Each answer moves to `## Verified`, the Conventions, or the Avoid List.
5. **Test** the voice with the blind test in `extract.md`.
6. Update `Status:`.

**Done when** every open question is answered or the operator leaves it open on purpose, the blind test's corrections are recorded, and the operator approves `VOICE.md` and `CONVENTIONS.md`.

## Write in a voice

1. Check `work/prose/_ai-docs/voices/ROUTER.md`, and use the Voice the content type's `CONVENTIONS.md` names unless the operator names another. Read its `VOICE.md` and `CONVENTIONS.md`.
2. Let it show as strongly as the content type's Voice Weight allows:
   - `low`: small habits only: an approval word, the odd question to change pace.
   - `medium`: how things are said, not what: the voice's rhythm, pet and approval words, its way of asking for action. No opinions, humour, asides or sign-off.
   - `high`: opinions, humour, asides and sign-off, the way the examples carry them.
3. Use the content type's Attribution Mode; without one, the voice's default.
4. Take opinions, history and personal details only from the person's own words. When a piece needs one you don't have, ask.

## Change a voice

A correction that belongs to the voice goes in as a trait in `VOICE.md`, a rule in `CONVENTIONS.md`, or a phrase on the Avoid List, once the operator confirms the place and wording.

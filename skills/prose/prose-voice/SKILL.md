---
name: prose-voice
description: "Create, calibrate or write in a voice: how one person or business speaks on the page, kept in ai-docs/prose/voices/."
disable-model-invocation: true
---

# Prose voice

A **Voice** is how one person or business speaks on the page: personality, opinions, humour, rhythm, pet words. It doesn't change from piece to piece; each content type's **Voice Weight** sets how much of it shows. A repo can hold several, one folder each.

**Attribution Mode** is Solo ("I") or Team ("we"): a pronoun swap on top of one Voice, never a second voice.

## A voice's folder

`ai-docs/prose/voices/<voice>/`, named for whose voice it is (`jane`, `team`, `acme-inc`):

- **`VOICE.md`**: a `Status:` line (calibrated, or what calibration still needs), then:
  - `## Verified`: each trait as one bullet, with a quote and the example it came from. Traits differ by kind of piece (warmer in email, measured under conflict); record the range, not one register.
  - `## Attribution Mode`: the default, and when the other applies.
  - `## Open questions`: what the examples can't settle.
- **`CONVENTIONS.md`**: rules for this voice in every content type, ending in `## Avoid List`.
- **`examples/`**: real pieces in this voice, one per file, any kind (emails count, though they aren't a content type). Frontmatter `kind:` and `summary:`. Strip client names, addresses and deal details before saving. `INDEX.md` lists each file with its kind and summary.

`ai-docs/prose/voices/ROUTER.md` lists every voice: `- [<voice>/](./<voice>/VOICE.md): <whose voice>.`

## Create a voice

1. If `ai-docs/prose/voices/` doesn't exist, set it up as Setting up the domain in [[mode-prose]]'s `DOMAIN-LAYOUT.md` says.
2. Ask whose voice it is, and name the folder.
3. Write the folder's files with `Status: not calibrated`, add the voice to `voices/ROUTER.md`, then calibrate.

## Calibrate

1. **Gather.** Ask for real pieces: site copy, newsletters, emails, posts. Save each in `examples/`, stripped.
2. **Extract.** Read every example. Record each trait under `## Verified` with its quote and file, and note which kinds of piece it holds in.
3. **List the gaps** under `## Open questions`: pet words and words to avoid, where the humour stops, how the register shifts, anything the examples contradict.
4. **Grill** the operator on the open questions with [[grill-me]], a round at a time. Each answer moves to `## Verified`, the Conventions, or the Avoid List.
5. Update `Status:`.

**Done when** every open question is answered or the operator leaves it open on purpose, and the operator approves `VOICE.md` and `CONVENTIONS.md`.

## Write in a voice

1. Check `ai-docs/prose/voices/ROUTER.md`, and use the Voice the content type's `CONVENTIONS.md` names unless the operator names another. Read its `VOICE.md` and `CONVENTIONS.md`.
2. Let it show as strongly as the content type's Voice Weight allows:
   - `low`: small habits only: an approval word, the odd question to change pace.
   - `medium`: how things are said, not what: the voice's rhythm, pet and approval words, its way of asking for action. No opinions, humour, asides or sign-off.
   - `high`: opinions, humour, asides and sign-off, the way the examples carry them.
3. Use the content type's Attribution Mode; without one, the voice's default.
4. Take opinions, history and personal details only from the person's own words. When a piece needs one you don't have, ask.

## Change a voice

A correction that belongs to the voice goes in as a trait in `VOICE.md`, a rule in `CONVENTIONS.md`, or a phrase on the Avoid List, once the operator confirms the place and wording.

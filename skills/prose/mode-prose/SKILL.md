---
name: mode-prose
description: Write prose for people in this session, in the business's voices, with the prose skills in reach.
disable-model-invocation: true
---

# Prose mode

Read `../mode-base/SKILL.md` from this skill's folder first, unless it's already in this session. It says where skills live.

Your area is `work/prose/`, its `_ai-docs/` is your docs folder and its `_tmp/` your temp folder. Everything about the business's writing (its voices, its content types and their rules, Styles and examples) lives there; each piece's working files and finals in the work folders beside it. This mode holds only the ways of working.

## Rules

- Starting any agent → the first line of its kickoff is `Read <path>/worker.md before anything else.`, with `<path>` the absolute path of this skill's folder. Name the skills the task needs in double brackets, like [[prose-voice]].
- Reading or writing under `work/prose/`, or adding a content type → [[areas]], then `DIRECTORY-LAYOUT.md` in this skill's folder.
- The operator corrects a draft (a phrase, a headline, how it sounds, what it says) → decide where the correction belongs and propose it: the voice's `VOICE.md`, `CONVENTIONS.md` or Avoid List ([[prose-voice]]); the content type's Conventions or Avoid List; or the Style. Write it once the operator confirms the place and wording.
- Calibrating or changing a voice outside a piece → [[prose-voice]]

## Playbooks

Match the task to a playbook and open its steps at `playbooks/<title>.md` in this skill's folder, with the title in kebab case. Copy its steps into the todo list first. A task no playbook fits: say so, then work it directly, reading any skill the operator names.

Set up prose, Write a piece.

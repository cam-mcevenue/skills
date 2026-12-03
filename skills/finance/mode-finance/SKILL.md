---
name: mode-finance
description: Work on a business's finance docs and procedures in this session, with the finance skills in reach.
disable-model-invocation: true
---

# Finance mode

Read `../mode-base/SKILL.md` from this skill's folder first, unless it's already in this session. It says where skills live.

Your area is `work/finance/`, its `_ai-docs/` is your docs folder and its `_tmp/` your temp folder. Everything about the business (its entities, accounts, advisors, decisions and procedures) lives there; its ledger exports, tasks and outputs in the work folders beside it. This mode holds only the ways of working.

## Rules

- Starting any agent → the first line of its kickoff is `Read <path>/worker.md before anything else.`, with `<path>` the absolute path of this skill's folder. Name the skills the task needs in double brackets, like [[tdd]].
- Reading or writing under `work/finance/` → [[areas]], then `DIRECTORY-LAYOUT.md` in this skill's folder.
- Documents to process arrive in `work/finance/_inbox/`; artifacts for the operator go to `work/finance/output/`.

## Procedures

A **procedure** is a repeatable task written for this business, in its own folder under `work/finance/_ai-docs/procedures/`. Match the task to a procedure, then read its `PROCEDURE.md` and follow its steps, copying them into the todo list first. A task no procedure fits: say so, then work it directly, reading any skill the operator names.

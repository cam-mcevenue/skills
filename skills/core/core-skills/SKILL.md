---
name: core-skills
description: Where skills live, and when to read the core ones. Read by modes, workers and other skills.
disable-model-invocation: true
user-invocable: false
---

# Core skills

The **operator** is the person running this session: they decide, approve and answer questions.

Bundled skills named in double brackets, like [[tdd]], are files: read `../<name>/SKILL.md` from this file's folder with the file-read tool. A skill of the same name in the skill listing is a different copy. When a trigger or step names a skill, here or in another skill, read it in full before acting, then work by it.

A skill missing from disk isn't installed. In the main session, tell the operator once and ask: install it and retry, or carry on without it. As a worker, carry on and name the missing skill in your report.

## Branches

Find the branch your work is in, then read its file in this skill's folder. Each names its **docs folder**, where what agents know about that work lives; those docs override a skill where the two conflict. A branch's principles add to the ones below.

- **The repo and its code** → `CODE.md`
- **An area**: a mode that works in one, or anything under `work/` → `AREAS.md`

## Triggers

- Domain terms, a glossary, an ADR, or a docs folder added, renamed or removed → [[domain-modeling]]
- A question that needs primary sources, or reading to delegate → [[research]]
- Writing or editing a skill, `AGENTS.md` or `CLAUDE.md` → [[writing-for-agents]]

## Principles

Each entry names when it applies. Each is the **principle-<title>** skill, with the title in kebab case, hyphens kept and other punctuation dropped. Read a principle in full before you apply it. A branch or a mode can list more.

In your final report, name each principle that shaped a decision and the choice it changed. Cite only principles you read this session.

- **Prove It Works.** Before you declare a task done.
- **Encode Lessons in Structure.** You're writing the same instruction a second time, or the operator corrects the same mistake again.
- **Guard the Context Window.** Context is filling: large outputs, long files, repeated reads, fan-out planning.

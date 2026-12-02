---
name: core-skills
description: Where skills live, and when to read the core ones. Read by modes, workers and other skills.
disable-model-invocation: true
user-invocable: false
---

# Core skills

The **operator** is the person running this session: they decide, approve and answer questions.

When the repo has `ai-docs/`, start at `ai-docs/ROUTER.md`. Anything in `ai-docs/` overrides a skill where the two conflict.

Bundled skills named in double brackets, like [[tdd]], are files: read `../<name>/SKILL.md` from this file's folder with the file-read tool. A skill of the same name in the skill listing is a different copy. When a trigger or step names a skill, here or in another skill, read it in full before acting, then work by it.

A skill missing from disk isn't installed. In the main session, tell the operator once and ask: install it and retry, or carry on without it. As a worker, carry on and name the missing skill in your report.

## Work and inbox

`ai-docs/` holds what agents know. What they produce (drafts, working steps, final copy, reports) lives in `work/<domain>/` at the repo root, named for the `ai-docs/` domain it belongs to, even in a repo with one domain. Create a folder the first time it's needed.

`work/_inbox/` is where the operator drops files without sorting them: photos, a filled-in questionnaire, past pieces, documents to process. When the operator points you there, propose where each file belongs (a folder under `work/`, a place in `ai-docs/`, or wherever a skill keeps it) and move it once they confirm. A file you can't place stays, and you ask about it. The inbox is gitignored: add `work/_inbox/` to `.gitignore` if it's missing.

## Triggers

- Domain terms, a glossary, an ADR, or a folder added, renamed or removed under `ai-docs/` → [[domain-modeling]]
- A question that needs primary sources, or reading to delegate → [[research]]
- Writing or editing a skill, `AGENTS.md` or `CLAUDE.md` → [[writing-for-agents]]

## Principles

Each entry names when it applies. Each is the **principle-<title>** skill, with the title in kebab case, hyphens kept and other punctuation dropped. Read a principle in full before you apply it. A mode can list more.

In your final report, name each principle that shaped a decision and the choice it changed. Cite only principles you read this session.

- **Explain the Number.** Before you measure, and before you trust, report or act on a number you measured.
- **Prove It Works.** Before you declare a task done.
- **Attack the Premise.** Two or more fixes that share one premise have failed the same check.
- **Build the Lever.** Any non-trivial work: build the script or check that does it or proves it.
- **Encode Lessons in Structure.** You're writing the same instruction a second time, or the operator corrects the same mistake again.
- **Guard the Context Window.** Context is filling: large outputs, long files, repeated reads, fan-out planning.
- **Sequence Verifiable Units.** Multi-step work: sweeps, migrations, runs of similar edits.

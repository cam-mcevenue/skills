---
name: ai-docs-setup
description: "Scaffold ai-docs/ at the repo root: router, glossary, ADR folder and issue tracker context, and the repo's GitHub labels."
disable-model-invocation: true
---

# AI Docs Setup

If `../core-skills/SKILL.md` isn't already in this session, read it first.

Scaffold `ai-docs/` at the repo root: what agents know about the repo and its code.

```
ai-docs/
├── ROUTER.md          map of ai-docs/
├── GLOSSARY.md        terms for the repo and its code
├── ISSUE-TRACKER.md   this repo's context for use-issue-tracker
└── _adrs/             decisions for the repo and its code
```

This skill creates only `ai-docs/` and the repo's GitHub labels: areas come later, one at a time, through `/area-create`.

## 1. Explore

Read what exists; assume nothing:

- `ai-docs/` and each root entry above.
- A **legacy glossary**: `GLOSSARY.md` at the repo root, from before `ai-docs/`.
- The **target repo**: `gh repo view --json nameWithOwner,isFork`. If it fails, stop and tell the operator what's missing (a GitHub remote, or `gh` access).

## 2. Present and confirm

Show the operator what exists, what this skill will create, the drafts from step 3, and the target repo. When `isFork` is true, say so: `gh` can target the upstream parent, so the operator confirms which repo issues go to.

Show every change outside `ai-docs/` too, each for its own approval:

- **The GitHub labels**: each label from the [[use-issue-tracker]] table that doesn't exist yet on the target repo, with its description.
- **A legacy glossary**, if one exists: propose merging its terms into `ai-docs/GLOSSARY.md` under the seeded ones and deleting the root file. The operator decides.

Done when the operator has approved the drafts, the target repo and the labels, and decided on the legacy glossary, if there is one.

## 3. Write

Create each missing entry; an entry that already exists stays as it is.

**`ai-docs/ROUTER.md`**:

```md
# AI Docs

Start here. Each entry says what it holds and when to open it.

- [GLOSSARY.md](./GLOSSARY.md): terms for the repo and its code. Read before naming a concept.
- [_adrs/](./_adrs/): decisions for the repo and its code. Read those touching your work.
- [ISSUE-TRACKER.md](./ISSUE-TRACKER.md): this repo's context for `use-issue-tracker`. Read before touching issues.
```

`/area-create` adds a line for `work/` once the repo has an area.

**`ai-docs/GLOSSARY.md`**:

```md
# Glossary

Terms for this repo and its code. Each area keeps its own in its `_ai-docs/GLOSSARY.md`.

## Language
```

**`ai-docs/_adrs/.gitkeep`**, so git tracks the empty folder.

**`ai-docs/ISSUE-TRACKER.md`**, with the confirmed target repo and whether it's a fork:

```md
# Issue tracker

Context for `use-issue-tracker` in this repo. The skill defines the workflow; this file adds what's specific to this repo.

**Repo:** <owner/name>
**Fork:** <yes|no>

## Area labels

None yet: `/area-create` adds them.

## Notes
```

**The GitHub labels** the operator approved, each with its meaning as the description: `gh label create <name> --description "<meaning>"`. A label that already exists stays as it is.

Then carry out the operator's decision on a legacy glossary, and nothing else outside `ai-docs/`.

## 4. Done

Report what was created and moved, including the labels created on GitHub, and tell the operator to add areas with `/area-create`.

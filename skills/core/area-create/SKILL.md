---
name: area-create
description: "Scaffold a new area in work/<area>/: its _ai-docs/ router and glossary, its _inbox/ and _scratchpad/, and its line in work/ROUTER.md."
disable-model-invocation: true
---

# Area Create

If `../core-skills/SKILL.md` isn't already in this session, read it first. An area is defined in its areas branch.

## 1. Gather

- `ai-docs/ROUTER.md` must exist. If it doesn't, stop and tell the operator to run `/ai-docs-setup` first.
- **Name**: the folder name, lowercase and hyphenated (`finance`, `client-work`). It must not already exist under `work/`. Ask for one if the operator hasn't given it.
- **Purpose**: one sentence on what the area holds and when an agent should open it. It lives in the `work/ROUTER.md` line only; the area's own files start with just a heading.

## 2. Present and confirm

Show the operator the drafts from step 3, and every change outside the area folder: the routers and `.gitignore` lines it adds. Let them edit before anything is written.

## 3. Write

**`work/<name>/_ai-docs/ROUTER.md`**:

```md
# <Name>

- [GLOSSARY.md](./GLOSSARY.md): terms specific to <name>. Read before naming a concept here.
```

**`work/<name>/_ai-docs/GLOSSARY.md`**:

```md
# <Name>

## Language
```

**`work/<name>/_inbox/.gitkeep`** and **`work/<name>/_scratchpad/.gitkeep`**, empty, so both folders exist in every clone.

**`.gitignore`**: add whichever of these lines are missing, so everything else in those folders stays out of git:

```text
work/*/_inbox/*
!work/*/_inbox/.gitkeep
work/*/_scratchpad/*
!work/*/_scratchpad/.gitkeep
```

**`work/ROUTER.md`**: add the area's line under `## Areas`:

```md
- [<name>/](./<name>/_ai-docs/ROUTER.md): <purpose>
```

For the first area, create `work/` itself first:

- **`work/ROUTER.md`**:

  ```md
  # Work

  - [GLOSSARY.md](./GLOSSARY.md): terms that mean the same thing in every area. Read before an area's own glossary.

  ## Areas
  ```

- **`work/GLOSSARY.md`**:

  ```md
  # Work

  ## Language
  ```

- **`ai-docs/ROUTER.md`** gets a line for it:

  ```md
  - [work/](../work/ROUTER.md): the areas of work outside the code. Open when a task is in one.
  ```

An `_adrs/` folder, the area's or `work/`'s, comes later, with its first ADR.

## 4. Done

Report the files created and changed.

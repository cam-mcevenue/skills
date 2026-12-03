# Skills repo

Cameron McEvenue's skills, installed into other projects with `npx skills add cam-mcevenue/skills`. They serve one workflow, kept consistent across Cameron's projects: GitHub Issues as the code's tracker, agent docs in `ai-docs/` for the repo and its code, and work outside the code in areas under `work/`. Two kinds live here: **own** skills, written here, and **adapted** skills, copied from another author and then changed to fit that workflow. Adapted skills have diverged on purpose: upstream changes are not synced, only the credit is kept. Projects install everything from this repo alone: adapted skills keep their upstream names, so installing the upstream repo alongside would collide.

## Layout

- `skills/<category>/<skill>/SKILL.md`. The categories:
  - `core`: any repo, code or not.
  - `engineering`: working on code.
  - `finance`: a business's finance docs and procedures, in the area `work/finance/`.
  - `prose`: writing prose for people in a business's voices, in the area `work/prose/`.
  - `stack-<name>`: one language or framework, such as `stack-typescript`.
- `scripts/check-skill-refs.sh` checks how skills name each other (see Modes and lookup). CI runs it; run it after editing skills.
- `.agents/skills/` is the **upstream mirror**: original skills installed with `npx skills add <owner>/<repo>` and tracked in `skills-lock.json`. It records what each adapted skill started from and is never published.

## Modes and lookup

Agents never load a skill on their own: every skill sets `disable-model-invocation: true`, and its `agents/openai.yaml` sets `allow_implicit_invocation: false`. Skills reach each other as files instead:

- **Names in double brackets.** A skill names another in double brackets ("build it with [[tdd]]"), and `[[ ]]` means nothing else: bold stays free for terms and lead-ins. A skill is never called through the Skill tool or a `../` link.
- **`mode-base`** (in `core`) is what every mode builds on, and the one place that says where skills live: the operator, the path rule, the read rule, what to do when a skill isn't installed, the docs folder, and triggers and principles for every mode. It is not a mode itself: it has no command and no playbooks.
- **A mode** is a way of working, such as `mode-engineering`: it reads `mode-base`, then holds its **playbooks**, the main way work runs: step lists in its `playbooks/` folder, one per kind of task, that name skills in double brackets. Beside them sit the kickoff rule for agents it starts, and triggers only for skills no playbook or command reaches, such as the stack skills. A mode whose steps are specific to one business, such as `mode-finance`, follows **procedures** kept in its area's `_ai-docs/` instead. A mode that works in an area documents the area's fixed layout in its `DIRECTORY-LAYOUT.md`. It names its **docs folder**. Agents a mode starts read its `worker.md`. A category has at most one mode, with a `mode-<name>-help` beside it; `core` and `stack-*` have none.
- **Triggers** read `<situation> → [[<name>]]`: one per branch, leading word first.
- **Only modes load the base.** A mode and its `worker.md` read `mode-base` first; no other skill does. Skills run only under a mode: one typed on its own can't resolve the skills it names.
- **Reference skills** with no command of their own also set `user-invocable: false`.
- **The operator.** Skills call the person running the agent the **operator**, as `mode-base` defines it, so **user** keeps its product meaning: the people who use what's built.

## Pull requests

When a push to GitHub fails for lack of access, don't retry it: tell the operator to push the branch, and write the PR to `tmp/pr-<branch>.md` (`/` in the branch name becomes `-`). Its first line is `# <title>`, the body follows. `tmp/` is gitignored.

## Install picker

The CLI finds skills only through `.claude-plugin/marketplace.json`; each group there is a heading in the install picker. Edit it by hand:

- One group per category folder, with the same name.
- Every skill appears in exactly one group, as `./skills/<category>/<skill>`, sorted by name.

## Adapted skills

An adapted skill carries its attribution in its `LICENSE`, and only there: the `SKILL.md` frontmatter and body stay free of it, since everything in `SKILL.md` lands in the agent's context. An install copies only the skill folder, so each adapted skill folder carries its own `LICENSE`, copied verbatim from the upstream repo with only its copyright lines changed. Anything outside the folder, symlinks pointing out of it included, never reaches an install.

Unmodified, the upstream copyright line stays and the source follows it:

```text
Copyright (c) 2026 Matt Pocock

https://github.com/<owner>/<repo>/blob/HEAD/<path-to-skill>/SKILL.md
```

Modified, from one work:

```text
Original work Copyright (c) 2026 Matt Pocock
Modified work Copyright (c) 2026 Cameron McEvenue

Adapted from: https://github.com/<owner>/<repo>/blob/HEAD/<path-to-skill>/SKILL.md
```

Modified, from several works (see `skills/engineering/pr/`):

```text
Copyright (c) 2026 Cameron McEvenue

Adapted from the following MIT-licensed works:
- Copyright (c) 2026 Matt Pocock - pr (<url>)
- Copyright (c) 2026 HumanLayer - show-me (<url>)
```

The first edit to an unmodified skill's content switches its `LICENSE` to the modified format, in the same change.

Own skills carry no `LICENSE`.

Read the upstream license before adapting: MIT asks only for the notice, but others add duties (Apache-2.0 requires marking changed files).

## Adding a skill

Keep skills operational and concise; add supporting files only when the skill needs them. Skill names are unique across this repo.

An own skill:

1. Create `skills/<category>/<skill>/SKILL.md` and its `agents/openai.yaml` (see Modes and lookup).
2. Reach it. A skill the user starts needs nothing more: its command reaches it. Otherwise, a core skill that comes up partway through other work gets a trigger in `mode-base`; any other skill joins a playbook step, or gets a trigger in its category's mode when nothing else reaches it, as with a stack skill.
3. Add it to its group in `marketplace.json`.
4. Add it to its category's list in `README.md`.

An adapted skill:

1. Install the original into the upstream mirror: `npx skills add <owner>/<repo> --skill <skill>`.
2. Copy `.agents/skills/<skill>/` to `skills/<category>/<skill>/` under its upstream name: skills name each other (`grill-with-docs` reads `grill-me`), so a rename breaks the callers. Rename only a skill nothing calls, as `ask-matt` became `mode-engineering-help`. Bring along every skill it calls.
3. Add the `LICENSE` copy with the copyright lines above.
4. Fit it to Modes and lookup: flip its frontmatter, convert its skill calls to `[[name]]`, and reach it as step 2 for an own skill says.
5. Add it to its group in `marketplace.json` and to `README.md`.

CLI side effects in this repo:

- It links installs into `.claude/skills/`, Claude Code's folder, creating it if missing. Those links point into the mirror and are safe to delete.
- Its "Updating for: … OpenClaw" line appears because OpenClaw's project skill folder is `skills/`. It writes there only if OpenClaw is installed on the machine (`~/.openclaw`); if `skills/<skill>` links ever appear beside the category folders, that is the cause.

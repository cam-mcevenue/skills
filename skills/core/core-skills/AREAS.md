# Areas

An **area** is a self-contained part of the work, such as `finance` or `prose`, in `work/<area>/`. `/area-create` adds them.

Your docs folder is your area's `_ai-docs/`. `work/` itself holds what every area shares: its `GLOSSARY.md` is the branch's shared glossary, and a decision that holds across areas goes in `work/_adrs/`. Read `work/GLOSSARY.md`, then start at your area's `_ai-docs/ROUTER.md`. A mode names its area. The area's mode lists any principles beyond those in `SKILL.md`.

```text
work/
├── ROUTER.md          the shared glossary, and each area
├── GLOSSARY.md        terms that mean the same thing in every area
├── _adrs/             decisions that hold across areas, from the first one
└── <area>/
    ├── _ai-docs/      what agents know about the area
    ├── _inbox/        where the operator drops files without sorting them
    ├── _scratchpad/   temporary artifacts: intermediate files, one-off scripts, throwaway output
    └── …              what agents produce for the area, as its mode lays out
```

Everything in `_inbox/` and `_scratchpad/` is gitignored, except a `.gitkeep` in each.

## The inbox

When the operator points you at an inbox, propose where each file belongs (a folder in the area, a place in its `_ai-docs/`, or wherever a skill keeps it) and move it once they confirm. A file you can't place stays, and you ask about it.

## The scratchpad

Nothing in `_scratchpad/` is knowledge or a result, and it can be cleared at any time. Anything worth keeping moves to a work folder or `_ai-docs/`.

# Prose domain layout

The fixed layout of `ai-docs/prose/`, and the terms its files are written in. `voices/` and each content type keep their own router: voices come and go, and a skill for a content type may add files.

```text
ai-docs/prose/
├── ROUTER.md
├── GLOSSARY.md
├── _adrs/
├── voices/
│   ├── ROUTER.md
│   └── <voice>/            # see [[prose-voice]]
└── <content-type>/
    ├── ROUTER.md
    ├── STRUCTURE.md
    ├── CONVENTIONS.md
    ├── HARD-RULES.md
    ├── styles/
    └── examples/
```

## Terms

**Content Type**: a kind of piece the business publishes (listing, newsletter, social caption), with its own folder.

**Voice**, **Attribution Mode**: see [[prose-voice]].

**Voice Weight**: how strongly the Voice shows in a Content Type: `low` where its Conventions lead, `high` where the Voice leads.

**Style**: how the prose is built for one kind of subject: sentence length and flow, vocabulary, restraint, headline patterns. A Content Type can have several; each piece uses one.

**Structure**: what a piece is made of: its deliverables, their lengths, and its Order.

**Order**: the sequence of sections in a piece. Decided per piece, unless the Content Type fixes one.

**Hard Rule**: a constraint set from outside the business, by a board, regulator or law. Always wins over Voice, Style and Conventions.

**Convention**: the business's own rule about what does or doesn't go in copy. Belongs to a Voice, a Content Type or a Style.

**Avoid List**: the words and phrases a Voice, Content Type or Style never uses. The last section of its Conventions, headed `## Avoid List`.

Hard Rules always hold. When two Conventions, or a Convention and a Style, pull in different directions, stop and put the conflict to the operator.

## A content type

**`ROUTER.md`** lists its files:

```md
# <Content Type>

- [STRUCTURE.md](./STRUCTURE.md): deliverables, lengths, and the Order. Read before planning or drafting.
- [CONVENTIONS.md](./CONVENTIONS.md): the Voice it's written in, rules for every piece, and the Avoid List. Read before drafting or reviewing.
- [HARD-RULES.md](./HARD-RULES.md): outside constraints. Read before drafting or reviewing.
- [styles/](./styles/): one file per Style. Read the one chosen for the piece.
- [examples/](./examples/): pieces kept for their Structure alone, in no voice. Read when planning the Order.
```

A skill for the content type may add files; each gets a line in the router. A content type is a folder of the `prose` domain, not a domain: its terms go in `ai-docs/prose/GLOSSARY.md`, under a heading for the content type.

**`STRUCTURE.md`**: each deliverable with its length, marked hard or soft, then `## Order`: the fixed Order, or how each piece's is decided.

**`CONVENTIONS.md`**: opens with the content type's voice, then rules grouped under headings, ending in `## Avoid List`:

```md
## Voice

- **Voice:** <voice>, from `voices/`. A piece uses another only when the operator names it.
- **Voice Weight:** <low|medium|high>
- **Attribution Mode:** <Solo|Team|none>
```

**`HARD-RULES.md`**: each outside constraint with its source. `None recorded yet.` until there is one.

**`styles/<style>.md`**: one Style: its headline patterns, its flow, the Voice touches it allows, and its own Avoid List.

**`examples/`**: pieces kept for their Structure alone, written in no voice the business uses, such as a competitor's. A piece's own examples come from its Voice: the files in `voices/<voice>/examples/<content-type>/` and the pieces its `INDEX.md` links. Read only the chosen Voice's, so another voice's writing never steers the piece.

## Setting up the domain

When `ai-docs/prose/` doesn't exist, create it with [[domain-create]] (name `prose`). Then add `voices/ROUTER.md`, headed `# Voices`, and list it in `ai-docs/prose/ROUTER.md`: `- [voices/](./voices/ROUTER.md): every voice the business writes in. Read before drafting.`

## Adding a content type

1. If `ai-docs/prose/` doesn't exist, set up the domain first.
2. Create `ai-docs/prose/<content-type>/` with every file above. Ask the operator for the `## Voice` settings; the Voice must exist under `voices/` first ([[prose-voice]]).
3. Fill the files from the operator, and from the examples in its Voice's `examples/<content-type>/`.
4. Add it to `ai-docs/prose/ROUTER.md`, with its calibration status: `- [<content-type>/](./<content-type>/ROUTER.md): <what it holds>. Open when writing one. <Calibrated, or what calibration still needs.>`

# Research

Finds what the operator didn't supply about the location, and the building for a condo, and any red flags on public record at the address, then turns Findings into Facts with the operator's confirmation, in `02-research.md`.

A **red flag** is anything on public record a buyer or tenant would want to know before committing: a fire, flood or other damage, a crime at the address, a grow-op, a building's special assessment or lawsuit. It is for the operator, never for the copy unless they decide it should be.

**Reads:** `01-intake.md`, `02-research.md` if Intake started it, and `work/prose/_ai-docs/listings/INTAKE.md`.

1. Ask whether to run research. If the operator declines:
   - and Intake left no Findings: write `02-research.md` with `status: skipped` and stop;
   - and Intake left Findings (pasted research): go to the confirmation pass.
2. Dispatch a background agent with the prompt below, filled in. Findings already in `02-research.md` wait for the confirmation pass with the new ones.
3. Merge its return into `02-research.md` under the same categories.
4. **Confirmation pass**, in one message:
   - First, every red flag, with its source, and whether it names this address, the building or only the street.
   - Then every Finding that contradicts a Fact or another Finding, side by side.
   - Then High confidence, grouped by category, accepted together on "accept all High".
   - Then Low confidence, one by one.

   Mark each line `✔` (confirmed: now a Fact), `✎ <correction>` or `✘` (rejected).

**Done when** every Finding is marked, and the operator approves `02-research.md`.

## Prompt for the research agent

> Research the property at <address> for listing copy. The confirmed facts so far are in `<folder>/01-intake.md`; read it first and don't repeat it.
>
> Research the location, and for a condo its building, never the unit or home itself. Find, under these headings: <each heading of the Neighbourhood section of `INTAKE.md`>, then for a condo **Building** (<the Building items of `INTAKE.md`>), and **Anything else pertinent** about the area a buyer or tenant would care about.
>
> Then search news and public records for the exact address (and the building, for a condo) under **Red flags**: fires, floods or other damage, crimes at the address, grow-ops, special assessments, lawsuits. Say whether each names this unit or home, the building, or only the street. Name no private people. Report nothing as a red flag that a source doesn't tie to the address or building.
>
> Return bullets only, no prose. Each line: `- <finding> — <source URL> — High|Low`. **High**: stated by an official or primary source (the condo corporation, school board, transit agency, city), or agreed by two independent sources. **Low**: one secondary source, inferred, or possibly out of date. Where a finding contradicts `01-intake.md`, prefix the line with `CONFLICT:`.

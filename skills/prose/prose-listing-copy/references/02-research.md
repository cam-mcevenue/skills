# Research

Finds what the operator didn't supply, then turns Findings into Facts with the operator's confirmation, in `02-research.md`.

**Reads:** `01-intake.md`, `02-research.md` if Intake started it, and `ai-docs/prose/listings/INTAKE.md`.

1. Ask whether to run research. If the operator declines:
   - and Intake left no Findings: write `02-research.md` with `status: skipped` and stop;
   - and Intake left Findings (from photos or pasted research): go to the confirmation pass.
2. Dispatch a background agent with the prompt below, filled in. Findings already in `02-research.md` wait for the confirmation pass with the new ones.
3. Merge its return into `02-research.md` under the same categories.
4. **Confirmation pass**, in one message:
   - First, every Finding that contradicts a Fact or another Finding, side by side.
   - Then High confidence, grouped by category, accepted together on "accept all High".
   - Then Low confidence, one by one.

   Mark each line `✔` (confirmed: now a Fact), `✎ <correction>` or `✘` (rejected).

**Done when** every Finding is marked, and the operator approves `02-research.md`.

## Prompt for the research agent

> Research the property at <address> for listing copy. The confirmed facts so far are in `<folder>/01-intake.md`; read it first and don't repeat it.
>
> Find, under these headings: <each heading of the Neighbourhood section of `INTAKE.md`>, then <the property type's building or lot section of `INTAKE.md`>, and **Anything else pertinent** a buyer or tenant would care about.
>
> Return bullets only, no prose. Each line: `- <finding> — <source URL> — High|Low`. **High**: stated by an official or primary source (the condo corporation, school board, transit agency, city), or agreed by two independent sources. **Low**: one secondary source, inferred, or possibly out of date. Where a finding contradicts `01-intake.md`, prefix the line with `CONFLICT:`.

---
name: glycoverse
description: Discover and use Glycoverse R APIs for glycomics, glycoproteomics, and glycan analysis. Use when selecting Glycoverse functions, implementing or troubleshooting Glycoverse code, or finding package documentation.
---

# Use Glycoverse

Build on existing Glycoverse capabilities. Before implementing an analysis from
scratch, search the relevant catalog entries and version-matched public API.
Use custom logic when those APIs do not cover the requirement or the user
explicitly requests it; for a capability gap, briefly state what was checked
and why it was insufficient.

## Find the relevant guidance

Load only the reference or section needed for the task:

| Need | Reference |
|---|---|
| Discover functions for an analysis or check whether a capability exists | Search [functionality-catalog.md](references/functionality-catalog.md) by analytical intent, method, or package. |
| Choose packages or identify their responsibilities | [packages.md](references/packages.md) |
| Check signatures, class contracts, version differences, installation instructions, or an error | The relevant section of [help-resources.md](references/help-resources.md) |

A focused edit to an already verified call does not need a new ecosystem-wide
search. Expand discovery when the task introduces an unfamiliar capability or
the available evidence does not establish the API contract.

## Glycoverse contracts

- Use documented, exported interfaces; avoid `:::` and unexported objects.
- Treat catalog entries as discovery candidates. The catalog contains
  published-release APIs only; its dated baseline is in
  [packages.md](references/packages.md#release-baseline). Development APIs may
  be used for an explicitly targeted checkout, but do not add them to this
  release catalog.
- Match documentation to the target checkout or installed version. Verify the
  calls being introduced or changed, including input/output classes at package
  handoffs. Preserve the user's containers and representations unless a
  documented conversion is needed.
- When installation is in scope, follow the target package's current
  **Installation** instructions. A documentation question alone does not call
  for changing the user's R library.

## Complete the requested work

For discovery questions, identify the relevant public API and documentation.
For implementation, carry the requested workflow through an appropriate local
check and repair failures caused by the change. Report what ran and any
remaining blocker; distinguish runnable code from conceptual examples when
the target environment is unavailable.

If a public call exposes a package bug, prepare a minimal reproducible report
with the version, expected result, and observed behavior. File it when issue
submission is requested or already authorized. Continue independent work
within scope. Explicit user instructions take precedence over this guidance.

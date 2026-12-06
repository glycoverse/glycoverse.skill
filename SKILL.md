---
name: glycoverse
description: Discover and use Glycoverse R APIs for glycomics, glycoproteomics, and glycan analysis. Use when analyzing omics data without a specific objective, selecting Glycoverse functions, implementing or troubleshooting Glycoverse code, or finding package documentation.
---

# Use Glycoverse

Every time you use this skill, first read the full
[functionality catalog](references/functionality-catalog.md).
Use its entries to identify existing capabilities and verify the relevant
public API against the target package version.
Use custom logic when those APIs do not cover the requirement or the user
explicitly requests it; for a capability gap, briefly state what was checked
and why it was insufficient.

## Default omics workflows

When the user asks for an analysis without specifying an objective, select the
workflow for their experiment. An explicit objective takes precedence.

| Experiment | Workflow |
|---|---|
| Glycomics | Preprocess → CoDA transformation (`auto_coda()`) → PCA → differential abundance analysis (DEA) |
| Glycoproteomics | Preprocess → PCA → DEA |

Use `auto_clean()` for data that need the full preprocessing workflow, or apply
only the remaining steps to partially processed data. Run `gly_pca()` and
feature-level DEA on the same assay. For glycomics, use the CoDA log-ratios
directly for both. Choose the DEA model and contrast from the study design.
If the intended comparison is unclear, proceed with PCA and ask which groups
to compare before running DEA.

For either experiment, check the glycan type and structural annotations. When
structures are missing and compositions are available, ask whether the user
wants to infer candidate structures from composition. Continue the main workflow
while awaiting their choice. If they agree, use `comp_to_struc()` and label
results based on those annotations as inferred.

When N-glycans have supplied or inferred structures, add **both** analyses below.
Start each from preprocessed linear abundances, before any CoDA transformation.
For glycoproteomics, use glycoforms with structures at each glycosite (`gfs`).
Apply the same study comparison to each resulting assay.

- **Derived traits.** Run `derive_traits()`, then DEA on the trait values.
- **Branch motifs.** Run `quantify_motifs(exp, motifs = branch_motifs())`,
  then DEA on the motif abundances.

## Find the relevant guidance

After reading the catalog, use the references below as needed.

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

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

## Key concepts of glycoverse

- Glycoverse uses `GlycomicSE` and `GlycoproteomicSE` in `glyexp` as the universal data container,
  and nearly all functions in `glyclean`, `glystats`, `glyvis`, `glydet` understand this data structure.
- Glycoverse uses `glycan_structure()` and `glycan_composition()` in `glyrepr` as the data structures for glycan representations.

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
while awaiting their choice. If they agree, use 
`comp_to_struc(return_best = TRUE, structure_level = "topological")` and label
results based on those annotations as inferred.

When N-glycans have supplied or inferred structures, add **both** analyses below.
Start each from preprocessed linear abundances, before any CoDA transformation.
For glycoproteomics, use glycoforms with structures at each glycosite (`gfs`).
Apply the same study comparison to each resulting assay.

- **Derived traits.** Run `derive_traits()`, then DEA on the trait values.
- **Branch motifs.** Run `quantify_motifs(exp, motifs = branch_motifs())`,
  then DEA on the motif abundances.

## Best practices

- Follow the best practices in tidy R coding.
- You don't need to load `SummarizedExperiment` once `glyexp` is loaded.
- Use the `dplyt`-style functions in `glyexp` for SE manipulation.
- Use `auto_clean()` for preprocessing unless the user asks for something else.
- Do not calculate derived traits based on compositions unless the user asks for it.
- Use built-in derived traits unless the user asks for other traits.
- `derived_traits()` and `quantify_motifs()` return `SummarizedExperiment` objects that can be passed to `glystats` functions.
- Let `glystats` handle multi-comparison adjustment.

## Find the relevant guidance

After reading the catalog, use the references below as needed.

| Need | Reference |
|---|---|
| Discover functions for an analysis or check whether a capability exists | Search [functionality-catalog.md](references/functionality-catalog.md) by analytical intent, method, or package. |
| Choose packages or identify their responsibilities | [packages.md](references/packages.md) |
| Check signatures, class contracts, version differences, installation instructions, or an error | The relevant section of [help-resources.md](references/help-resources.md) |

## Global Coding Conventions

- Use documented, exported interfaces; avoid `:::` and unexported objects.
- Use `library(glycoverse)` whenever a core glycoverse package is needed. Do not use `pkg::fun()` format.
- 

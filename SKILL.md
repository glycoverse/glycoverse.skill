---
name: glycoverse
description: Discover and use Glycoverse R APIs for glycomics, glycoproteomics, and glycan analysis. Use when analyzing glycomics or glycoproteomics data, selecting Glycoverse functions, implementing or troubleshooting Glycoverse code, or finding package documentation.
---

# Use Glycoverse

If the function is known, go directly to its help in the target package
version. See [help resources](references/help-resources.md) for verification.
If only the analytical goal is known, search the relevant section of the
[functionality catalog](references/functionality-catalog.md) by task, method,
or package, then verify the candidate function in the target version.
Use custom logic when those APIs do not cover the requirement or the user
explicitly requests it; for a capability gap, briefly state what was checked
and why it was insufficient.

## Key concepts of glycoverse

- Glycoverse uses `GlycomicSE` and `GlycoproteomicSE` in `glyexp` as the universal data container,
  and nearly all functions in `glyclean`, `glystats`, `glyvis`, `glydet` understand this data structure.
- Glycoverse uses `glycan_structure()` and `glycan_composition()` in `glyrepr` as the data structures for glycan representations.

## Required reading by experiment type

Before starting a glycomics or glycoproteomics analysis, read the template
matching the experiment type. Adapt
the relevant steps to the user's objective.

- [Glycomics template](assets/templates/glycomics.R) for glycan abundance data.
- [Glycoproteomics template](assets/templates/glycoproteomics.R) for glycopeptide abundance data.

Match the importer, sample labels, groups and statistical comparisons to the
study design. If the comparison is unclear, run PCA and ask before DEA.
Use supplied N-glycan structures for motif and derived trait analyses. With
composition-only input, ask before using the tutorial's structure inference
step, use the study species, and label inferred annotations. If inference is
declined, omit structure-dependent steps and retain the composition-level analysis.

## Best practices

- Follow the best practices in tidy R coding.
- You don't need to load `SummarizedExperiment` once `glyexp` is loaded.
- Use the `dplyr`-style functions in `glyexp` for SE manipulation.
- Use `auto_clean()` for preprocessing unless the user asks for something else.
- Do not calculate derived traits based on compositions unless the user asks for it.
- Use built-in derived traits unless the user asks for other traits.
- `derive_traits()` and `quantify_motifs()` return `SummarizedExperiment` objects that can be passed to `glystats` functions.
- Let `glystats` handle multi-comparison adjustment.

## Find the relevant guidance

| Need | Reference |
|---|---|
| Discover functions for an analysis or check whether a capability exists | Search [functionality-catalog.md](references/functionality-catalog.md) by analytical intent, method, or package. |
| Choose packages or identify their responsibilities | [packages.md](references/packages.md) |
| Check signatures, class contracts, version differences, installation instructions, or an error | The relevant section of [help-resources.md](references/help-resources.md) |

## Global Coding Conventions

- Use documented, exported interfaces; avoid `:::` and unexported objects.
- Use `library(glycoverse)` whenever a core glycoverse package is needed. Do not use `pkg::fun()` format.

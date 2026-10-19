# Glycoverse package map

Use this file to identify likely packages. For task-to-function mappings, read
[functionality-catalog.md](functionality-catalog.md). After choosing candidate
functions, follow [help-resources.md](help-resources.md) to verify their current
documentation.

## Ecosystem management

| Package | Basic description | Start here |
|---|---|---|
| `glycoverse` | Meta-package for installing, loading, and managing the ecosystem. | <https://glycoverse.github.io/glycoverse/> |

## Omics data analysis

| Package | Basic description | Start here |
|---|---|---|
| `glyexp` | Experimental data containers and data-management infrastructure. | <https://glycoverse.github.io/glyexp/> |
| `glyread` | Import of glycomics and glycoproteomics data. | <https://glycoverse.github.io/glyread/> |
| `glyhub` | Curated public glycomics and glycoproteomics datasets with verified downloads and provenance. | <https://glycoverse.github.io/glyhub/> |
| `glyclean` | Data cleaning and preprocessing. | <https://glycoverse.github.io/glyclean/> |
| `glystats` | Statistical analysis of glyco-omics data. | <https://glycoverse.github.io/glystats/> |
| `glyvis` | Visualization of glyco-omics data and results. | <https://glycoverse.github.io/glyvis/> |

## Glycan structure analysis

| Package | Basic description | Start here |
|---|---|---|
| `glyrepr` | Computational representation of glycan compositions and structures. | <https://glycoverse.github.io/glyrepr/> |
| `glyparse` | Parsing of textual glycan representations. | <https://glycoverse.github.io/glyparse/> |
| `glymotif` | Glycan motif detection and analysis. | <https://glycoverse.github.io/glymotif/> |
| `glyrex` | Structural regular-expression queries with branching constraints, repetition, and captures. | <https://glycoverse.github.io/glyrex/> |
| `glydet` | Glycan-derived trait analysis. | <https://glycoverse.github.io/glydet/> |
| `glydraw` | Glycan structure visualization. | <https://glycoverse.github.io/glydraw/> |

## Specialized packages

| Package | Basic description | Start here |
|---|---|---|
| `glydb` | Glycan database access. | <https://glycoverse.github.io/glydb/> |
| `glyanno` | Glycan annotation. | <https://glycoverse.github.io/glyanno/> |
| `glyenzy` | Glycan biosynthesis and enzyme analysis. | <https://glycoverse.github.io/glyenzy/> |
| `glyfun` | Functional enrichment analysis. | <https://glycoverse.github.io/glyfun/> |

## Route ambiguous requests

- Start at the ecosystem overview when package ownership is unclear:
  <https://glycoverse.org.cn/>.
- Search the current reference indexes of two or more likely packages rather
  than choosing from package names alone.
- Inspect current `DESCRIPTION` files to learn dependencies and scope.
- Confirm cross-package workflows in current articles or case studies.
- Search the functionality catalog and current exports before concluding that a
  requested analysis needs custom code.
- Never invent a function from the basic descriptions in this file.

## Release baseline

Verified against the latest non-prerelease GitHub Releases on 2026-10-19.
Function names and behavior were checked in each release tag's `NAMESPACE`,
`man/`, and `NEWS.md`, not inferred from the current development checkout.
When refreshing this catalog, update from published tags only and record the
new baseline. Installed versions may be older; verify before using a candidate.

| Package | Published release |
|---|---|
| `glyanno` | [v0.7.0](https://github.com/glycoverse/glyanno/releases/tag/v0.7.0) |
| `glyclean` | [v0.16.0](https://github.com/glycoverse/glyclean/releases/tag/v0.16.0) |
| `glycoverse` | [v0.3.3](https://github.com/glycoverse/glycoverse/releases/tag/v0.3.3) |
| `glydb` | [v0.7.2](https://github.com/glycoverse/glydb/releases/tag/v0.7.2) |
| `glydet` | [v0.13.0](https://github.com/glycoverse/glydet/releases/tag/v0.13.0) |
| `glydraw` | [v0.9.0](https://github.com/glycoverse/glydraw/releases/tag/v0.9.0) |
| `glyenzy` | [v0.10.0](https://github.com/glycoverse/glyenzy/releases/tag/v0.10.0) |
| `glyexp` | [v0.18.0](https://github.com/glycoverse/glyexp/releases/tag/v0.18.0) |
| `glyfun` | [v0.1.3](https://github.com/glycoverse/glyfun/releases/tag/v0.1.3) |
| `glyhub` | [v0.1.0](https://github.com/glycoverse/glyhub/releases/tag/v0.1.0) |
| `glymotif` | [v1.0.0](https://github.com/glycoverse/glymotif/releases/tag/v1.0.0) |
| `glyparse` | [v0.8.1](https://github.com/glycoverse/glyparse/releases/tag/v0.8.1) |
| `glyread` | [v0.12.2](https://github.com/glycoverse/glyread/releases/tag/v0.12.2) |
| `glyrepr` | [v1.1.0](https://github.com/glycoverse/glyrepr/releases/tag/v1.1.0) |
| `glyrex` | [v0.1.0](https://github.com/glycoverse/glyrex/releases/tag/v0.1.0) |
| `glystats` | [v0.13.0](https://github.com/glycoverse/glystats/releases/tag/v0.13.0) |
| `glyvis` | [v0.7.2](https://github.com/glycoverse/glyvis/releases/tag/v0.7.2) |

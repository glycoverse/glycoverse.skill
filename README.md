<div align="center">

<img src="assets/glycoverse-skill.png" alt="Glycoverse skill logo" width="360">

# Glycoverse Agent Skill

### Give your coding agent a map of the Glycoverse R ecosystem.

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-compatible-0f766e?style=for-the-badge)](https://agentskills.io/)
[![Install with npx skills](https://img.shields.io/badge/npx%20skills-install-2563eb?style=for-the-badge)](https://github.com/vercel-labs/skills)
[![Glycoverse](https://img.shields.io/badge/Glycoverse-ecosystem-f97316?style=for-the-badge)](https://glycoverse.org.cn/)

<p>
  A compact, source-aware skill that helps AI coding agents choose the right
  Glycoverse packages, follow idiomatic analysis workflows, and verify APIs
  against authoritative, up-to-date documentation.
</p>

</div>

---

## What your agent learns

This skill equips a coding agent to work effectively with Glycoverse without
stuffing every package manual into its context:

- **Ecosystem map:** the role of all 17 Glycoverse packages and core data
  containers (`GlycomicSE`, `GlycoproteomicSE`, `glycan_structure()`, and
  `glycan_composition()`).
- **Task-to-function discovery:** concrete mappings from analytical tasks to
  published Glycoverse functions, so native APIs are reused before custom R
  code is written.
- **Workflow templates & conventions:** end-to-end R templates for
  [glycomics](assets/templates/glycomics.R) and
  [glycoproteomics](assets/templates/glycoproteomics.R) — covering import,
  `auto_clean()`, PCA, differential expression, motif quantification, derived
  traits, and study-design guardrails.
- **Live API verification:** how to inspect local package checkouts,
  installed R help, vignettes, pkgdown sites, changelogs, and GitHub issues
  to confirm signatures against the active package version.
- **Current installation guidance:** where to look up authoritative ecosystem
  and per-package installation instructions instead of relying on stale
  commands.

<div align="center">

```text
import/load → organize → clean → analyze → visualize
                   ↕
 represent → parse → annotate → motifs/queries/traits → draw/pathways
```

</div>

## Install

Install from your project directory using the
[Skills CLI](https://github.com/vercel-labs/skills):

```sh
npx skills add glycoverse/glycoverse.skill
```

To install specifically for Codex, append `-a codex`:

```sh
npx skills add glycoverse/glycoverse.skill -a codex
```

> [!NOTE]
> Installing this skill only adds agent instructions — it does not install or
> modify any R packages in your environment.

## Use

Once installed, compatible coding agents load the skill automatically on
Glycoverse tasks. When your agent supports explicit skill mentions (such as
`$glycoverse` in Codex), you can invoke it directly:

```text
Use $glycoverse to build an R workflow that imports pGlyco3 results,
cleans the experiment, runs differential analysis, and plots the result.
```

It works equally well for targeted discovery and code review:

```text
Use $glycoverse to find the right package and current documentation for
parsing WURCS and searching for a glycan motif.
```

```text
Use $glycoverse to review this R script for invented or outdated Glycoverse API calls.
```

## Package map

| Area | Packages | Purpose |
|---|---|---|
| Ecosystem | `glycoverse` | Install, load, and manage the ecosystem |
| Omics | `glyexp`, `glyread`, `glyhub`, `glyclean`, `glystats`, `glyvis` | Move from experimental data to analysis and visualization |
| Structures | `glyrepr`, `glyparse`, `glymotif`, `glyrex`, `glydet`, `glydraw` | Represent, parse, inspect, quantify, and draw glycans |
| Specialized | `glydb`, `glyanno`, `glyenzy`, `glyfun` | Database access, annotation, biosynthesis, and enrichment |

The function index covers published releases only and excludes unreleased
development APIs. Package links live in
[`references/packages.md`](references/packages.md), task-to-function
discovery lives in
[`references/functionality-catalog.md`](references/functionality-catalog.md),
live documentation lookup lives in
[`references/help-resources.md`](references/help-resources.md), and
end-to-end R starter scripts live in [`assets/templates/`](assets/templates/).

## Repository layout

```text
.
├── SKILL.md                     # Skill entrypoint, core concepts, and workflow rules
├── agents/
│   └── openai.yaml              # Optional Codex UI metadata
├── assets/
│   ├── glycoverse-skill.png     # Skill icon
│   └── templates/
│       ├── glycomics.R          # End-to-end glycomics workflow template
│       └── glycoproteomics.R    # End-to-end glycoproteomics workflow template
└── references/
    ├── functionality-catalog.md # Task-to-function discovery index
    ├── help-resources.md        # Authoritative documentation and verification workflow
    └── packages.md              # Package overview and documentation links
```

## Design principles

- **Capability-first:** check the task-to-function index before rebuilding an
  analysis from generic R components.
- **Template-backed:** ground glycomics and glycoproteomics pipelines in
  tutorial-derived R templates and study-design guardrails.
- **Fresh by design:** treat catalog entries as discovery hints and verify
  signatures against current documentation rather than assuming APIs stay
  unchanged.
- **Source-aware:** prefer checked-out package source and version-matched
  installed R help over online docs or memory.
- **Composable:** load supporting references on demand and choose the
  smallest set of packages that solves the task.
- **Portable:** follow the open [Agent Skills](https://agentskills.io/)
  `SKILL.md` format used across modern coding agents.

## Links

- [Glycoverse website](https://glycoverse.org.cn/)
- [Glycoverse documentation](https://glycoverse.github.io/glycoverse/)
- [Glycoverse tutorials](https://glycoverse.github.io/glycoverse-tutorial/)
- [Glycoverse on GitHub](https://github.com/glycoverse)
- [Glycoverse R-universe](https://glycoverse.r-universe.dev/)
- [Agent Skills specification](https://agentskills.io/)
- [Skills CLI](https://github.com/vercel-labs/skills)

---

<div align="center">
  <sub>Built for coding agents that check the docs before writing the pipeline.</sub>
</div>

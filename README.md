<div align="center">

<img src="assets/glycoverse-skill.png" alt="Glycoverse skill logo" width="360">

# Glycoverse Agent Skill

### Give your coding agent a map of the Glycoverse R ecosystem.

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-compatible-0f766e?style=for-the-badge)](https://agentskills.io/)
[![Install with Skillfish](https://img.shields.io/badge/Skillfish-install-2563eb?style=for-the-badge)](https://www.npmjs.com/package/skillfish)
[![Glycoverse](https://img.shields.io/badge/Glycoverse-ecosystem-f97316?style=for-the-badge)](https://glycoverse.org.cn/)

<p>
  A compact, source-aware skill that helps AI coding agents choose the right
  Glycoverse packages and discover authoritative, up-to-date help.
</p>

</div>

---

## What your agent learns

This skill gives an agent the context it needs to navigate Glycoverse without
stuffing every package manual into its prompt:

- the broad responsibility of every Glycoverse package;
- concrete task-to-function mappings for every package, so existing analyses
  are discovered before custom code is written;
- how to find installed R help, pkgdown references, vignettes, source code,
  examples, changelogs, and issue trackers;
- how to verify functions and arguments against the live API before proposing
  code;
- where to find the current ecosystem and individual-package installation
  instructions.

<div align="center">

```text
import/load → organize → clean → analyze → visualize
                   ↕
 represent → parse → annotate → motifs/queries/traits → draw/pathways
```

</div>

## Install

Install directly from this GitHub repository with
[Skillfish](https://www.npmjs.com/package/skillfish):

```sh
npx skillfish add glycoverse/glycoverse.skill
```

If you already use the global Skillfish CLI:

```sh
skillfish add glycoverse/glycoverse.skill
```

Skillfish discovers the root [`SKILL.md`](SKILL.md) automatically and installs
it for the coding agents detected on your machine. This repository does not
install or modify any R packages by itself.

## Use

Invoke the skill explicitly when your agent supports named skills:

```text
Use $glycoverse to build an R workflow that imports pGlyco3 results,
cleans the experiment, runs differential analysis, and plots the result.
```

It also supports focused questions:

```text
Use $glycoverse to find the right package and current documentation for
parsing WURCS and searching for a glycan motif.
```

```text
Use $glycoverse to review this script for invented or outdated API calls.
```

## Package map

| Area | Packages | Purpose |
|---|---|---|
| Ecosystem | `glycoverse` | Install, load, and manage the ecosystem |
| Omics | `glyexp`, `glyread`, `glyhub`, `glyclean`, `glystats`, `glyvis` | Move from experimental data to analysis and communication |
| Structures | `glyrepr`, `glyparse`, `glymotif`, `glyrex`, `glydet`, `glydraw` | Represent, parse, inspect, quantify, and draw glycans |
| Specialized | `glydb`, `glyanno`, `glyenzy`, `glyfun` | Database access, annotation, biosynthesis, and enrichment |

The function index covers published releases, with a dated release baseline;
unreleased development APIs are excluded.

The stable package-routing map lives in
[`references/packages.md`](references/packages.md). The task-oriented function
index lives in
[`references/functionality-catalog.md`](references/functionality-catalog.md),
and the current-help discovery workflow lives in
[`references/help-resources.md`](references/help-resources.md).

## Repository layout

```text
.
├── SKILL.md                     # Agent workflow and routing instructions
├── agents/openai.yaml           # Optional Codex-facing UI metadata
└── references/
    ├── functionality-catalog.md # Task-to-function discovery index
    ├── help-resources.md        # Authoritative documentation workflow
    └── packages.md              # Package catalog and selection guide
```

## Design principles

- **Capability-aware:** search a concrete function index before rebuilding an
  analysis from generic components.
- **Fresh by design:** verify catalog candidates against current documentation
  instead of assuming signatures remain unchanged.
- **Source-aware:** prefer checked-out source and version-matched installed help.
- **Progressive:** use a small entrypoint to route to the relevant reference or
  section; focused edits do not require a full documentation pass.
- **Outcome-driven:** complete and check the requested workflow, with discovery
  and verification scaled to the change.
- **Composable:** choose the smallest set of packages that solves the task.
- **Portable:** follow the standard `SKILL.md` format used by modern coding
  agents and Skillfish.

The instruction structure follows OpenAI's
[Rethinking skills and prompts for GPT-6 Astra](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra):
keep the discovery description concise, load guidance by task, and state useful
boundaries and completion criteria instead of prescribing a fixed itinerary.

## Links

- [Glycoverse website](https://glycoverse.org.cn/)
- [Glycoverse documentation](https://glycoverse.github.io/glycoverse/)
- [Glycoverse on GitHub](https://github.com/glycoverse)
- [Glycoverse R-universe](https://glycoverse.r-universe.dev/)
- [Agent Skills specification](https://agentskills.io/)
- [Skillfish](https://www.npmjs.com/package/skillfish)

---

<div align="center">
  <sub>Built for agents that should check the docs before they write the pipeline.</sub>
</div>

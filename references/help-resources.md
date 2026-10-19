# Discover current Glycoverse help

Use the sections relevant to the question. Ground API claims in the target
checkout or installed version; use official online documentation when local
sources are unavailable. Existing evidence for an unchanged call can be reused.

## Version context

Determine which situation applies:

- **Package checkout:** the user is working inside a Glycoverse repository.
- **Installed package:** the task concerns code running in a local R library.
- **No local package:** only online discovery is possible.

For an installed package, check its version:

```r
packageVersion("glyexp")
```

For a checkout, use `DESCRIPTION` and the current Git revision. A checkout
may be newer than the installed package, so do not mix their documentation
silently. For catalog maintenance, use the published release tag instead of
checkout HEAD; a function present only on a development branch is not eligible
for the released-function catalog. See the [release baseline](packages.md#release-baseline).

## Choose an authoritative source

### In a package checkout

Use the files that answer the question:

- `DESCRIPTION` for scope, version, dependencies, and project URLs.
- `NAMESPACE` and roxygen source under `R/` for exports and signatures.
- `man/*.Rd` for generated function documentation.
- `tests/testthat/` for behavior, edge cases, and class contracts.
- `vignettes/`, `README.Rmd`, and examples for intended workflows.
- `NEWS.md` for migrations, deprecations, and recent behavior changes.

Use fast targeted searches:

```sh
rg -n "function_name|class_name|error fragment" R man tests vignettes NEWS.md
rg -n "^export|^exportMethods|^S3method" NAMESPACE
```

If executing development code, load the checkout so probes do not accidentally
use an older installed version:

```r
devtools::load_all()
```

### From an installed package

Discover the actual public surface rather than guessing names:

```r
help(package = "glyexp")
getNamespaceExports("glyexp")
ls("package:glyexp") # after library(glyexp)
```

Inspect a candidate only after discovering it:

```r
help("function_name", package = "glyexp")
args(glyexp::function_name)
example("function_name", package = "glyexp")
```

Run examples when they help establish behavior and their side effects are in
scope; reading help or inspecting arguments may be sufficient.

Find workflow documentation shipped with that version:

```r
vignette(package = "glyexp")
vignette("vignette-name", package = "glyexp")
```

For an S3 or S4 behavior question, inspect registered methods as appropriate:

```r
methods(class = "class_name")
methods("generic_name")
showMethods("generic_name", where = getNamespace("glyexp"))
```

### Online

Use current official sources in this order:

1. Package pkgdown site: `https://glycoverse.github.io/<package>/`
2. Package source: `https://github.com/glycoverse/<package>`
3. Published package/manual: `https://glycoverse.r-universe.dev/`
4. Ecosystem overview: <https://glycoverse.org.cn/>

On pkgdown, use **Reference** for calls, **Articles** for workflows, and
**Changelog** for migrations. If a vignette
example conflicts with a newer changelog entry or current function reference,
follow the newer source and verify in code or tests. On GitHub, inspect
the corresponding files or release tag. Search open and closed issues for
known errors or fixes when troubleshooting.

## API contracts

For calls being introduced, changed, or diagnosed, establish:

- the function is exported by the package/version in scope;
- its argument names, defaults, and accepted input classes;
- its return type and any metadata or attributes the next step requires;
- whether the function or workflow is deprecated or superseded;
- which package owns the function;
- whether the example applies to glycomics, glycoproteomics, or both.

When a downstream call consumes an upstream result, verify the handoff in both
packages. Documentation in one package alone does not prove cross-package
compatibility.

## Conflicting documentation

Use this precedence:

1. Tests and source in the exact checkout being changed.
2. Installed help matching the version that reproduces the behavior.
3. Documentation for that same released version.
4. Development pkgdown documentation and the default GitHub branch.
5. Old examples, blog posts, and search snippets.

If sources describe different versions, name the versions and do not combine
their APIs. If current behavior cannot be verified, label code as conceptual or
ask for the relevant package version instead of presenting a guess as runnable.

## Installation

When installation or a dependency change is part of the request, use the
current **Installation** section of the target package site. For the complete
ecosystem, start at <https://glycoverse.github.io/glycoverse/>. Confirm the
repository and dependency instructions there rather than reusing an old command.

## Troubleshooting and issue reports

Start with the failing public call, its inputs, the exact error or incorrect
result, and the affected package version. Collect further evidence as needed.
For a reproducible package-bug report, include:

- a minimal reproducible example;
- the exact error or warning;
- relevant input structure with sensitive data removed;
- `sessionInfo()` and affected package versions;
- expected and observed results;
- links to the documentation and issues already checked.

Search the package's open and closed GitHub issues for the exact error fragment,
function name, and relevant class name. Use the repository's support or issue
template when one exists. Prepare the report locally; submit it when the user
has requested or authorized issue filing.

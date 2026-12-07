# Case study template: https://glycoverse.github.io/glycoverse-tutorial/tutorials/glycomics.html#tldr
# Example paths are relative to the tutorial tutorials/ directory.

# Load the packages
library(tidyverse)
library(glycoverse)
library(SummarizedExperiment)

# Read the data and assign candidate structures
sample_info <- read_csv("data/sample-info.csv", show_col_types = FALSE)

raw_exp <- read_glyhunter(
  "data/glyhunter.csv",
  sample_info = sample_info
) |>
  filter_col(group != "QC") |>
  mutate_col(group = factor(group, levels = c("H", "M", "Y", "C"))) |>
  mutate_row(
    glycan_structure = glyanno::comp_to_struc(
      glycan_composition, species = "Homo sapiens", glycan_type = "N",
      structure_level = "topological", return_best = TRUE
    )
  ) |>
  filter_row(!is.na(glycan_structure)) |>
  standardize_variable()

# Preprocess the data
clean_exp <- auto_clean(raw_exp)

# CoDA transformation
coda_exp <- auto_coda(clean_exp)

# Perform PCA
pca_res <- gly_pca(coda_exp)
autoplot(pca_res)

# Perform differential expression analysis
anova_res <- gly_anova(coda_exp, contrasts = "H_vs_C")
get_tidy_result(anova_res, "main_test")

# Perform branch motif analysis. (only N-glycans)
motif_exp <- quantify_motifs(clean_exp, branch_motifs())
motif_anova_res <- gly_anova(motif_exp)
get_tidy_result(motif_anova_res, "main_test")

# Perform derived trait analysis
trait_exp <- derive_traits(clean_exp)
trait_anova_res <- gly_anova(trait_exp)
get_tidy_result(trait_anova_res, "main_test")

# Case study template: https://glycoverse.github.io/glycoverse-tutorial/tutorials/glycoproteomics.html#tldr
# Example paths are relative to the tutorial tutorials/ directory.

# Load the packages
library(tidyverse)
library(glycoverse)
library(SummarizedExperiment)

# Read the data
raw_exp <- read_pglyco3_pglycoquant(
  "data/Quant.spectra.list",
  parse_structure = TRUE
) |>
  mutate_col(
    .sample = str_remove(str_split_i(.sample, "-", -1), "_"),
    group = factor(str_sub(.sample, 1, 1), levels = c("H", "M", "Y", "C"))
  )

# Preprocess the data
clean_exp <- auto_clean(raw_exp)

# Perform PCA
pca_res <- gly_pca(clean_exp)
autoplot(pca_res)

# Perform differential expression analysis
limma_res <- gly_limma(clean_exp)
get_tidy_result(limma_res)

# Perform motif analysis
motifs <- c(
  lewis_by = "dHex(??-?)Hex(??-?)[dHex(??-?)]HexNAc(??-",
  lewis_ax = "Hex(??-?)[dHex(??-?)]HexNAc(??-",
  sia_lewis_ax = "NeuAc(??-?)Hex(??-?)[dHex(??-?)]HexNAc(??-"
)
motif_exp <- quantify_motifs(clean_exp, motifs)
motif_anova_res <- gly_anova(motif_exp)
get_tidy_result(motif_anova_res, "main_test")

# Perform derived trait analysis
trait_exp <- derive_traits(clean_exp)
trait_anova_res <- gly_anova(trait_exp)
get_tidy_result(trait_anova_res, "main_test")

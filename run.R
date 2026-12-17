#!/usr/bin/env Rscript
# ANNO module: SingleR cell-type annotation against a celldex reference.
#
# Output (omnibenchmark api 0.8): annotations_tsv, written to the path given as
# --output annotations_tsv=PATH; columns cell_id, predicted_labels.

suppressPackageStartupMessages({
  library(obkit)
})

# Inputs from the ANNO stage schema (--normalized_selected_h5). Params have no
# defaults: the plan passes it.
#   reference  celldex reference to annotate against (labels: label.main)
args <- cli_schema("src/common/schema/ANNO.json") |>
  cli_params(
    reference = cli_param("character",
                          choices = c("HumanPrimaryCellAtlasData", "BlueprintEncodeData"))
  ) |>
  cli_outputs("annotations_tsv") |>
  cli_parse()

# logging
print_cmdline()
print_args(args)


annotate_cells <- function(args){
  suppressPackageStartupMessages({
    library(HDF5Array)
    library(Matrix)
    library(celldex)
    library(SingleR)
    library(data.table)
  })
  #load the expression Matrix - adapted from https://github.com/omni-scrna/scrapper/blob/main/pca.R
  m <- TENxMatrix(args$normalized_selected_h5, group = "matrix")
  m <- as(m, "dgCMatrix") # read into memory
  #load the reference - coded along the `singleR` vignettes
  #https://www.bioconductor.org/packages/release/bioc/vignettes/SingleR/inst/doc/SingleR.html
  ref <- switch(args$reference,
    HumanPrimaryCellAtlasData = HumanPrimaryCellAtlasData(),
    BlueprintEncodeData       = BlueprintEncodeData()
  )
  prediction <- SingleR(test = m, ref = ref, assay.type.test=1,
    labels = ref$label.main)

  out <- args$outputs[["annotations_tsv"]]
  fwrite(data.frame(cell_id = rownames(prediction), predicted_labels = prediction$labels), out,
         sep = "\t", quote = FALSE, row.names = FALSE)
  cat(sprintf("  wrote: %s\n", out))
}


annotate_cells(args)

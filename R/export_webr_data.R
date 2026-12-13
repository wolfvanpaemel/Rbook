# Export datasets for WebR
# Run from the Quarto project root

data_env <- new.env(parent = globalenv())

source(
  "R/setup.R",
  local = data_env
)

dir.create(
  "data",
  showWarnings = FALSE
)

webr_objects <- c(
  "afl.margins",
  "sales.by.month",
  "parenthood",
  "clin.trial",
  "sales",
  "royalty",
  "greeting",
  "months",
  "no.sales.this.month",
  "stock.levels",
 "profit",
  "text",
  "hw",
  "ng",
  "speaker",
  "utterance",
  "itng",
  "group.numeric",
  "cake.1",
  "cake.2",
  "Mr",
  "M",
  "cake.mat1",
  "cake.mat2",
  "partial",
  "group.f",
  "age",
  "score",
  "group.df",
  "gender",
  "expt",
  "garden",
  "Fibonacci",
  "afl.finalists",
  "freq",
  "teams"
)


stopifnot(
  all(vapply(
    webr_objects,
    exists,
    logical(1),
    envir = data_env,
    inherits = FALSE
  ))
)

save(
  list = webr_objects,
  file = "data/webr-data.RData",
  envir = data_env
)

message("WebR data exported successfully.")

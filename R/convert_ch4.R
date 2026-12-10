# Convert Learnr exercises in chapter 4
# Preview only: no files are modified

file <- "chapters/04-functions.qmd"

lines <- readLines(file, encoding = "UTF-8", warn = FALSE)

fence <- strrep(intToUtf8(96), 3)

exercise_lines <- grep(
  "exercise *= *(TRUE|T)",
  lines
)

get_label <- function(header) {
  x <- sub(".*[{]r +", "", header)
  sub("[, }].*", "", x)
}

labels <- vapply(
  lines[exercise_lines],
  get_label,
  character(1)
)

closing_lines <- integer(length(exercise_lines))

for (i in seq_along(exercise_lines)) {
  start <- exercise_lines[i]
  
  closing_lines[i] <- which(
    seq_along(lines) > start &
      trimws(lines) == fence
  )[1]
  
  if (is.na(closing_lines[i])) {
    stop("Missing closing fence at line ", start)
  }
  
  if (closing_lines[i] > start + 2) {
    stop("Non-empty exercise at line ", start)
  }
}

data_exercises <- c(
  "AFLsumX",
  "AFLsum2v",
  "AFLsum3v",
  "AFLmeanZ",
  "ARLlarger",
  "ARLindex",
  "tolower",
  "paste2X",
  "paste3X"
)

converted_lines <- lines

for (i in rev(seq_along(exercise_lines))) {
  start <- exercise_lines[i]
  end <- closing_lines[i]
  label <- labels[i]
  
  new_chunk <- c(
    paste0(fence, "{webr}"),
    paste0("#| exercise: ", label),
    "",
    fence
  )
  
  if (label %in% data_exercises) {
    setup_chunk <- c(
      paste0(fence, "{webr}"),
      "#| setup: true",
      paste0("#| exercise: ", label),
      "",
      'load("data/webr-data.RData")',
      fence,
      ""
    )
    
    new_chunk <- c(setup_chunk, new_chunk)
  }
  
  converted_lines <- append(
    converted_lines[-seq.int(start, end)],
    new_chunk,
    after = start - 1
  )
}

cat("Oorspronkelijke regels:", length(lines), "\n")
cat("Geconverteerde regels:", length(converted_lines), "\n")
cat("Aantal oefeningen:", length(exercise_lines), "\n")
cat("Met data-setup:", sum(labels %in% data_exercises), "\n")
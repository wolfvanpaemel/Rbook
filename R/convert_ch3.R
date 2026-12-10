# Preview conversion of Learnr exercises in chapter 3
# Read-only: no files are modified

file <- "chapters/03-more-fun.qmd"

lines <- readLines(
  file,
  encoding = "UTF-8",
  warn = FALSE
)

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

report <- data.frame(
  line = exercise_lines,
  label = labels
)

print(report, row.names = FALSE)

cat("\nAantal oefeningen:", nrow(report), "\n")

fence <- strrep(intToUtf8(96), 3)

closing_lines <- integer(length(exercise_lines))

for (i in seq_along(exercise_lines)) {
  
  start <- exercise_lines[i]
  
  candidates <- which(
    seq_along(lines) > start &
      trimws(lines) == fence
  )
  
  if (length(candidates) == 0) {
    stop("Geen afsluitende fence gevonden op regel ", start)
  }
  
  closing_lines[i] <- candidates[1]
}

chunk_report <- data.frame(
  label = labels,
  start = exercise_lines,
  end = closing_lines,
  content_lines = closing_lines - exercise_lines - 1
)

print(chunk_report, row.names = FALSE)



# Generate WebR conversion without modifying files

converted_lines <- lines

data_exercises <- c(
  "sumHH", "sumHZ",
  "month_ex", "month_ex2", "char",
  "sumlol", "int", "inZ"
)

fence <- strrep(intToUtf8(96), 3)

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
  
  # Replace the entire original chunk, including closing fence
  converted_lines <- append(
    converted_lines[-seq.int(start, end)],
    new_chunk,
    after = start - 1
  )
}

cat("Oorspronkelijke regels:", length(lines), "\n")
cat("Geconverteerde regels:", length(converted_lines), "\n")
cat("WebR-oefeningen:", length(exercise_lines), "\n")

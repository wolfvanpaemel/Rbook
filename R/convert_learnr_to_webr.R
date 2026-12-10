# Preview conversion of Learnr exercises to WebR
# No files are modified

file <- "chapters/02-getting-started.qmd"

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
  label = labels,
  stringsAsFactors = FALSE
)

print(report, row.names = FALSE)

cat(
  "\nAantal oefeningen:",
  nrow(report),
  "\n"
)


fence <- strrep(intToUtf8(96), 3)

has_code <- logical(length(exercise_lines))

for (i in seq_along(exercise_lines)) {
  
  start <- exercise_lines[i]
  
  end <- which(
    seq_along(lines) > start &
      trimws(lines) == fence
  )[1]
  
  if (is.na(end)) {
    stop("Geen afsluiting gevonden voor oefening op regel ", start)
  }
  
  content <- lines[seq.int(start + 1, end - 1)]
  
  has_code[i] <- any(nzchar(trimws(content)))
}

report$has_code <- has_code

print(report, row.names = FALSE)

cat("Oefeningen met bestaande code:", sum(has_code), "\n")


report$needs_setup <- grepl(
  "exercise.setup",
  lines[exercise_lines],
  fixed = TRUE
)

print(
  report[report$needs_setup, c("label", "needs_setup")],
  row.names = FALSE
)


# Preview only: no files are modified

data_exercises <- c(
  "sales_ex",
  "sales_exx",
  "sales3",
  "sumz"
)

preview <- data.frame(
  label = report$label,
  conversion = ifelse(
    report$label %in% data_exercises,
    "WebR + hidden data setup",
    "WebR empty editor"
  )
)

print(preview, row.names = FALSE)

cat(
  "\nTotal exercises:", nrow(preview),
  "\nWith data setup:", sum(report$label %in% data_exercises),
  "\nWithout data setup:", sum(!report$label %in% data_exercises),
  "\n"
)


# Generate converted chapter in memory only

converted_lines <- lines

data_exercises <- c(
  "sales_ex",
  "sales_exx",
  "sales3",
  "sumz"
)

fence <- strrep(intToUtf8(96), 3)

for (i in rev(seq_along(exercise_lines))) {
  
  pos <- exercise_lines[i]
  label <- report$label[i]
  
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
  
  # Remove both the old opening and closing fence
  converted_lines <- converted_lines[-c(pos, pos + 1)]
  
  # Insert the new WebR chunk
  converted_lines <- append(
    converted_lines,
    new_chunk,
    after = pos - 1
  )
}

cat("Oorspronkelijk aantal regels:", length(lines), "\n")
cat("Nieuw aantal regels:", length(converted_lines), "\n")
cat("Aantal WebR-oefeningen:",
    sum(grepl("#| exercise:", converted_lines, fixed = TRUE)),
    "\n")

# Inventory solution chunks
# Read-only: no files are modified

#file <- "chapters/03-more-fun.qmd"
file <- "chapters/04-functions.qmd"

lines <- readLines(
  file,
  encoding = "UTF-8",
  warn = FALSE
)

fence <- strrep(intToUtf8(96), 3)

# Find R chunks whose labels end in -solution
#pattern <- paste0(
#  "^",
#  fence,
#  "[{]r[[:space:]]+[^, }]+-solution"
#)

pattern <- paste0(
  "^",
  fence,
  "[{]r[[:space:]]+[^, }]+-solution"
)

starts <- grep(pattern, lines)

ends <- integer(length(starts))

for (i in seq_along(starts)) {
  candidates <- which(
    seq_along(lines) > starts[i] &
      trimws(lines) == fence
  )
  
  if (length(candidates) == 0) {
    stop("Missing closing fence at line ", starts[i])
  }
  
  ends[i] <- candidates[1]
}

report <- data.frame(
  start = starts,
  end = ends,
  header = lines[starts]
)

print(report, row.names = FALSE)

cat("\nAantal oplossingen:", nrow(report), "\n")

# Generate converted solutions in memory only

converted_lines <- lines

for (i in rev(seq_along(starts))) {
  
  start <- starts[i]
  end <- ends[i]
  
  # Preserve the original R code
  code <- lines[seq.int(start + 1, end - 1)]
  
  new_block <- c(
    '::: {.callout-tip title="Show solution" collapse="true"}',
    "",
    paste0(fence, "r"),
    code,
    fence,
    "",
    ":::"
  )
  
  # Replace the complete old chunk
  converted_lines <- append(
    converted_lines[-seq.int(start, end)],
    new_block,
    after = start - 1
  )
}

cat("Oorspronkelijke regels:", length(lines), "\n")
cat("Geconverteerde regels:", length(converted_lines), "\n")

cat(
  "Resterende oude oplossingschunks:",
  sum(grepl("-solution}", converted_lines, fixed = TRUE)),
  "\n"
)
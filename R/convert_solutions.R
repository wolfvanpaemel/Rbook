# Inventory solution chunks
# Read-only: no files are modified

file <- "chapters/03-more-fun.qmd"

lines <- readLines(
  file,
  encoding = "UTF-8",
  warn = FALSE
)

fence <- strrep(intToUtf8(96), 3)

# Find R chunks whose labels end in -solution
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

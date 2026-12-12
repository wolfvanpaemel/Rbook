# Chapter 7: preview conversion
# No files are modified

fence <- strrep(intToUtf8(96), 3)

starts <- c(active_lines, active_solutions)

ends <- vapply(starts, function(p) {
  candidates <- which(
    seq_along(lines) > p &
      trimws(lines) == fence
  )
  if (length(candidates) == 0) {
    stop("Missing closing fence at line ", p)
  }
  candidates[1]
}, integer(1))

# Check for overlapping chunks
ord <- order(starts)
stopifnot(
  all(starts[ord][-1] > ends[ord][-length(ord)])
)

# Retrieve original names_profit setup
p <- grep("```{r names_profit}", lines, fixed = TRUE)
stopifnot(length(p) == 1)

q <- which(
  seq_along(lines) > p &
    trimws(lines) == fence
)[1]

profit_code <- lines[seq.int(p + 1, q - 1)]

# Generate replacements
replacements <- vector("list", length(starts))

for (i in seq_along(active_lines)) {
  
  label <- report$exercise[i]
  setup_name <- report$setup[i]
  
  code <- if (setup_name == "names_profit") {
    profit_code
  } else if (setup_name == "alldata") {
    'load("data/webr-data.RData")'
  } else {
    stop("Unknown setup: ", setup_name)
  }
  
  replacements[[i]] <- c(
    paste0(fence, "{webr}"),
    "#| setup: true",
    paste0("#| exercise: ", label),
    code,
    fence,
    paste0(fence, "{webr}"),
    paste0("#| exercise: ", label),
    "",
    fence
  )
}

# Convert active solutions
for (i in seq_along(active_solutions)) {
  
  j <- length(active_lines) + i
  
  original_code <- lines[
    seq.int(starts[j] + 1, ends[j] - 1)
  ]
  
  replacements[[j]] <- c(
    '::: {.callout-tip title="Show solution" collapse="true"}',
    "",
    paste0(fence, "r"),
    original_code,
    fence,
    "",
    ":::"
  )
}

# Apply replacements in memory, bottom to top
converted_lines <- lines

for (i in order(starts, decreasing = TRUE)) {
  
  converted_lines <- append(
    converted_lines[-seq.int(starts[i], ends[i])],
    replacements[[i]],
    after = starts[i] - 1
  )
}

cat("WebR-chunks:",
    sum(converted_lines == paste0(fence, "{webr}")),
    "\n")

cat("Solution callouts:",
    sum(grepl('title="Show solution"',
              converted_lines, fixed = TRUE)),
    "\n")
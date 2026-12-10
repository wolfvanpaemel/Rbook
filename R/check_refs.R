# ============================================================
# CHECK QUARTO CROSS-REFERENCES
# Introduction to R: Basics
#
# Read-only: no files are modified.
# Run from the Quarto project root.
# ============================================================


# ------------------------------------------------------------
# 1. Find project files
# ------------------------------------------------------------

files <- c(
  "index.qmd",
  list.files(
    "chapters",
    pattern = "\\.qmd$",
    full.names = TRUE
  )
)

if (!all(file.exists(files))) {
  stop(
    "Some files were not found. ",
    "Make sure your working directory is the Quarto project root."
  )
}

contents <- lapply(
  files,
  readLines,
  encoding = "UTF-8",
  warn = FALSE
)

names(contents) <- files


# ------------------------------------------------------------
# 2. Helper functions
# ------------------------------------------------------------

extract_matches <- function(text, pattern) {
  
  matches <- gregexpr(
    pattern,
    text,
    perl = TRUE
  )
  
  result <- regmatches(text, matches)
  
  unlist(result, use.names = FALSE)
}


find_lines <- function(pattern) {
  
  results <- list()
  
  for (file in names(contents)) {
    
    text <- contents[[file]]
    
    hits <- grep(
      pattern,
      text,
      perl = TRUE
    )
    
    if (length(hits) > 0) {
      
      results[[file]] <- data.frame(
        file = file,
        line = hits,
        text = trimws(text[hits]),
        stringsAsFactors = FALSE
      )
      
    }
  }
  
  if (length(results) == 0) {
    return(data.frame(
      file = character(),
      line = integer(),
      text = character()
    ))
  }
  
  do.call(rbind, results)
}


# ------------------------------------------------------------
# 3. Old Bookdown references
# ------------------------------------------------------------

old_refs <- find_lines(
  "@ref\\([^)]+\\)"
)


# ------------------------------------------------------------
# 4. Collect Quarto references
# ------------------------------------------------------------

references <- unlist(
  lapply(
    contents,
    extract_matches,
    pattern = "@(sec|fig|tbl)-[A-Za-z0-9._-]+"
  ),
  use.names = FALSE
)

references <- sub(
  "^@",
  "",
  references
)

references <- unique(references)


# ------------------------------------------------------------
# 5. Collect section definitions
# ------------------------------------------------------------

section_definitions <- character()

for (text in contents) {
  
  heading_lines <- grep(
    "^#{1,6}[[:space:]].*\\{#sec-[A-Za-z0-9._-]+",
    text,
    value = TRUE
  )
  
  if (length(heading_lines) > 0) {
    
    labels <- extract_matches(
      heading_lines,
      "sec-[A-Za-z0-9._-]+"
    )
    
    section_definitions <- c(
      section_definitions,
      labels
    )
  }
}


# ------------------------------------------------------------
# 6. Collect figure and table chunk definitions
# ------------------------------------------------------------

# ------------------------------------------------------------
# 6. Collect figure and table chunk definitions
# ------------------------------------------------------------

chunk_definitions <- character()

for (text in contents) {
  
  # Find R chunk headers
  chunk_headers <- grep(
    "^```\\{r ",
    text,
    value = TRUE
  )
  
  if (length(chunk_headers) > 0) {
    
    # Extract the first word after {r
    labels <- sub(
      "^```\\{r +([^, }]+).*$",
      "\\1",
      chunk_headers
    )
    
    # Keep only figure and table labels
    labels <- labels[
      grepl("^(fig|tbl)-", labels)
    ]
    
    chunk_definitions <- c(
      chunk_definitions,
      labels
    )
  }
  
  # Find Quarto cell labels
  option_lines <- grep(
    "^#\\|[[:space:]]*label:",
    trimws(text),
    value = TRUE
  )
  
  if (length(option_lines) > 0) {
    
    labels <- sub(
      "^#\\|[[:space:]]*label:[[:space:]]*",
      "",
      option_lines
    )
    
    labels <- labels[
      grepl("^(fig|tbl)-", labels)
    ]
    
    chunk_definitions <- c(
      chunk_definitions,
      labels
    )
  }
}  
  
  # ------------------------------------------------------------
  # 7. Combine all definitions
  # ------------------------------------------------------------
  
  definitions <- c(
    section_definitions,
    chunk_definitions
  )
  
  unique_definitions <- unique(definitions)
  
  
  # ------------------------------------------------------------
  # 8. Find missing definitions
  # ------------------------------------------------------------
  
  missing_definitions <- setdiff(
    references,
    unique_definitions
  )
  
  
  # ------------------------------------------------------------
  # 9. Find duplicate definitions
  # ------------------------------------------------------------
  
  duplicate_definitions <- unique(
    definitions[duplicated(definitions)]
  )
  
  
  # ------------------------------------------------------------
  # 10. Find possible double prefixes
  # ------------------------------------------------------------
  
  double_prefixes <- find_lines(
    "\\b(Figure|Table|Section|Chapter)[[:space:]]+@(fig|tbl|sec)-"
  )
  
  
  # ------------------------------------------------------------
  # 11. Find XXX placeholders
  # ------------------------------------------------------------
  
  placeholders <- find_lines(
    "\\b[Xx][Xx][Xx]\\b"
  )
  
  
  # ------------------------------------------------------------
  # 12. Print summary
  # ------------------------------------------------------------
  
  cat("\n")
  cat("========================================\n")
  cat(" QUARTO CROSS-REFERENCE REPORT\n")
  cat("========================================\n\n")
  
  cat(
    "Files checked:             ",
    length(files),
    "\n"
  )
  
  cat(
    "Old Bookdown references:   ",
    nrow(old_refs),
    "\n"
  )
  
  cat(
    "Unique Quarto references:  ",
    length(references),
    "\n"
  )
  
  cat(
    "Defined labels:            ",
    length(unique_definitions),
    "\n"
  )
  
  cat(
    "Missing definitions:       ",
    length(missing_definitions),
    "\n"
  )
  
  cat(
    "Duplicate definitions:     ",
    length(duplicate_definitions),
    "\n"
  )
  
  cat(
    "Possible double prefixes:  ",
    nrow(double_prefixes),
    "\n"
  )
  
  cat(
    "XXX placeholder lines:     ",
    nrow(placeholders),
    "\n"
  )
  
  
  # ------------------------------------------------------------
  # 13. Detailed results
  # ------------------------------------------------------------
  
  cat("\n")
  cat("========================================\n")
  cat(" MISSING DEFINITIONS\n")
  cat("========================================\n")
  
  if (length(missing_definitions) == 0) {
    cat("None found.\n")
  } else {
    print(missing_definitions)
  }
  
  
  cat("\n")
  cat("========================================\n")
  cat(" DUPLICATE DEFINITIONS\n")
  cat("========================================\n")
  
  if (length(duplicate_definitions) == 0) {
    cat("None found.\n")
  } else {
    print(duplicate_definitions)
  }
  
  
  cat("\n")
  cat("========================================\n")
  cat(" OLD BOOKDOWN REFERENCES\n")
  cat("========================================\n")
  
  if (nrow(old_refs) == 0) {
    cat("None found.\n")
  } else {
    print(old_refs, row.names = FALSE)
  }
  
  
  cat("\n")
  cat("========================================\n")
  cat(" POSSIBLE DOUBLE PREFIXES\n")
  cat("========================================\n")
  
  if (nrow(double_prefixes) == 0) {
    cat("None found.\n")
  } else {
    print(double_prefixes, row.names = FALSE)
  }
  
  
  cat("\n")
  cat("========================================\n")
  cat(" XXX PLACEHOLDERS\n")
  cat("========================================\n")
  
  if (nrow(placeholders) == 0) {
    cat("None found.\n")
  } else {
    print(placeholders, row.names = FALSE)
  }
  
  
  cat("\n")
  cat("========================================\n")
  cat(" CHECK COMPLETE\n")
  cat("========================================\n")
  
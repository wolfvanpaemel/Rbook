chapter_files <- list.files(
  "chapters",
  pattern = "\\.qmd$",
  full.names = TRUE
)

find_old_refs <- function(file) {
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  hits <- grep(
    "@ref\\(",
    lines,
    fixed = FALSE
  )
  
  if (length(hits) == 0) {
    return(NULL)
  }
  
  refs <- regmatches(
    lines[hits],
    regexpr(
      "@ref\\([^)]+\\)",
      lines[hits]
    )
  )
  
  data.frame(
    file = basename(file),
    line = hits,
    reference = refs,
    text = trimws(lines[hits]),
    row.names = NULL
  )
}

ref_report <- do.call(
  rbind,
  lapply(chapter_files, find_old_refs)
)

if (is.null(ref_report)) {
  cat("Geen oude bookdown-verwijzingen gevonden.\n")
} else {
  cat("Totaal gevonden:", nrow(ref_report), "\n\n")
  
  print(
    aggregate(
      line ~ file,
      data = ref_report,
      FUN = length
    ),
    row.names = FALSE
  )
}


ref_report$label <- sub(
  "^.*@ref\\(([^)]+)\\).*$",
  "\\1",
  ref_report$reference
)

ref_report$type <- ifelse(
  grepl("^fig:", ref_report$label),
  "figure",
  ifelse(
    grepl("^tab:", ref_report$label),
    "table",
    "section_or_other"
  )
)

ref_types <- aggregate(
  line ~ type,
  data = ref_report,
  FUN = length
)

names(ref_types)[2] <- "count"

print(ref_types, row.names = FALSE)



figure_refs <- ref_report[
  ref_report$type == "figure",
]

figure_labels <- sort(
  unique(figure_refs$label)
)

cat(
  "Aantal unieke figuurlabels:",
  length(figure_labels),
  "\n\n"
)

print(figure_labels)


find_figure_chunks <- function(file) {
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  # Zoek actieve R-chunkheaders met fig.cap
  hits <- grep(
    "^```\\{r[^}]*fig\\.cap\\s*=",
    lines
  )
  
  if (length(hits) == 0) {
    return(NULL)
  }
  
  # Haal het chunklabel uit bijvoorbeeld:
  # ```{r RStudiotab, fig.cap="..."}
  labels <- sub(
    "^```\\{r\\s*([^, }]+).*$",
    "\\1",
    trimws(lines[hits])
  )
  
  data.frame(
    file = basename(file),
    line = hits,
    label = labels,
    header = trimws(lines[hits]),
    row.names = NULL
  )
}

figure_definitions <- do.call(
  rbind,
  lapply(chapter_files, find_figure_chunks)
)

if (is.null(figure_definitions)) {
  cat("Geen figuurchunks met fig.cap gevonden.\n")
} else {
  cat(
    "Aantal figuurchunks met fig.cap:",
    nrow(figure_definitions),
    "\n\n"
  )
  
  print(
    figure_definitions[, c("file", "line", "label")],
    row.names = FALSE
  )
}

referenced_labels <- sub("^fig:", "", figure_labels)
defined_labels <- figure_definitions$label

setdiff(referenced_labels, defined_labels)




table_refs <- ref_report[
  ref_report$type == "table",
]

table_labels <- sort(
  unique(table_refs$label)
)

cat(
  "Aantal tabelverwijzingen:",
  nrow(table_refs),
  "\n"
)

cat(
  "Aantal unieke tabellabels:",
  length(table_labels),
  "\n\n"
)

print(table_labels)



find_table_definitions <- function(file) {
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  hits <- grep(
    "tab\\.cap|kable\\(|kbl\\(",
    lines
  )
  
  if (length(hits) == 0) {
    return(NULL)
  }
  
  data.frame(
    file = basename(file),
    line = hits,
    text = trimws(lines[hits]),
    row.names = NULL
  )
}

table_definitions <- do.call(
  rbind,
  lapply(chapter_files, find_table_definitions)
)

print(
  table_definitions,
  row.names = FALSE
)



for (i in seq_len(nrow(table_refs))) {
  file <- file.path("chapters", table_refs$file[i])
  
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  line_number <- table_refs$line[i]
  from <- max(1, line_number - 2)
  to <- min(length(lines), line_number + 2)
  
  cat(
    "\n---",
    table_refs$file[i],
    "regel",
    line_number,
    "---\n"
  )
  
  cat(
    sprintf(
      "%d: %s\n",
      from:to,
      lines[from:to]
    )
  )
}


target_tables <- data.frame(
  file = c(
    "02-getting-started.qmd",
    "03-more-fun.qmd",
    "03-more-fun.qmd",
    "03-more-fun.qmd",
    "04-functions.qmd",
    "07-data-handling.qmd",
    "08-more-data-handling.qmd"
  ),
  kable_line = c(
    256,
    553,
    613,
    849,
    273,
    949,
    1528
  ),
  expected_label = c(
    "arithmetic1",
    "logicals",
    "logicals2",
    "asciiorder",
    "mathfunctab",
    "matrixindex",
    "textescape"
  )
)

for (i in seq_len(nrow(target_tables))) {
  file <- file.path("chapters", target_tables$file[i])
  
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  kable_line <- target_tables$kable_line[i]
  
  opening_candidates <- which(
    seq_along(lines) <= kable_line &
      grepl("^```\\{r", trimws(lines))
  )
  
  opening <- max(opening_candidates)
  
  closing_candidates <- which(
    seq_along(lines) > kable_line &
      trimws(lines) == "```"
  )
  
  closing <- min(closing_candidates)
  
  cat(
    "\n---",
    target_tables$expected_label[i],
    "|",
    target_tables$file[i],
    "| regels",
    opening,
    "tot",
    closing,
    "---\n"
  )
  
  cat(
    sprintf(
      "%d: %s\n",
      opening:closing,
      lines[opening:closing]
    )
  )
}


section_refs <- ref_report[
  ref_report$type == "section_or_other",
]

section_labels <- sort(
  unique(section_refs$label)
)

cat(
  "Aantal sectieverwijzingen:",
  nrow(section_refs),
  "\n"
)

cat(
  "Aantal unieke sectielabels:",
  length(section_labels),
  "\n\n"
)

print(section_labels)



find_section_definitions <- function(file) {
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  hits <- grep(
    "^#{1,6}[[:space:]].*\\{#[A-Za-z0-9._-]+\\}[[:space:]]*$",
    lines
  )
  
  if (length(hits) == 0) {
    return(NULL)
  }
  
  labels <- sub(
    "^.*\\{#([A-Za-z0-9._-]+)\\}[[:space:]]*$",
    "\\1",
    lines[hits]
  )
  
  titles <- sub(
    "[[:space:]]*\\{#[A-Za-z0-9._-]+\\}[[:space:]]*$",
    "",
    lines[hits]
  )
  
  titles <- sub(
    "^#{1,6}[[:space:]]+",
    "",
    titles
  )
  
  data.frame(
    file = basename(file),
    line = hits,
    label = labels,
    title = titles,
    row.names = NULL
  )
}

section_definitions <- do.call(
  rbind,
  lapply(chapter_files, find_section_definitions)
)

cat(
  "Aantal gedefinieerde sectielabels:",
  nrow(section_definitions),
  "\n"
)

referenced_section_labels <- sub(
  "^#",
  "",
  section_labels
)

missing_section_labels <- setdiff(
  referenced_section_labels,
  section_definitions$label
)

cat(
  "Aantal aangehaalde labels zonder definitie:",
  length(missing_section_labels),
  "\n\n"
)

print(missing_section_labels)



unresolved_refs <- section_refs[
  sub("^#", "", section_refs$label) %in% missing_section_labels,
]

unresolved_counts <- as.data.frame(
  table(sub("^#", "", unresolved_refs$label)),
  stringsAsFactors = FALSE
)

names(unresolved_counts) <- c("label", "count")

unresolved_counts <- unresolved_counts[
  order(-unresolved_counts$count, unresolved_counts$label),
]

print(
  unresolved_counts,
  row.names = FALSE
)

cat(
  "\nTotaal aantal onopgeloste verwijzingen:",
  sum(unresolved_counts$count),
  "\n"
)

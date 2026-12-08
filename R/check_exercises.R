chapter_files <- list.files(
  "chapters",
  pattern = "\\.qmd$",
  full.names = TRUE
)

find_exercises <- function(file) {
  lines <- readLines(file, encoding = "UTF-8", warn = FALSE)
  
  hits <- grep(
    "exercise\\s*=\\s*TRUE",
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

exercise_report <- do.call(
  rbind,
  lapply(chapter_files, find_exercises)
)

if (is.null(exercise_report)) {
  cat("Geen oude learnr-oefeningen gevonden.\n")
} else {
  print(exercise_report, row.names = FALSE)
  cat(
    "\nTotaal aantal betrokken chunkregels:",
    nrow(exercise_report),
    "\n"
  )
}

print(
  head(exercise_report, 20),
  row.names = FALSE
)


exercise_counts <- aggregate(
  line ~ file,
  data = exercise_report,
  FUN = length
)

names(exercise_counts)[2] <- "exercises"

exercise_counts <- exercise_counts[
  order(exercise_counts$file),
]

print(exercise_counts, row.names = FALSE)

cat(
  "\nTotaal:",
  sum(exercise_counts$exercises),
  "oefeningen\n"
)

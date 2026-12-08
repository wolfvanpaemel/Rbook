chapter_files <- list.files(
  "chapters",
  pattern = "\\.qmd$",
  full.names = TRUE
)

find_image_references <- function(file) {
  lines <- readLines(file, encoding = "UTF-8", warn = FALSE)
  
  hits <- grep(
    "img/|images/|\\.png|\\.jpg|\\.jpeg|\\.gif|\\.svg",
    lines,
    ignore.case = TRUE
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

image_report <- do.call(
  rbind,
  lapply(chapter_files, find_image_references)
)

if (is.null(image_report)) {
  cat("Geen afbeeldingsverwijzingen gevonden.\n")
} else {
  cat("Totaal gevonden:", nrow(image_report), "\n\n")
  print(head(image_report, 20), row.names = FALSE)
}


chapter_files <- list.files(
  "chapters",
  pattern = "\\.qmd$",
  full.names = TRUE
)

for (file in chapter_files) {
  lines <- readLines(
    file,
    encoding = "UTF-8",
    warn = FALSE
  )
  
  lines <- gsub(
    '"img/',
    '"../img/',
    lines,
    fixed = TRUE
  )
  
  writeLines(
    lines,
    file,
    useBytes = TRUE
  )
}

message("Afbeeldingspaden aangepast naar ../img/")

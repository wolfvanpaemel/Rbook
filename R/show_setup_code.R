show_setup_code <- function(variables) {
  
  setup_file <- if (file.exists("R/setup.R")) {
    "R/setup.R"
  } else {
    "../R/setup.R"
  }
  
  expr <- parse(setup_file)  
  get_definition <- function(name) {
    
    matches <- Filter(
      function(e) {
        is.call(e) &&
          identical(e[[1]], as.name("<-")) &&
          identical(e[[2]], as.name(name))
      },
      as.list(expr)
    )
    
    if (length(matches) == 0) {
      stop("Definition not found: ", name)
    }
    
    deparse(matches[[length(matches)]])
  }
  
  code <- unlist(lapply(variables, get_definition))
  
  code <- sub(
    "^group.df <-",
    "group.f <-",
    code
  )
  
  code
}
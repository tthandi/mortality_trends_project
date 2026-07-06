required_packages <- c("dplyr", "forcats", "ggplot2", "readr", "scales", "tidyr", "rmarkdown")

load_project_packages <- function() {
  invisible(lapply(required_packages, require, character.only = TRUE))
}

get_project_root <- function() {
  candidates <- unique(c(
    normalizePath(".", winslash = "/", mustWork = FALSE),
    normalizePath("..", winslash = "/", mustWork = FALSE)
  ))

  for (candidate in candidates) {
    if (file.exists(file.path(candidate, "README.md")) &&
        dir.exists(file.path(candidate, "scripts"))) {
      return(candidate)
    }
  }

  stop("Could not locate the project root. Run commands from the project root or report directory.")
}

project_path <- function(...) {
  file.path(get_project_root(), ...)
}

assert_required_columns <- function(data, required_columns) {
  missing_columns <- setdiff(required_columns, names(data))

  if (length(missing_columns) > 0) {
    stop(
      paste(
        "The input data is missing required columns:",
        paste(missing_columns, collapse = ", ")
      )
    )
  }
}

mortality_columns <- c(
  "mortrate_t",
  "mortrate_h",
  "mortrate_c",
  "mortrate_cd",
  "mortrate_d",
  "mortrate_a",
  "mortrate_resp",
  "mortrate_other"
)

required_input_columns <- c("year", "edclass", "age", "sex", "tpop", mortality_columns)

cause_labels <- c(
  "mortrate_t" = "Total mortality",
  "mortrate_h" = "Heart / circulatory disease",
  "mortrate_c" = "Cancer",
  "mortrate_cd" = "Cerebrovascular disease",
  "mortrate_d" = "Poisonings / suicide / liver disease",
  "mortrate_a" = "Accidents",
  "mortrate_resp" = "Respiratory disease",
  "mortrate_other" = "Other causes"
)

sex_labels <- c("1" = "Male", "2" = "Female")

report_palette <- c(
  "Total mortality" = "#111111",
  "Heart / circulatory disease" = "#406E8E",
  "Cancer" = "#8F2D56",
  "Cerebrovascular disease" = "#2A7F62",
  "Poisonings / suicide / liver disease" = "#D1495B",
  "Accidents" = "#EDA247",
  "Respiratory disease" = "#5B4B8A",
  "Other causes" = "#7C7C7C"
)

highlight_cause <- "Poisonings / suicide / liver disease"

load_mortality_data <- function(data_path = project_path("data", "mortality_by_age_ed_sex.csv")) {
  load_project_packages()
  mortality_data <- readr::read_tsv(data_path, show_col_types = FALSE)
  assert_required_columns(mortality_data, required_input_columns)
  mortality_data
}

weighted_average <- function(x, w) {
  sum(x * w, na.rm = TRUE) / sum(w, na.rm = TRUE)
}

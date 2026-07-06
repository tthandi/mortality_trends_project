file_args <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)

if (length(file_args) > 0) {
  script_path <- sub("^--file=", "", file_args[1])
  script_path <- gsub("~\\+~", " ", script_path)
  project_root <- dirname(dirname(normalizePath(script_path, mustWork = FALSE)))
  if (dir.exists(project_root)) {
    setwd(project_root)
  }
}

source("scripts/make_figures.R")

run_analysis <- function(render_report = TRUE) {
  write_summary_tables()
  save_all_figures()

  if (render_report && rmarkdown::pandoc_available()) {
    rmarkdown::render(
      input = project_path("report", "mortality_trends_report.Rmd"),
      output_format = "html_document",
      quiet = TRUE
    )
    message("Analysis complete. Tables, figures, and the rendered report were written to outputs/ and report/.")
  } else if (render_report) {
    message("Pandoc was not available, so the report was not rendered. Figures and tables were still generated.")
    message("Analysis complete. Tables and figures were written to outputs/.")
  } else {
    message("Analysis complete. Tables and figures were written to outputs/.")
  }
}

run_analysis()

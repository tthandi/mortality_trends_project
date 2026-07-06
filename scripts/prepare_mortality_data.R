script_root <- if (dir.exists("scripts")) "scripts" else "../scripts"
source(file.path(script_root, "utils.R"))

build_mortality_summary <- function(mortality_data = load_mortality_data()) {
  mortality_data |>
    dplyr::group_by(year, age, sex) |>
    dplyr::summarise(
      dplyr::across(
        dplyr::all_of(mortality_columns),
        ~ weighted_average(.x, tpop)
      ),
      .groups = "drop"
    ) |>
    dplyr::mutate(
      sex = dplyr::recode(as.character(sex), !!!sex_labels),
      age = factor(age, levels = sort(unique(age)))
    ) |>
    dplyr::arrange(sex, age, year)
}

build_mortality_long <- function(mortality_summary = build_mortality_summary()) {
  mortality_summary |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(mortality_columns),
      names_to = "cause_code",
      values_to = "mortality_rate"
    ) |>
    dplyr::mutate(
      cause = dplyr::recode(cause_code, !!!cause_labels),
      cause = factor(cause, levels = unname(cause_labels))
    )
}

build_age30_34_change_table <- function(mortality_long = build_mortality_long()) {
  start_year <- min(mortality_long$year, na.rm = TRUE)
  end_year <- max(mortality_long$year, na.rm = TRUE)

  mortality_long |>
    dplyr::filter(
      age == "30-34",
      cause != "Total mortality",
      year %in% c(start_year, end_year)
    ) |>
    dplyr::group_by(sex, cause) |>
    dplyr::summarise(
      change_in_rate = mortality_rate[year == end_year] - mortality_rate[year == start_year],
      .groups = "drop"
    ) |>
    dplyr::arrange(dplyr::desc(change_in_rate))
}

build_highlight_change_table <- function(mortality_long = build_mortality_long()) {
  start_year <- min(mortality_long$year, na.rm = TRUE)
  end_year <- max(mortality_long$year, na.rm = TRUE)

  mortality_long |>
    dplyr::filter(
      cause == highlight_cause,
      year %in% c(start_year, end_year)
    ) |>
    dplyr::group_by(age, sex) |>
    dplyr::summarise(
      change_in_rate = mortality_rate[year == end_year] - mortality_rate[year == start_year],
      .groups = "drop"
    ) |>
    dplyr::arrange(dplyr::desc(change_in_rate))
}

write_summary_tables <- function(output_dir = project_path("outputs", "tables")) {
  load_project_packages()
  dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

  mortality_summary <- build_mortality_summary()
  mortality_long <- build_mortality_long(mortality_summary)
  age30_34_changes <- build_age30_34_change_table(mortality_long)
  highlight_changes <- build_highlight_change_table(mortality_long)

  readr::write_csv(mortality_summary, file.path(output_dir, "mortality_summary_by_age_sex.csv"))
  readr::write_csv(mortality_long, file.path(output_dir, "mortality_long_by_age_sex_cause.csv"))
  readr::write_csv(age30_34_changes, file.path(output_dir, "age_30_34_cause_changes.csv"))
  readr::write_csv(highlight_changes, file.path(output_dir, "highlight_cause_changes_by_age_sex.csv"))

  invisible(
    list(
      mortality_summary = mortality_summary,
      mortality_long = mortality_long,
      age30_34_changes = age30_34_changes,
      highlight_changes = highlight_changes
    )
  )
}

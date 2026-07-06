script_root <- if (dir.exists("scripts")) "scripts" else "../scripts"
source(file.path(script_root, "prepare_mortality_data.R"))

base_mortality_theme <- function() {
  ggplot2::theme_minimal(base_size = 12) +
    ggplot2::theme(
      plot.title = ggplot2::element_text(face = "bold"),
      legend.title = ggplot2::element_blank(),
      legend.position = "bottom",
      panel.grid.minor = ggplot2::element_blank(),
      strip.text = ggplot2::element_text(face = "bold")
    )
}

plot_total_mortality_by_age <- function(mortality_long = build_mortality_long()) {
  mortality_long |>
    dplyr::filter(cause == "Total mortality") |>
    ggplot2::ggplot(ggplot2::aes(x = year, y = mortality_rate, color = sex)) +
    ggplot2::geom_line(linewidth = 0.9) +
    ggplot2::facet_wrap(~age, scales = "free_y", ncol = 2) +
    ggplot2::scale_color_manual(values = c("Male" = "#355070", "Female" = "#E56B6F")) +
    ggplot2::labs(
      title = "Total Mortality Fell in Most Age Groups Between 1992 and 2015",
      x = "Year",
      y = "Mortality rate per 100,000"
    ) +
    base_mortality_theme()
}

plot_age30_34_cause_trends <- function(mortality_long = build_mortality_long()) {
  mortality_long |>
    dplyr::filter(age == "30-34") |>
    ggplot2::ggplot(ggplot2::aes(x = year, y = mortality_rate, color = cause)) +
    ggplot2::geom_line(linewidth = 0.9) +
    ggplot2::facet_wrap(~sex, ncol = 1) +
    ggplot2::scale_color_manual(values = report_palette) +
    ggplot2::labs(
      title = "For Ages 30-34, Most Cause Trends Were Stable Except the Highlighted Category",
      x = "Year",
      y = "Mortality rate per 100,000"
    ) +
    base_mortality_theme()
}

plot_highlighted_cause_small_multiples <- function(mortality_long = build_mortality_long()) {
  mortality_long |>
    dplyr::filter(cause != "Total mortality") |>
    dplyr::mutate(
      line_group = ifelse(cause == highlight_cause, "Highlight", "Other causes")
    ) |>
    ggplot2::ggplot(
      ggplot2::aes(
        x = year,
        y = mortality_rate,
        group = interaction(cause, sex),
        color = line_group,
        linewidth = line_group
      )
    ) +
    ggplot2::geom_line(alpha = 0.9) +
    ggplot2::facet_grid(sex ~ age, scales = "free_y") +
    ggplot2::scale_color_manual(values = c("Highlight" = "#D1495B", "Other causes" = "gray75")) +
    ggplot2::scale_linewidth_manual(values = c("Highlight" = 1.1, "Other causes" = 0.45)) +
    ggplot2::labs(
      title = "The Highlighted Cause Rises in Many Midlife Groups",
      x = "Year",
      y = "Mortality rate per 100,000"
    ) +
    base_mortality_theme()
}

plot_age30_34_change_dotplot <- function(age30_34_changes = build_age30_34_change_table()) {
  age30_34_changes |>
    ggplot2::ggplot(
      ggplot2::aes(
        x = change_in_rate,
        y = forcats::fct_reorder(cause, change_in_rate),
        color = sex
      )
    ) +
    ggplot2::geom_vline(xintercept = 0, color = "gray80", linewidth = 0.5) +
    ggplot2::geom_segment(
      ggplot2::aes(
        x = 0,
        xend = change_in_rate,
        y = cause,
        yend = cause
      ),
      color = "gray70"
    ) +
    ggplot2::geom_point(size = 2.7) +
    ggplot2::scale_color_manual(values = c("Male" = "#355070", "Female" = "#E56B6F")) +
    ggplot2::labs(
      title = "Ages 30-34 Saw the Largest Increase in the Highlighted Cause",
      x = "Change in mortality rate, 1992 to 2015",
      y = NULL
    ) +
    base_mortality_theme()
}

save_all_figures <- function(output_dir = project_path("outputs", "figures")) {
  load_project_packages()
  dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

  mortality_long <- build_mortality_long()
  age30_34_changes <- build_age30_34_change_table(mortality_long)

  figure_specs <- list(
    list(
      filename = "total_mortality_by_age_and_sex.png",
      plot = plot_total_mortality_by_age(mortality_long),
      width = 10,
      height = 9
    ),
    list(
      filename = "age_30_34_cause_trends.png",
      plot = plot_age30_34_cause_trends(mortality_long),
      width = 9,
      height = 8
    ),
    list(
      filename = "highlighted_cause_small_multiples.png",
      plot = plot_highlighted_cause_small_multiples(mortality_long),
      width = 14,
      height = 7.5
    ),
    list(
      filename = "age_30_34_change_dotplot.png",
      plot = plot_age30_34_change_dotplot(age30_34_changes),
      width = 9,
      height = 5.5
    )
  )

  for (figure in figure_specs) {
    ggplot2::ggsave(
      filename = file.path(output_dir, figure$filename),
      plot = figure$plot,
      width = figure$width,
      height = figure$height,
      dpi = 300
    )
  }

  invisible(figure_specs)
}

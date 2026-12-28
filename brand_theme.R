# Chart style shared by all my R projects: one palette, one theme.
# Olive marks the group the chart is about. Grey gives context.

ink    <- "#1F2A33"  # titles and labels
slate  <- "#5A6470"  # secondary text
olive  <- "#4F5D2A"  # main series
grey   <- "#8E98A3"  # comparison series
sand   <- "#CFC6B3"  # bars that are not the focus
line   <- "#E8DFD0"  # gridlines
paper  <- "#FAF7F2"  # background

# Fall back to standard fonts if Fraunces and Inter are not installed.
pick_font <- function(name, fallback) {
  if (name %in% systemfonts::system_fonts()$family) name else fallback
}
title_font <- pick_font("Fraunces", "serif")
text_font  <- pick_font("Inter", "sans")

theme_brand <- function(grid = c("y", "x", "none")) {
  grid <- match.arg(grid)
  gridline <- element_line(colour = line, linewidth = 0.4)

  theme_minimal(base_family = text_font, base_size = 13) +
    theme(
      plot.background    = element_rect(fill = paper, colour = NA),
      plot.margin        = margin(26, 30, 20, 26),
      plot.title         = element_text(family = title_font, face = "bold", size = 23,
                                        colour = ink, margin = margin(b = 6)),
      plot.subtitle      = element_text(size = 13, colour = slate, margin = margin(b = 20)),
      plot.caption       = element_text(size = 10, colour = slate, hjust = 0,
                                        margin = margin(t = 16)),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      axis.title         = element_blank(),
      axis.text          = element_text(colour = ink, size = 12),
      strip.text         = element_text(face = "bold", size = 13, colour = ink, hjust = 0,
                                        margin = margin(b = 8)),
      panel.spacing      = unit(28, "pt"),
      panel.grid.minor   = element_blank(),
      panel.grid.major.x = if (grid == "x") gridline else element_blank(),
      panel.grid.major.y = if (grid == "y") gridline else element_blank(),
      legend.position    = "none"
    )
}

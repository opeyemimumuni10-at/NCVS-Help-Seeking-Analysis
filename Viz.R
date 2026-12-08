#!/usr/bin/env Rscript
library(ggplot2)

out_dir <- "/Users/opeyemimumuni/Library/CloudStorage/OneDrive-OldDominionUniversity/School/Life at AU/Analysis/NCVS-ITS 2012/Help-seeking Behaviour/Manuscript_IRV_Study1/figures"
data_dir <- "/Users/opeyemimumuni/Library/CloudStorage/OneDrive-OldDominionUniversity/School/Life at AU/Analysis/NCVS-ITS 2012/Help-seeking Behaviour/Analysis/study1_output"
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

# ---- Figure 1: Joint typology ----
typ <- read.csv(file.path(data_dir, "03_rq1_joint_typology.csv"), stringsAsFactors = FALSE)
typ$Pattern <- factor(typ$Pattern, levels = rev(c(
  "Police only", "Non-police only", "Police + non-police", "Neither"
)))
typ$label <- sprintf("%.1f%%", typ$pct)

p1 <- ggplot(typ, aes(x = Pattern, y = pct, fill = Pattern)) +
  geom_col(width = 0.72, colour = NA) +
  geom_text(aes(label = label), hjust = -0.08, size = 3.6, colour = "#1a1a1a") +
  coord_flip(clip = "off") +
  scale_y_continuous(
    limits = c(0, 48), expand = c(0, 0),
    breaks = seq(0, 40, 10),
    labels = function(x) paste0(x, "%")
  ) +
  scale_fill_manual(values = c(
    "Neither" = "#9E9E9E",
    "Police + non-police" = "#5C6B73",
    "Non-police only" = "#C4A35A",
    "Police only" = "#1F4E79"
  ), guide = "none") +
  labs(
    title = "Figure 1. Joint typology of police reporting and non-police help",
    subtitle = "Russian Crime Victimization Survey pooled victims asked about non-police help (N = 7,204)",
    x = NULL, y = "Percent of victims asked non-police help"
  ) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 12, colour = "#1a1a1a"),
    plot.subtitle = element_text(size = 9, colour = "#444444", margin = margin(b = 10)),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_line(colour = "#E6E6E6"),
    axis.text = element_text(colour = "#222222"),
    plot.margin = margin(12, 28, 10, 10)
  )

ggsave(file.path(out_dir, "Figure1_joint_typology.png"), p1,
       width = 7.2, height = 4.2, dpi = 320, bg = "white")
ggsave(file.path(out_dir, "Figure1_joint_typology.pdf"), p1,
       width = 7.2, height = 4.2, bg = "white")

# ---- Figure 2: Channel divergence forest ----
ors <- read.csv(file.path(data_dir, "07_rq2_all_logit_ORs.csv"), stringsAsFactors = FALSE)
ors <- subset(ors, model == "M2_full" & outcome %in% c(
  "Police reporting (Rule A)", "Non-police help-seeking (asked)"
))

keep <- c(
  "crime_type_cFraud", "crime_type_cCyber/attempt",
  "medical", "threat", "damage_lg"
)
lab_map <- c(
  "crime_type_cFraud" = "Fraud (vs theft)",
  "crime_type_cCyber/attempt" = "Cyber/attempt (vs theft)",
  "medical" = "Medical need",
  "threat" = "Threat",
  "damage_lg" = "Logged property damage"
)
ors <- subset(ors, term %in% keep)
ors$term_lab <- factor(unname(lab_map[ors$term]), levels = rev(unname(lab_map)))
ors$channel <- ifelse(grepl("Police", ors$outcome), "Police reporting", "Non-police help-seeking")
ors$channel <- factor(ors$channel, levels = c("Police reporting", "Non-police help-seeking"))

p2 <- ggplot(ors, aes(x = OR, y = term_lab, colour = channel, shape = channel)) +
  geom_vline(xintercept = 1, linetype = "dashed", colour = "#666666", linewidth = 0.4) +
  geom_errorbarh(
    aes(xmin = OR_lo95, xmax = OR_hi95),
    height = 0.18, linewidth = 0.55,
    position = position_dodge(width = 0.55)
  ) +
  geom_point(size = 2.6, position = position_dodge(width = 0.55)) +
  scale_x_log10(
    breaks = c(0.4, 0.5, 0.75, 1, 1.5, 2, 3, 4),
    labels = c("0.4", "0.5", "0.75", "1", "1.5", "2", "3", "4")
  ) +
  scale_colour_manual(values = c(
    "Police reporting" = "#1F4E79",
    "Non-police help-seeking" = "#A35C1F"
  )) +
  scale_shape_manual(values = c(
    "Police reporting" = 16,
    "Non-police help-seeking" = 17
  )) +
  labs(
    title = "Figure 2. Channel divergence: Model 2 odds ratios with 95% CIs",
    subtitle = "Full dual logits; theft = reference for offence type. Log scale; OR = 1 marked.",
    x = "Odds ratio (log scale)", y = NULL, colour = NULL, shape = NULL
  ) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 12, colour = "#1a1a1a"),
    plot.subtitle = element_text(size = 9, colour = "#444444", margin = margin(b = 10)),
    legend.position = "bottom",
    legend.text = element_text(size = 9),
    panel.grid.minor = element_blank(),
    panel.grid.major.y = element_blank(),
    panel.grid.major.x = element_line(colour = "#E6E6E6"),
    axis.text = element_text(colour = "#222222"),
    plot.margin = margin(12, 14, 10, 10)
  )

ggsave(file.path(out_dir, "Figure2_channel_divergence.png"), p2,
       width = 7.4, height = 4.8, dpi = 320, bg = "white")
ggsave(file.path(out_dir, "Figure2_channel_divergence.pdf"), p2,
       width = 7.4, height = 4.8, bg = "white")

message("Wrote: ", paste(list.files(out_dir, pattern = "Figure"), collapse = ", "))

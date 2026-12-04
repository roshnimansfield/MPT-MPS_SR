## ==== FIGURE 4 - meta-analysis ==== ##



# packages
library(meta)
library(readxl)
library(grid)



# Load data
MPT <- read_excel(
  file.path("data", "Figure4A_MPT.xlsx"))

MPS <- read_excel(
  file.path("data", "Figure4B_MPS.xlsx"))



# MPT meta-analysis (sign-flipped)
m_MPT <- metacont(
  n.e = n.c, mean.e = mean.c, sd.e = sd.c,
  n.c = n.e, mean.c = mean.e, sd.c = sd.e,
  studlab = Author,
  data = MPT,
  sm = "SMD",
  method.smd = "Hedges",
  common = FALSE,
  random = TRUE,
  method.tau = "REML",
  method.random.ci = "HK"
)



# MPS meta-analysis
m_MPS <- metacont(
  n.e = n.e, mean.e = mean.e, sd.e = sd.e,
  n.c = n.c, mean.c = mean.c, sd.c = sd.c,
  studlab = Author,
  data = MPS,
  sm = "SMD",
  method.smd = "Hedges",
  common = FALSE,
  random = TRUE,
  method.tau = "REML",
  method.random.ci = "HK"
)



# Shared forest plot formatting
plot_forest <- function(model, panel, label_e, label_c) {
  meta::forest(
    model,
    new = FALSE,
    main = "",
    leftcols = c("studlab", "n.e", "mean.e", "sd.e",
                 "n.c", "mean.c", "sd.c"),
    leftlabs = c(paste0(panel, "\nStudy"), rep(NA_character_, 6)),
    rightcols = c("effect.ci", "w.random"),
    rightlabs = c("SMD [95% CI]", "Weight"),
    label.left = "Reduced sensitivity",
    label.right = "Increased sensitivity",
    label.e = label_e,
    label.c = label_c,
    digits.mean = 2,
    digits.sd = 2,
    prediction = TRUE,
    print.tau2 = TRUE,
    fontsize = 7,
    fontfamily = "Helvetica",
    plotwidth = "34mm",
    colgap = "1.5mm",
    smlab = "Standardised mean\ndifference (Hedges' g)"
  )
}



# Save both plots in one PDF
if (!dir.exists("outputs")) dir.create("outputs")
pdf(
  "outputs/Figure4.pdf",
  width = 170 / 25.4,
  height = 150 / 25.4,
  family = "Helvetica",
  useDingbats = FALSE
)

grid.newpage()
pushViewport(viewport(layout = grid.layout(2, 1)))

# A) MPT - top
pushViewport(viewport(layout.pos.row = 1))
plot_forest(m_MPT, "A) MPT", "Healthy controls", "Pain condition")
popViewport()

# B) MPS - bottom
pushViewport(viewport(layout.pos.row = 2))
plot_forest(m_MPS, "B) MPS", "Pain condition", "Healthy controls")
popViewport()

popViewport()
dev.off()


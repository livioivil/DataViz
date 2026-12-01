# Unit 14: SMS activity starter script
# Read 14_text_distances_mds.Rmd for predictions and deliverables.
# Work from the course folder. Save your predictions and interpretations here.
library(ggplot2)
source("data/text_helpers.R")
sms <- load_text_docs("data/sms_messages_240.csv")
lab <- prepare_text(sms)
R_sms <- lab$representation

# --- B1 ---
# Prediction:
C <- R_sms$C
i <- which(rowSums(C > 0) >= 3)[1]
x <- C[i, ]
# Create 2*x and compare representations with fixed vocabulary and IDF.
# Interpretation and limitation:

# --- B2 ---
# Prediction:
sms_maps <- text_maps(R_sms)
id <- lab$docs$document_id[1]
# Validate distances and use nearest_ids() for the same ID each time.
# Interpretation and limitation:

# --- B3 ---
# Prediction:
S <- tcrossprod(R_sms$U)
# Verify the identity and the three-vector example independently.
# Interpretation and limitation:

# --- B4 ---
# Prediction:
sms_maps <- text_maps(R_sms)
# Build a plotting data.frame from each fit's points and lab$docs.
# Draw ggplot() + geom_point() + coord_equal() explicitly, as in the BBC example.

# Print the current function definitions, then make and edit your own copies.
text_maps
map_diagnostics
k_values <- c(2, 3, 5, 10, 20, 50)
# Add your text_maps_k() and map_diagnostics_k() implementations here.
# Check valid dimensions and compare fits without changing the original D.
# Use dist(fit_k$points) with all returned columns for the distance plots.
# Interpretation and limitation:

# --- B6 ---
# Prediction:
# Vocabulary comparison: use the same cleaned tokens from all original SMS.
# Build C2 and C5 with make_dtm() and thresholds 2 and 5.
# Find IDs with positive row totals in each matrix; take their intersection.
# Subset both matrices to these IDs in the same order, then drop zero columns.
# Check row IDs and positive row/column totals before recomputing representations.
# Use text_representation() on each matrix; compare dist() of their U rows.
# Keep the selected message ID fixed across all comparisons.
# Interpretation and limitation:

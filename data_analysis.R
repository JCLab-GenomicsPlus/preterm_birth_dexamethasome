# =============================================================================
# data_analysis_DXMS.R
# Description: Main analysis script for the study on the effects of DXMS
#              (prenatal corticosteroids) on neurodevelopment in preterm infants.
#              Performs univariate and multivariate analyses for all samples and 
#              subgroups defined by three factors: infant sex (male vs female), 
#              concomitant DXMS exposure, and gestational age at birth 
#              (<34 vs ≥34 weeks)
# Dependencies: functions.R (provides uni_test, mul_test_all)
# =============================================================================

# -----------------------------------------------------------------------------
# Analysis for full sample 
# -----------------------------------------------------------------------------

gri_score<-c("A_locomotor_percentile","B_Personal_social_percentile","C_Language_percentile","D_Eye_hand_coordination_percentile","E_Performance_percentile","overall_percentile")

# Univariate analysis for all outcome variables (dep_g) using all candidate
# predictors (var_gl). Significance threshold = 0.1.
gri_DXMS_all_uni <- uni_test(data_gl, var_gl, gri_score, 0.1)

# Multivariate analysis: use predictors that were significant in univariate
# tests, keep "DXMS" forced in the model, significance threshold = 0.1 for
# p-value filtering.
gri_DXMS_all_mul <- mul_test_all(data_gl, gri_DXMS_all_uni$significant, 0.1, c("DXMS"), 106)

# -----------------------------------------------------------------------------
# Analysis for early preterm subgroup (gestational age <= 34 weeks)
# -----------------------------------------------------------------------------

# Univariate analysis for all predictors in the early preterm subgroup.
gri_DXMS_all_uni_down <- uni_test(data_gl_down, var_gl_down, gri_score, 0.1)

# Multivariate analysis for the early preterm subgroup.
gri_DXMS_all_mul_down <- mul_test_all(data_gl_down, gri_DXMS_all_uni_down$significant, 0.1, c("DXMS"),106)

# -----------------------------------------------------------------------------
# Analysis for late preterm subgroup (gestational age > 34 weeks)
# -----------------------------------------------------------------------------

# Univariate analysis for all predictors in the late preterm subgroup.
gri_DXMS_all_uni_up <- uni_test(data_gl_up, var_gl_up, gri_score, 0.1)

# Multivariate analysis for the late preterm subgroup.
gri_DXMS_all_mul_up <- mul_test_all(data_gl_up, gri_DXMS_all_uni_up$significant, 0.1, c("DXMS"),106)

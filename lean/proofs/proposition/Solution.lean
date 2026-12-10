-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S0.Certificates.CopelandA131758PolynomialContentRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S0.Certificates.CopelandA131758PolynomialContentRefutation.claim
  exact D5.S0.Certificates.CopelandA131758PolynomialContentRefutation.result

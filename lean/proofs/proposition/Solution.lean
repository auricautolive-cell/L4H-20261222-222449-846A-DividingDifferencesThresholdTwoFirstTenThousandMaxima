import Target
import GapCertificate.Finish
import GapCertificate.CertificateChecks

theorem wishpool_solution : wishpool_target_prop :=
  GapCover.solve_from_certificate GapCover.certificate_rows GapCover.certificate_bins

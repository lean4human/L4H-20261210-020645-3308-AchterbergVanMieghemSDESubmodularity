import Mathlib

open SimpleGraph
open scoped BigOperators

open Classical in
/-- The degree power mean from Eq. (2.1). -/
noncomputable def AchterbergVanMieghemSDE.degreePowerMean {n : ℕ}
    (G : SimpleGraph (Fin n)) (q : ℝ) : ℝ :=
  ((1 / n : ℝ) * ∑ v, (G.degree v : ℝ) ^ q) ^ (1 / q)

open Classical in
/-- All vertices have a common degree. -/
def AchterbergVanMieghemSDE.IsRegular {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ r, G.IsRegularOfDegree r

open Classical in
/-- A finite spectral degree exponent of a nonregular graph. -/
def AchterbergVanMieghemSDE.IsSpectralDegreeExponent {n : ℕ}
    (G : SimpleGraph (Fin n)) (q : ℝ) : Prop :=
  ¬ AchterbergVanMieghemSDE.IsRegular G ∧
    2 ≤ q ∧
    sSup (spectrum ℝ (G.adjMatrix ℝ)) = AchterbergVanMieghemSDE.degreePowerMean G q

/-- Submodularity on edge sets of simple graphs on a common vertex set. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G H : SimpleGraph (Fin n)) (qG qH qU qI : ℝ),
    AchterbergVanMieghemSDE.IsSpectralDegreeExponent G qG →
    AchterbergVanMieghemSDE.IsSpectralDegreeExponent H qH →
    AchterbergVanMieghemSDE.IsSpectralDegreeExponent (G ⊔ H) qU →
    AchterbergVanMieghemSDE.IsSpectralDegreeExponent (G ⊓ H) qI →
    qU + qI ≤ qG + qH

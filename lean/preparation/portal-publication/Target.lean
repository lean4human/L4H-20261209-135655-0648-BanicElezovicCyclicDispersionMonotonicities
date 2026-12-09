import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Probability.Moments.Variance
import Mathlib.Analysis.SpecialFunctions.Sqrt

open scoped BigOperators ENNReal

/-- Bin counts, bounded by the sample size. The law below enforces their total. -/
abbrev BanicElezovicCyclicDispersion.CountVector (n N : ℕ) := Fin n → Fin (N + 1)

instance BanicElezovicCyclicDispersion.countVectorMeasurableSpace (n N : ℕ) :
    MeasurableSpace (BanicElezovicCyclicDispersion.CountVector n N) := ⊤

/-- The source's multinomial mass, specialized to p_i = 1/n. -/
noncomputable def BanicElezovicCyclicDispersion.multinomialMass (n N : ℕ)
    (k : BanicElezovicCyclicDispersion.CountVector n N) : ℝ≥0∞ :=
  if (∑ i : Fin n, (k i).val) = N then
    ((N.factorial : ℝ≥0∞) / ∏ i : Fin n, ((k i).val.factorial : ℝ≥0∞)) *
      (1 / (n : ℝ≥0∞)) ^ N
  else 0

/-- The actual count-vector law, using the source's mass function. -/
noncomputable def BanicElezovicCyclicDispersion.multinomialLaw (n N : ℕ) :
    MeasureTheory.Measure (BanicElezovicCyclicDispersion.CountVector n N) :=
  ∑ k : BanicElezovicCyclicDispersion.CountVector n N,
    BanicElezovicCyclicDispersion.multinomialMass n N k •
      MeasureTheory.Measure.dirac k

/-- X_{n+1}=X_1 is implemented by Mathlib's cyclic permutation. -/
def BanicElezovicCyclicDispersion.cyclicVariation (n N : ℕ)
    (k : BanicElezovicCyclicDispersion.CountVector n N) : ℝ :=
  ∑ i : Fin n, |((k (finRotate n i)).val : ℝ) - ((k i).val : ℝ)|

/-- The source's sigma_c^2(n,N) = Var(d^c)/N. -/
noncomputable def BanicElezovicCyclicDispersion.dispersionSquared (n N : ℕ) : ℝ :=
  ProbabilityTheory.variance (BanicElezovicCyclicDispersion.cyclicVariation n N)
    (BanicElezovicCyclicDispersion.multinomialLaw n N) / (N : ℝ)

/-- The nonnegative dispersion sigma_c(n,N). -/
noncomputable def BanicElezovicCyclicDispersion.dispersion (n N : ℕ) : ℝ :=
  Real.sqrt (BanicElezovicCyclicDispersion.dispersionSquared n N)

/-- Remark 3.12: both global monotonicities, on the original parameter domain. -/
def wishpool_target_prop : Prop :=
  (∀ (n N : ℕ), 3 ≤ n → 1 ≤ N →
    BanicElezovicCyclicDispersion.dispersion (n + 1) N ≤
      BanicElezovicCyclicDispersion.dispersion n N) ∧
  (∀ (n N : ℕ), 3 ≤ n → 1 ≤ N →
    BanicElezovicCyclicDispersion.dispersion n N ≤
      BanicElezovicCyclicDispersion.dispersion n (N + 1))

import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Order.Interval.Finset.Nat

open scoped BigOperators

-- A step specifies one of three axes and its direction.
private abbrev LatticeStep := Fin 3 × Bool

private abbrev LatticePath (k : ℕ) := Fin k → LatticeStep

-- Coordinates after the first r steps, measured from the origin.
private def latticePrefix {k : ℕ} (P : LatticePath k) (r : ℕ) : Fin 3 → ℤ := fun c =>
  ∑ i : Fin k, if (i : ℕ) < r ∧ (P i).1 = c then (if (P i).2 then 1 else -1) else 0

-- The z-coordinate is nonnegative on all prefixes and zero at the final vertex.
private def inCThreePlus {k : ℕ} (P : LatticePath k) : Prop :=
  (∀ r : Fin (k + 1), 0 < (r : ℕ) → 0 ≤ latticePrefix P r 2) ∧ latticePrefix P k 2 = 0

-- All vertices have y-coordinate zero. The initial vertex is already the origin.
private def inXzPlane {k : ℕ} (P : LatticePath k) : Prop :=
  ∀ r : Fin (k + 1), 0 < (r : ℕ) → latticePrefix P r 1 = 0

private instance {k : ℕ} : DecidablePred (@inCThreePlus k) := fun P => by
  unfold inCThreePlus
  infer_instance

private instance {k : ℕ} : DecidablePred (@inXzPlane k) := fun P => by
  unfold inXzPlane
  infer_instance

private def countXzPaths (k : ℕ) : ℕ :=
  (Finset.univ.filter fun P : LatticePath k => inCThreePlus P ∧ inXzPlane P).card

-- The central binomial coefficient is divisible by i + 1 in each summand.
private def proposedCount (k : ℕ) : ℕ :=
  ∑ i ∈ Finset.Icc 1 (k + 1), Nat.choose (2 * i) i * Nat.choose k (i - 1) / (i + 1)

def wishpool_target_prop : Prop :=
  ∀ k, 1 ≤ k → countXzPaths k = proposedCount k

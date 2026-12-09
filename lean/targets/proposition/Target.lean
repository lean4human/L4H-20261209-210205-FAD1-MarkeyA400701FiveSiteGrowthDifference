import Mathlib

/-! Lean target for the A400701 five-site growth difference conjecture. -/

/-- The six unit displacements in axial coordinates of the triangular lattice. -/
def MarkeyFiveSite.directions : Finset (ℤ × ℤ) :=
  {(1, 0), (0, 1), (1, -1), (-1, 0), (0, -1), (-1, 1)}

/-- The window for horizon `n` has a spare layer beyond the reachable region. -/
def MarkeyFiveSite.coordinates (n : ℕ) (p : Fin (2 * n + 7) × Fin (2 * n + 3)) : ℤ × ℤ :=
  ((p.1.val : ℤ) - (n : ℤ) - 1, (p.2.val : ℤ) - (n : ℤ) - 1)

/-- The induced triangular-lattice graph, without wraparound edges. -/
def MarkeyFiveSite.windowGraph (n : ℕ) : SimpleGraph (Fin (2 * n + 7) × Fin (2 * n + 3)) :=
  SimpleGraph.fromRel fun p q =>
    MarkeyFiveSite.coordinates n q - MarkeyFiveSite.coordinates n p ∈ MarkeyFiveSite.directions

/-- The five consecutive sites with axial coordinates from `(0, 0)` to `(4, 0)`. -/
def MarkeyFiveSite.seed (n : ℕ) : Finset (Fin (2 * n + 7) × Fin (2 * n + 3)) :=
  Finset.univ.filter fun p =>
    0 ≤ (MarkeyFiveSite.coordinates n p).1 ∧ (MarkeyFiveSite.coordinates n p).1 ≤ 4 ∧
      (MarkeyFiveSite.coordinates n p).2 = 0

/-- Retain the occupied sites and add the vertices meeting the threshold. -/
def MarkeyFiveSite.step {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (r : ℕ) (A : Finset V) : Finset V :=
  A ∪ Finset.univ.filter fun v => r ≤ (G.neighborFinset v ∩ A).card

/-- Occupied lattice sites after `n` simultaneous threshold-two updates. -/
noncomputable def MarkeyFiveSite.latticeCount (n : ℕ) : ℕ := by
  classical
  exact ((MarkeyFiveSite.step (MarkeyFiveSite.windowGraph n) 2)^[n] (MarkeyFiveSite.seed n)).card

/-- Retain the vertices and adjoin intersections of circles centered at distinct old vertices. -/
def MarkeyFiveSite.vertices (a b : EuclideanSpace ℝ (Fin 2)) : ℕ → Set (EuclideanSpace ℝ (Fin 2))
  | 0 => {a, b}
  | n + 1 => MarkeyFiveSite.vertices a b n ∪
      {p | ∃ u ∈ MarkeyFiveSite.vertices a b n, ∃ v ∈ MarkeyFiveSite.vertices a b n,
        u ≠ v ∧ p ∈ Metric.sphere u (dist a b) ∧ p ∈ Metric.sphere v (dist a b)}

/-- Total vertices, including the two starting points. -/
noncomputable def MarkeyFiveSite.vertexCount (a b : EuclideanSpace ℝ (Fin 2)) (n : ℕ) : ℕ :=
  (MarkeyFiveSite.vertices a b n).ncard

/-- A400701's conjectured difference from the fixed-radius two-site count. -/
def wishpool_target_prop : Prop :=
  ∀ (a b : EuclideanSpace ℝ (Fin 2)), a ≠ b → ∀ (n : ℕ), 1 < n →
    MarkeyFiveSite.latticeCount n = MarkeyFiveSite.vertexCount a b n + 4 * n + 7


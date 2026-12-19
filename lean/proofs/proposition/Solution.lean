-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.StatisticalMechanics.Percolation.MarkeyFiveSiteGrowthDifference

private theorem vertices_bridge (a b : EuclideanSpace ℝ (Fin 2)) (n : ℕ) :
    MarkeyFiveSite.vertices a b n =
      D5.S3.Geometry.ShannonFixedRadiusCircleVertices.ShannonA374338.vertices a b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [MarkeyFiveSite.vertices,
      D5.S3.Geometry.ShannonFixedRadiusCircleVertices.ShannonA374338.vertices, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro a b hab n hn
  have h :=
    D5.S3.StatisticalMechanics.Percolation.MarkeyFiveSiteGrowthDifference.MarkeyA400701.result
      a b hab n hn
  have hv : MarkeyFiveSite.vertexCount a b n =
      D5.S3.Geometry.ShannonFixedRadiusCircleVertices.ShannonA374338.vertexCount a b n := by
    unfold MarkeyFiveSite.vertexCount
      D5.S3.Geometry.ShannonFixedRadiusCircleVertices.ShannonA374338.vertexCount
    rw [vertices_bridge]
  rw [hv]
  exact h

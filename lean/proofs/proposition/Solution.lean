-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Arith.Abundancy.ZelinskyZhangKLPrimitive

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  apply Set.infinite_of_forall_exists_gt
  intro B
  obtain ⟨n, hBn, hn, hdef, hprimitive⟩ :=
    D5.S3.Arith.Abundancy.ZelinskyZhangKLPrimitive.result B
  have hσ : (ArithmeticFunction.sigma 1 n : ℝ) < 2 * n := hdef
  have hσNat : ArithmeticFunction.sigma 1 n < 2 * n := by
    exact_mod_cast hσ
  exact ⟨n, ⟨hn, hσNat, hprimitive⟩, hBn⟩

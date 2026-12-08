import OMAReductions.R_oeis_a076445_R2

-- Step oeis-a076445.R2.H1: hypothesis H1 of reduction oeis-a076445.R2
-- Credit: @HanGlen
-- H1 is false: a = 0, b = 7, t = 1 gives 1 ^ 4 = 0 ^ 2 * 7 ^ 3 + 1,
-- with 7 squarefree (it is prime) and 7 % 8 = 7.

theorem OMA.disproof : ¬ OMA.R_oeis_a076445_R2.H1 := by
  intro h
  unfold OMA.R_oeis_a076445_R2.H1 at h
  exact h 0 7 1 (by norm_num : Nat.Prime 7).prime.squarefree rfl (by norm_num)

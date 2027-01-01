cases x with y
trivial
rw [one_eq_succ_zero] at hx
apply le_of_succ_le_succ at hx
apply le_zero at hx
rw [hx]
trivial

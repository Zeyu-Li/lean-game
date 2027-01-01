induction b with d hd generalizing c
rw [mul_zero] at h
symm at h
apply mul_eq_zero at h
cases h with h1 h2
tauto
rw [h2]
rfl
cases c with e
rw [mul_zero, mul_succ] at h
apply add_left_eq_zero at h
tauto
repeat rw [mul_succ] at h
apply add_right_cancel at h
apply hd at h
rw [h]
rfl

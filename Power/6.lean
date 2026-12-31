induction n with d hd
simp
rw [pow_zero]
rw [mul_one]
rfl
rw [pow_succ]
rw [add_succ]
rw [pow_succ]
rw [hd]
rw [mul_assoc]
rfl

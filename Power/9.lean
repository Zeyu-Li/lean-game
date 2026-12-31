/-
induction b with h hd
simp
repeat rw [mul_zero]
rw [add_zero]
rw [two_eq_succ_one]
rw [zero_pow_succ]
rw [add_zero]
rfl
-/
rw [pow_two]
rw [add_mul]
rw [mul_add]
rw [mul_add]
rw [← pow_two]
rw [← pow_two]
rw [add_assoc]
rw [← add_assoc (a*b)]
rw [mul_comm b a]
rw [← two_mul]
rw [← mul_assoc]
rw [add_comm (2 * a * b )]
rw [← add_assoc]
rfl

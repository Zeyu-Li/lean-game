/-
induction t with h hd
repeat rw [mul_zero]
apply le_refl
-/
cases h
rw [h_1]
use (w*t)
rw [add_mul]
rfl

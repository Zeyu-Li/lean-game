induction b with d hd
rw [zero_add]
rw [add_zero]
rfl
repeat rw [succ_add]
rw [add_succ]
rw [hd]
rfl

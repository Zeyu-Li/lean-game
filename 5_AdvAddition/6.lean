cases a with d
rw [zero_add]
intro
exact a
rw [succ_add]
intro
symm at a
apply zero_ne_succ at a
cases a

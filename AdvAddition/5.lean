cases b with d
rw [add_zero]
intro
exact a_1
rw [add_succ]
intro
symm at a_1
apply zero_ne_succ at a_1
cases a_1

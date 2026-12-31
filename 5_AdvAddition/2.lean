intro
induction n with d hd
repeat rw [zero_add] at a_1
exact a_1
repeat rw [succ_add] at a_1
apply succ_inj at a_1
apply hd at a_1
exact a_1

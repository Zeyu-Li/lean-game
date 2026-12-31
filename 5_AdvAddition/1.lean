intro
induction n with d hd over a_1
repeat rw [add_zero] at a_1
apply a_1
repeat rw [add_succ] at a_1
apply succ_inj at a_1
apply hd at a_1
apply a_1

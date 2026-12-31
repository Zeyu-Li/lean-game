intro
induction y with h hd
rw [add_zero] at a
apply a
rw [add_succ] at a
apply succ_inj at a
apply hd at a
apply a

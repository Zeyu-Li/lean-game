apply eq_succ_of_ne_zero at ha
cases ha with n hn
rw [hn]
use n
rw [succ_eq_add_one]
rw [add_comm]
rfl

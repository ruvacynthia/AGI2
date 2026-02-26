import Mathlib

theorem jacobian_conjecture_n1
    {R : Type*} [Field R] [CharZero R]
    (f : Polynomial R) (c : R) (hc : c ≠ 0)
    (hderiv : Polynomial.derivative f = Polynomial.C c) :
    f.natDegree = 1 := by
  sorry

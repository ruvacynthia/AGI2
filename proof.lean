import Mathlib

theorem jacobian_conjecture_n1
    {R : Type*} [Field R] [CharZero R]
    (f : Polynomial R) (c : R) (hc : c ≠ 0)
    (hderiv : Polynomial.derivative f = Polynomial.C c) :
    f.natDegree = 1 := by
  have hCc_ne : (Polynomial.C c : Polynomial R) ≠ 0 :=
    Polynomial.C_ne_zero.mpr hc
  have h1 : (Polynomial.derivative f).natDegree = 0 := by
    rw [hderiv]
    exact Polynomial.natDegree_C c
  have h2 : f.natDegree ≠ 0 := by
    intro h0
    have hd := Polynomial.derivative_of_natDegree_zero h0
    rw [hderiv] at hd
    exact hCc_ne hd
  have h3 : f.natDegree ≤ 1 := by
    rw [Polynomial.natDegree_le_iff_degree_le, Polynomial.degree_le_iff_coeff_zero]
    intro m hm
    have hm2 : 1 < m := by exact_mod_cast hm
    have hm1 : 1 ≤ m := by omega
    have hkey : (Polynomial.derivative f).coeff (m - 1) =
                f.coeff m * (↑(m - 1) + 1 : R) := by
      have := Polynomial.coeff_derivative f (m - 1)
      rwa [Nat.sub_add_cancel hm1] at this
    rw [hderiv] at hkey
    simp only [Polynomial.coeff_C,
               if_neg (show m - 1 ≠ 0 from by omega)] at hkey
    have hcast : (↑(m - 1) : R) + 1 = (m : R) := by
      exact_mod_cast Nat.sub_add_cancel hm1
    rw [hcast] at hkey
    have hmR : (m : R) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    exact (mul_eq_zero.mp hkey.symm).resolve_right hmR
  omega

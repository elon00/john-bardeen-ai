import LeanVerify.Invariants
namespace LeanVerify
theorem john_bardeen_ai_curve_price_nonzero (supply : Nat) :
    john_bardeen_aiCurvePrice supply > 0 := by
  unfold john_bardeen_aiCurvePrice john_bardeen_aiInitialPrice
  omega

theorem john_bardeen_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : john_bardeen_aiDisburse st caller amt = none := by
  simp [john_bardeen_aiDisburse, hAuth]

theorem john_bardeen_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : john_bardeen_aiDisburse st caller amt = none := by
  unfold john_bardeen_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem anne_lhuillier_ai_curve_price_nonzero (supply : Nat) :
    anne_lhuillier_aiCurvePrice supply > 0 := by
  unfold anne_lhuillier_aiCurvePrice anne_lhuillier_aiInitialPrice
  omega

theorem anne_lhuillier_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : anne_lhuillier_aiDisburse st caller amt = none := by
  simp [anne_lhuillier_aiDisburse, hAuth]

theorem anne_lhuillier_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : anne_lhuillier_aiDisburse st caller amt = none := by
  unfold anne_lhuillier_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

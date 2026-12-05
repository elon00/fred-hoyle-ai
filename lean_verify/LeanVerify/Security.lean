import LeanVerify.Invariants
namespace LeanVerify
theorem fred_hoyle_ai_curve_price_nonzero (supply : Nat) :
    fred_hoyle_aiCurvePrice supply > 0 := by
  unfold fred_hoyle_aiCurvePrice fred_hoyle_aiInitialPrice
  omega

theorem fred_hoyle_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : fred_hoyle_aiDisburse st caller amt = none := by
  simp [fred_hoyle_aiDisburse, hAuth]

theorem fred_hoyle_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : fred_hoyle_aiDisburse st caller amt = none := by
  unfold fred_hoyle_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

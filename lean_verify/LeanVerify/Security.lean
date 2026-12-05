import LeanVerify.Invariants
namespace LeanVerify
theorem jons_jacob_berzelius_ai_curve_price_nonzero (supply : Nat) :
    jons_jacob_berzelius_aiCurvePrice supply > 0 := by
  unfold jons_jacob_berzelius_aiCurvePrice jons_jacob_berzelius_aiInitialPrice
  omega

theorem jons_jacob_berzelius_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jons_jacob_berzelius_aiDisburse st caller amt = none := by
  simp [jons_jacob_berzelius_aiDisburse, hAuth]

theorem jons_jacob_berzelius_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jons_jacob_berzelius_aiDisburse st caller amt = none := by
  unfold jons_jacob_berzelius_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def jons_jacob_berzelius_aiCurvePrice (supply : Nat) : Nat :=
  jons_jacob_berzelius_aiInitialPrice + jons_jacob_berzelius_aiSlope * supply
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def jons_jacob_berzelius_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jons_jacob_berzelius_aiDisburse jons_jacob_berzelius_aiInitReserve 7 200).isSome = true := by decide
example : jons_jacob_berzelius_aiDisburse jons_jacob_berzelius_aiInitReserve 9 200 = none := by decide
example : jons_jacob_berzelius_aiDisburse jons_jacob_berzelius_aiInitReserve 7 600 = none := by decide
end LeanVerify

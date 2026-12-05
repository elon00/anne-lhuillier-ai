import LeanVerify.Correctness
namespace LeanVerify
def anne_lhuillier_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (anne_lhuillier_aiDisburse anne_lhuillier_aiInitReserve 7 200).isSome = true := by decide
example : anne_lhuillier_aiDisburse anne_lhuillier_aiInitReserve 9 200 = none := by decide
example : anne_lhuillier_aiDisburse anne_lhuillier_aiInitReserve 7 600 = none := by decide
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def anne_lhuillier_aiCurvePrice (supply : Nat) : Nat :=
  anne_lhuillier_aiInitialPrice + anne_lhuillier_aiSlope * supply
end LeanVerify

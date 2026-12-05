import LeanVerify.Transitions
namespace LeanVerify
def fred_hoyle_aiCurvePrice (supply : Nat) : Nat :=
  fred_hoyle_aiInitialPrice + fred_hoyle_aiSlope * supply
end LeanVerify

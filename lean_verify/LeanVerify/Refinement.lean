import LeanVerify.Correctness
namespace LeanVerify
def fred_hoyle_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (fred_hoyle_aiDisburse fred_hoyle_aiInitReserve 7 200).isSome = true := by decide
example : fred_hoyle_aiDisburse fred_hoyle_aiInitReserve 9 200 = none := by decide
example : fred_hoyle_aiDisburse fred_hoyle_aiInitReserve 7 600 = none := by decide
end LeanVerify

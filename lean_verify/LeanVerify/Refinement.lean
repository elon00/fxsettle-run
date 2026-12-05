import LeanVerify.Correctness
namespace LeanVerify
def fxsettle_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fxsettle_runMint fxsettle_runInit 2 (2 * fxsettle_runUnitCostWei)).isSome = true := by decide
example : fxsettle_runMint { fxsettle_runInit with locked := 2 } 1 fxsettle_runUnitCostWei = none := by decide
example : fxsettle_runAcceptOwner fxsettle_runInit 0 = none := by decide
end LeanVerify

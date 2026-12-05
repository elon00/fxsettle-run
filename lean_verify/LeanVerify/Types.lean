-- Grounded in fxsettle-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fxsettle_runUnitCostWei : Nat := 100000
def fxsettle_runMaxCap : Nat := 10000
def fxsettle_runDecimals : Nat := 18
inductive FxsettleRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

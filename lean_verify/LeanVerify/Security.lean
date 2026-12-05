import LeanVerify.Invariants
namespace LeanVerify
theorem fxsettle_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fxsettle_runMint st amt val = none := by
  simp [fxsettle_runMint, hLock]

theorem fxsettle_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fxsettle_runUnitCostWei) : fxsettle_runMint st amt val = none := by
  unfold fxsettle_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem fxsettle_run_zero_owner_rejected (st : ContractState) :
    fxsettle_runAcceptOwner st 0 = none := by
  simp [fxsettle_runAcceptOwner]
end LeanVerify

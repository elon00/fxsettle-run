import LeanVerify.Security
namespace LeanVerify
theorem fxsettle_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fxsettle_runMint st amt val = some st') :
    st'.totalSupply <= fxsettle_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fxsettle_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fxsettle_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fxsettle_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fxsettle_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

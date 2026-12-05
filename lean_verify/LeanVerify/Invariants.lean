import LeanVerify.Transitions
namespace LeanVerify
def fxsettle_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fxsettle_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

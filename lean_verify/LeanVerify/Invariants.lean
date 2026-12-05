import LeanVerify.Transitions
namespace LeanVerify
def keyguard_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= keyguard_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

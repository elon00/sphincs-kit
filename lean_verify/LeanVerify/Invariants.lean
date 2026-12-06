import LeanVerify.Transitions
namespace LeanVerify
def sphincs_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sphincs_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

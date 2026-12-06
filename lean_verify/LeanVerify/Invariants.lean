import LeanVerify.Transitions
namespace LeanVerify
def nodeflow_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nodeflow_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

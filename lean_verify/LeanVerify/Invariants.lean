import LeanVerify.Transitions
namespace LeanVerify
def aigate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aigate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

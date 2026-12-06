import LeanVerify.Transitions
namespace LeanVerify
def replix_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= replix_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

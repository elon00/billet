import LeanVerify.Transitions
namespace LeanVerify
def billetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= billetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

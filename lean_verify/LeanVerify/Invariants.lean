import LeanVerify.Transitions
namespace LeanVerify
def hymnalSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hymnalMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

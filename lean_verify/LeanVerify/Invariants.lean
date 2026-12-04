import LeanVerify.Transitions
namespace LeanVerify
def clubSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clubMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

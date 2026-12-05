import LeanVerify.Transitions
namespace LeanVerify
def entropy_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= entropy_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

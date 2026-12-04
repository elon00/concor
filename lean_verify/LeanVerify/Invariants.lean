import LeanVerify.Transitions
namespace LeanVerify
def concorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= concorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

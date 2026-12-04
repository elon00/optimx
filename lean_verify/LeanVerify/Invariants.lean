import LeanVerify.Transitions
namespace LeanVerify
def optimxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optimxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

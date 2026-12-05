import LeanVerify.Transitions
namespace LeanVerify
def signalxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= signalxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

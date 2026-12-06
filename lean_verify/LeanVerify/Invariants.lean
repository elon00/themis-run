import LeanVerify.Transitions
namespace LeanVerify
def themis_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= themis_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

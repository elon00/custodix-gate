import LeanVerify.Transitions
namespace LeanVerify
def custodix_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= custodix_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

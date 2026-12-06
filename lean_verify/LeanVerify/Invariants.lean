import LeanVerify.Transitions
namespace LeanVerify
def panoramix_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panoramix_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

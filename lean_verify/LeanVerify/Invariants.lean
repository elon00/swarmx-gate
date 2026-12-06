import LeanVerify.Transitions
namespace LeanVerify
def swarmx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swarmx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

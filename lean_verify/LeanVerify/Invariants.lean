import LeanVerify.Transitions
namespace LeanVerify
def sundar_pichai_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sundar_pichai_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

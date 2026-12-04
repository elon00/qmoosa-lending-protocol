import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_lending_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_lending_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

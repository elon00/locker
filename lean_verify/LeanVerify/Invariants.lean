import LeanVerify.Transitions
namespace LeanVerify
def lockerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lockerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

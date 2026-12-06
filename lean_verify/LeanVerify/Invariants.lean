import LeanVerify.Transitions
namespace LeanVerify
def apteryx_stealth_kernelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= apteryx_stealth_kernelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.State
namespace LeanVerify
def apteryx_stealth_kernelMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * apteryx_stealth_kernelUnitCostWei then none
  else if st.totalSupply + amount > apteryx_stealth_kernelMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def apteryx_stealth_kernelAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

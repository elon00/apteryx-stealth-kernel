import LeanVerify.Correctness
namespace LeanVerify
def apteryx_stealth_kernelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (apteryx_stealth_kernelMint apteryx_stealth_kernelInit 2 (2 * apteryx_stealth_kernelUnitCostWei)).isSome = true := by decide
example : apteryx_stealth_kernelMint { apteryx_stealth_kernelInit with locked := 2 } 1 apteryx_stealth_kernelUnitCostWei = none := by decide
example : apteryx_stealth_kernelAcceptOwner apteryx_stealth_kernelInit 0 = none := by decide
end LeanVerify

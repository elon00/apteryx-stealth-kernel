import LeanVerify.Invariants
namespace LeanVerify
theorem apteryx_stealth_kernel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : apteryx_stealth_kernelMint st amt val = none := by
  simp [apteryx_stealth_kernelMint, hLock]

theorem apteryx_stealth_kernel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * apteryx_stealth_kernelUnitCostWei) : apteryx_stealth_kernelMint st amt val = none := by
  unfold apteryx_stealth_kernelMint
  simp [Nat.not_le_of_lt hUnder]

theorem apteryx_stealth_kernel_zero_owner_rejected (st : ContractState) :
    apteryx_stealth_kernelAcceptOwner st 0 = none := by
  simp [apteryx_stealth_kernelAcceptOwner]
end LeanVerify

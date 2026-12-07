import LeanVerify.Security
namespace LeanVerify
theorem apteryx_stealth_kernel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : apteryx_stealth_kernelMint st amt val = some st') :
    st'.totalSupply <= apteryx_stealth_kernelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold apteryx_stealth_kernelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem apteryx_stealth_kernel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : apteryx_stealth_kernelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold apteryx_stealth_kernelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

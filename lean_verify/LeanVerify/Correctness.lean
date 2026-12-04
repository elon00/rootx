import LeanVerify.Security
namespace LeanVerify
theorem rootx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rootxMint st amt val = some st') :
    st'.totalSupply <= rootxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rootxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rootx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rootxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rootxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

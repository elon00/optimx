import LeanVerify.Security
namespace LeanVerify
theorem optimx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : optimxMint st amt val = some st') :
    st'.totalSupply <= optimxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold optimxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem optimx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : optimxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold optimxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

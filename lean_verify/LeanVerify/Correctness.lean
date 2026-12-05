import LeanVerify.Security
namespace LeanVerify
theorem aigate_lens_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : aigate_lensMint st amt val = some st') :
    st'.totalSupply <= aigate_lensMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold aigate_lensMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem aigate_lens_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : aigate_lensMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold aigate_lensMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

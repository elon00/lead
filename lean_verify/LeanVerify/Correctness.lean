import LeanVerify.Security
namespace LeanVerify
theorem lead_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : leadMint st amt val = some st') :
    st'.totalSupply <= leadMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold leadMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem lead_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : leadMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold leadMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

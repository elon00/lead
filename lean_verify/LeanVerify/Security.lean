import LeanVerify.Invariants
namespace LeanVerify
theorem lead_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leadMint st amt val = none := by
  simp [leadMint, hLock]

theorem lead_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leadUnitCostWei) : leadMint st amt val = none := by
  unfold leadMint
  simp [Nat.not_le_of_lt hUnder]

theorem lead_zero_owner_rejected (st : ContractState) :
    leadAcceptOwner st 0 = none := by
  simp [leadAcceptOwner]
end LeanVerify

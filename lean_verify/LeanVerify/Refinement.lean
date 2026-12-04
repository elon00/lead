import LeanVerify.Correctness
namespace LeanVerify
def leadInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leadMint leadInit 2 (2 * leadUnitCostWei)).isSome = true := by decide
example : leadMint { leadInit with locked := 2 } 1 leadUnitCostWei = none := by decide
example : leadAcceptOwner leadInit 0 = none := by decide
end LeanVerify

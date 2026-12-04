-- Grounded in lead (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def leadUnitCostWei : Nat := 1
def leadMaxCap : Nat := 10000
def leadDecimals : Nat := 9
inductive LeadErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

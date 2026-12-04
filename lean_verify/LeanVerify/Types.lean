-- Grounded in fiatz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fiatzUnitCostWei : Nat := 1
def fiatzMaxCap : Nat := 10000
def fiatzDecimals : Nat := 9
inductive FiatzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

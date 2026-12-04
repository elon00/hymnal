-- Grounded in hymnal (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hymnalUnitCostWei : Nat := 1
def hymnalMaxCap : Nat := 10000
def hymnalDecimals : Nat := 9
inductive HymnalErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

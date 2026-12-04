-- Grounded in club (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clubUnitCostWei : Nat := 1
def clubMaxCap : Nat := 10000
def clubDecimals : Nat := 9
inductive ClubErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

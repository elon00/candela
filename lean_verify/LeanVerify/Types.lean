-- Grounded in candela (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def candelaUnitCostWei : Nat := 1
def candelaMaxCap : Nat := 10000
def candelaDecimals : Nat := 9
inductive CandelaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

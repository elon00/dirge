-- Grounded in dirge (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dirgeUnitCostWei : Nat := 1
def dirgeMaxCap : Nat := 10000
def dirgeDecimals : Nat := 9
inductive DirgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

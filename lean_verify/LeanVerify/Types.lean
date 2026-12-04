-- Grounded in rootx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rootxUnitCostWei : Nat := 1
def rootxMaxCap : Nat := 10000
def rootxDecimals : Nat := 9
inductive RootxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in signalx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def signalxUnitCostWei : Nat := 1
def signalxMaxCap : Nat := 10000
def signalxDecimals : Nat := 9
inductive SignalxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

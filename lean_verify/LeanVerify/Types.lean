-- Grounded in locker (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lockerUnitCostWei : Nat := 1
def lockerMaxCap : Nat := 10000
def lockerDecimals : Nat := 9
inductive LockerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

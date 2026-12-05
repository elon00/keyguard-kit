-- Grounded in keyguard-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def keyguard_kitUnitCostWei : Nat := 100000
def keyguard_kitMaxCap : Nat := 10000
def keyguard_kitDecimals : Nat := 18
inductive KeyguardKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in sphincs-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sphincs_kitUnitCostWei : Nat := 100000
def sphincs_kitMaxCap : Nat := 10000
def sphincs_kitDecimals : Nat := 18
inductive SphincsKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

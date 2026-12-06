-- Grounded in relaypor-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def relaypor_lensUnitCostWei : Nat := 100000
def relaypor_lensMaxCap : Nat := 10000
def relaypor_lensDecimals : Nat := 18
inductive RelayporLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def relaypor_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (relaypor_lensMint relaypor_lensInit 2 (2 * relaypor_lensUnitCostWei)).isSome = true := by decide
example : relaypor_lensMint { relaypor_lensInit with locked := 2 } 1 relaypor_lensUnitCostWei = none := by decide
example : relaypor_lensAcceptOwner relaypor_lensInit 0 = none := by decide
end LeanVerify

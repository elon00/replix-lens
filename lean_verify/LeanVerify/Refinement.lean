import LeanVerify.Correctness
namespace LeanVerify
def replix_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (replix_lensMint replix_lensInit 2 (2 * replix_lensUnitCostWei)).isSome = true := by decide
example : replix_lensMint { replix_lensInit with locked := 2 } 1 replix_lensUnitCostWei = none := by decide
example : replix_lensAcceptOwner replix_lensInit 0 = none := by decide
end LeanVerify

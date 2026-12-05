import LeanVerify.Correctness
namespace LeanVerify
def nodeflow_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nodeflow_lensMint nodeflow_lensInit 2 (2 * nodeflow_lensUnitCostWei)).isSome = true := by decide
example : nodeflow_lensMint { nodeflow_lensInit with locked := 2 } 1 nodeflow_lensUnitCostWei = none := by decide
example : nodeflow_lensAcceptOwner nodeflow_lensInit 0 = none := by decide
end LeanVerify

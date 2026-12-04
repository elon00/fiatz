import LeanVerify.Correctness
namespace LeanVerify
def fiatzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fiatzMint fiatzInit 2 (2 * fiatzUnitCostWei)).isSome = true := by decide
example : fiatzMint { fiatzInit with locked := 2 } 1 fiatzUnitCostWei = none := by decide
example : fiatzAcceptOwner fiatzInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def candelaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (candelaMint candelaInit 2 (2 * candelaUnitCostWei)).isSome = true := by decide
example : candelaMint { candelaInit with locked := 2 } 1 candelaUnitCostWei = none := by decide
example : candelaAcceptOwner candelaInit 0 = none := by decide
end LeanVerify

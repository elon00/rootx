import LeanVerify.Correctness
namespace LeanVerify
def rootxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rootxMint rootxInit 2 (2 * rootxUnitCostWei)).isSome = true := by decide
example : rootxMint { rootxInit with locked := 2 } 1 rootxUnitCostWei = none := by decide
example : rootxAcceptOwner rootxInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def billetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (billetMint billetInit 2 (2 * billetUnitCostWei)).isSome = true := by decide
example : billetMint { billetInit with locked := 2 } 1 billetUnitCostWei = none := by decide
example : billetAcceptOwner billetInit 0 = none := by decide
end LeanVerify

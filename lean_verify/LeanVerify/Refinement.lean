import LeanVerify.Correctness
namespace LeanVerify
def hymnalInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hymnalMint hymnalInit 2 (2 * hymnalUnitCostWei)).isSome = true := by decide
example : hymnalMint { hymnalInit with locked := 2 } 1 hymnalUnitCostWei = none := by decide
example : hymnalAcceptOwner hymnalInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def gasless_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasless_lensMint gasless_lensInit 2 (2 * gasless_lensUnitCostWei)).isSome = true := by decide
example : gasless_lensMint { gasless_lensInit with locked := 2 } 1 gasless_lensUnitCostWei = none := by decide
example : gasless_lensAcceptOwner gasless_lensInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def aigate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aigate_lensMint aigate_lensInit 2 (2 * aigate_lensUnitCostWei)).isSome = true := by decide
example : aigate_lensMint { aigate_lensInit with locked := 2 } 1 aigate_lensUnitCostWei = none := by decide
example : aigate_lensAcceptOwner aigate_lensInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def prunex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prunex_lensMint prunex_lensInit 2 (2 * prunex_lensUnitCostWei)).isSome = true := by decide
example : prunex_lensMint { prunex_lensInit with locked := 2 } 1 prunex_lensUnitCostWei = none := by decide
example : prunex_lensAcceptOwner prunex_lensInit 0 = none := by decide
end LeanVerify

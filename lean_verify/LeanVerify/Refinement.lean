import LeanVerify.Correctness
namespace LeanVerify
def peepxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (peepxMint peepxInit 2 (2 * peepxUnitCostWei)).isSome = true := by decide
example : peepxMint { peepxInit with locked := 2 } 1 peepxUnitCostWei = none := by decide
example : peepxAcceptOwner peepxInit 0 = none := by decide
end LeanVerify

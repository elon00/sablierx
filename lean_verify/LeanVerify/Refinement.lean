import LeanVerify.Correctness
namespace LeanVerify
def sablierxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sablierxMint sablierxInit 2 (2 * sablierxUnitCostWei)).isSome = true := by decide
example : sablierxMint { sablierxInit with locked := 2 } 1 sablierxUnitCostWei = none := by decide
example : sablierxAcceptOwner sablierxInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def optimxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optimxMint optimxInit 2 (2 * optimxUnitCostWei)).isSome = true := by decide
example : optimxMint { optimxInit with locked := 2 } 1 optimxUnitCostWei = none := by decide
example : optimxAcceptOwner optimxInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def attestxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (attestxMint attestxInit 2 (2 * attestxUnitCostWei)).isSome = true := by decide
example : attestxMint { attestxInit with locked := 2 } 1 attestxUnitCostWei = none := by decide
example : attestxAcceptOwner attestxInit 0 = none := by decide
end LeanVerify

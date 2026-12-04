import LeanVerify.Correctness
namespace LeanVerify
def clubInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clubMint clubInit 2 (2 * clubUnitCostWei)).isSome = true := by decide
example : clubMint { clubInit with locked := 2 } 1 clubUnitCostWei = none := by decide
example : clubAcceptOwner clubInit 0 = none := by decide
end LeanVerify

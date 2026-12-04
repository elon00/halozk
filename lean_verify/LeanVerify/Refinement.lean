import LeanVerify.Correctness
namespace LeanVerify
def halozkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (halozkMint halozkInit 2 (2 * halozkUnitCostWei)).isSome = true := by decide
example : halozkMint { halozkInit with locked := 2 } 1 halozkUnitCostWei = none := by decide
example : halozkAcceptOwner halozkInit 0 = none := by decide
end LeanVerify

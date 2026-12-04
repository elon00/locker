import LeanVerify.Correctness
namespace LeanVerify
def lockerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lockerMint lockerInit 2 (2 * lockerUnitCostWei)).isSome = true := by decide
example : lockerMint { lockerInit with locked := 2 } 1 lockerUnitCostWei = none := by decide
example : lockerAcceptOwner lockerInit 0 = none := by decide
end LeanVerify

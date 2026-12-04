import LeanVerify.Correctness
namespace LeanVerify
def concorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (concorMint concorInit 2 (2 * concorUnitCostWei)).isSome = true := by decide
example : concorMint { concorInit with locked := 2 } 1 concorUnitCostWei = none := by decide
example : concorAcceptOwner concorInit 0 = none := by decide
end LeanVerify

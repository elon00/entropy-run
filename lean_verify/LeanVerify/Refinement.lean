import LeanVerify.Correctness
namespace LeanVerify
def entropy_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (entropy_runMint entropy_runInit 2 (2 * entropy_runUnitCostWei)).isSome = true := by decide
example : entropy_runMint { entropy_runInit with locked := 2 } 1 entropy_runUnitCostWei = none := by decide
example : entropy_runAcceptOwner entropy_runInit 0 = none := by decide
end LeanVerify

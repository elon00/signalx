import LeanVerify.Correctness
namespace LeanVerify
def signalxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (signalxMint signalxInit 2 (2 * signalxUnitCostWei)).isSome = true := by decide
example : signalxMint { signalxInit with locked := 2 } 1 signalxUnitCostWei = none := by decide
example : signalxAcceptOwner signalxInit 0 = none := by decide
end LeanVerify

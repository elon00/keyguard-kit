import LeanVerify.Correctness
namespace LeanVerify
def keyguard_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (keyguard_kitMint keyguard_kitInit 2 (2 * keyguard_kitUnitCostWei)).isSome = true := by decide
example : keyguard_kitMint { keyguard_kitInit with locked := 2 } 1 keyguard_kitUnitCostWei = none := by decide
example : keyguard_kitAcceptOwner keyguard_kitInit 0 = none := by decide
end LeanVerify

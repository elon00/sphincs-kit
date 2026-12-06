import LeanVerify.Correctness
namespace LeanVerify
def sphincs_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sphincs_kitMint sphincs_kitInit 2 (2 * sphincs_kitUnitCostWei)).isSome = true := by decide
example : sphincs_kitMint { sphincs_kitInit with locked := 2 } 1 sphincs_kitUnitCostWei = none := by decide
example : sphincs_kitAcceptOwner sphincs_kitInit 0 = none := by decide
end LeanVerify

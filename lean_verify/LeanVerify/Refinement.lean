import LeanVerify.Correctness
namespace LeanVerify
def zkreg_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkreg_kitMint zkreg_kitInit 2 (2 * zkreg_kitUnitCostWei)).isSome = true := by decide
example : zkreg_kitMint { zkreg_kitInit with locked := 2 } 1 zkreg_kitUnitCostWei = none := by decide
example : zkreg_kitAcceptOwner zkreg_kitInit 0 = none := by decide
end LeanVerify

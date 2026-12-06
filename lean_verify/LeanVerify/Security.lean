import LeanVerify.Invariants
namespace LeanVerify
theorem zkreg_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkreg_kitMint st amt val = none := by
  simp [zkreg_kitMint, hLock]

theorem zkreg_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkreg_kitUnitCostWei) : zkreg_kitMint st amt val = none := by
  unfold zkreg_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkreg_kit_zero_owner_rejected (st : ContractState) :
    zkreg_kitAcceptOwner st 0 = none := by
  simp [zkreg_kitAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem sphincs_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sphincs_kitMint st amt val = none := by
  simp [sphincs_kitMint, hLock]

theorem sphincs_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sphincs_kitUnitCostWei) : sphincs_kitMint st amt val = none := by
  unfold sphincs_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem sphincs_kit_zero_owner_rejected (st : ContractState) :
    sphincs_kitAcceptOwner st 0 = none := by
  simp [sphincs_kitAcceptOwner]
end LeanVerify

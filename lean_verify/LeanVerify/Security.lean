import LeanVerify.Invariants
namespace LeanVerify
theorem keyguard_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : keyguard_kitMint st amt val = none := by
  simp [keyguard_kitMint, hLock]

theorem keyguard_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * keyguard_kitUnitCostWei) : keyguard_kitMint st amt val = none := by
  unfold keyguard_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem keyguard_kit_zero_owner_rejected (st : ContractState) :
    keyguard_kitAcceptOwner st 0 = none := by
  simp [keyguard_kitAcceptOwner]
end LeanVerify

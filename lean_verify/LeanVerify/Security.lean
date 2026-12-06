import LeanVerify.Invariants
namespace LeanVerify
theorem sundar_pichai_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sundar_pichai_aiMint st amt val = none := by
  simp [sundar_pichai_aiMint, hLock]

theorem sundar_pichai_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sundar_pichai_aiUnitCostWei) : sundar_pichai_aiMint st amt val = none := by
  unfold sundar_pichai_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem sundar_pichai_ai_zero_owner_rejected (st : ContractState) :
    sundar_pichai_aiAcceptOwner st 0 = none := by
  simp [sundar_pichai_aiAcceptOwner]
end LeanVerify

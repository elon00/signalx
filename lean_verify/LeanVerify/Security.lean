import LeanVerify.Invariants
namespace LeanVerify
theorem signalx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : signalxMint st amt val = none := by
  simp [signalxMint, hLock]

theorem signalx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * signalxUnitCostWei) : signalxMint st amt val = none := by
  unfold signalxMint
  simp [Nat.not_le_of_lt hUnder]

theorem signalx_zero_owner_rejected (st : ContractState) :
    signalxAcceptOwner st 0 = none := by
  simp [signalxAcceptOwner]
end LeanVerify

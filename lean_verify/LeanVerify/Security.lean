import LeanVerify.Invariants
namespace LeanVerify
theorem optimx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optimxMint st amt val = none := by
  simp [optimxMint, hLock]

theorem optimx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optimxUnitCostWei) : optimxMint st amt val = none := by
  unfold optimxMint
  simp [Nat.not_le_of_lt hUnder]

theorem optimx_zero_owner_rejected (st : ContractState) :
    optimxAcceptOwner st 0 = none := by
  simp [optimxAcceptOwner]
end LeanVerify

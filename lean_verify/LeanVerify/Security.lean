import LeanVerify.Invariants
namespace LeanVerify
theorem halozk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : halozkMint st amt val = none := by
  simp [halozkMint, hLock]

theorem halozk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * halozkUnitCostWei) : halozkMint st amt val = none := by
  unfold halozkMint
  simp [Nat.not_le_of_lt hUnder]

theorem halozk_zero_owner_rejected (st : ContractState) :
    halozkAcceptOwner st 0 = none := by
  simp [halozkAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem wasmx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wasmx_lensMint st amt val = none := by
  simp [wasmx_lensMint, hLock]

theorem wasmx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wasmx_lensUnitCostWei) : wasmx_lensMint st amt val = none := by
  unfold wasmx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem wasmx_lens_zero_owner_rejected (st : ContractState) :
    wasmx_lensAcceptOwner st 0 = none := by
  simp [wasmx_lensAcceptOwner]
end LeanVerify

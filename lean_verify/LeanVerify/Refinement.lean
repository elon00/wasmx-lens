import LeanVerify.Correctness
namespace LeanVerify
def wasmx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wasmx_lensMint wasmx_lensInit 2 (2 * wasmx_lensUnitCostWei)).isSome = true := by decide
example : wasmx_lensMint { wasmx_lensInit with locked := 2 } 1 wasmx_lensUnitCostWei = none := by decide
example : wasmx_lensAcceptOwner wasmx_lensInit 0 = none := by decide
end LeanVerify

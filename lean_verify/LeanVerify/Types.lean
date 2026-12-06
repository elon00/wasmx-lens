-- Grounded in wasmx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wasmx_lensUnitCostWei : Nat := 100000
def wasmx_lensMaxCap : Nat := 10000
def wasmx_lensDecimals : Nat := 18
inductive WasmxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

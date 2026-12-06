import LeanVerify.Correctness
namespace LeanVerify
def themis_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (themis_runMint themis_runInit 2 (2 * themis_runUnitCostWei)).isSome = true := by decide
example : themis_runMint { themis_runInit with locked := 2 } 1 themis_runUnitCostWei = none := by decide
example : themis_runAcceptOwner themis_runInit 0 = none := by decide
end LeanVerify

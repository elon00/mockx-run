import LeanVerify.Correctness
namespace LeanVerify
def mockx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mockx_runMint mockx_runInit 2 (2 * mockx_runUnitCostWei)).isSome = true := by decide
example : mockx_runMint { mockx_runInit with locked := 2 } 1 mockx_runUnitCostWei = none := by decide
example : mockx_runAcceptOwner mockx_runInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def panoramix_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panoramix_gateMint panoramix_gateInit 2 (2 * panoramix_gateUnitCostWei)).isSome = true := by decide
example : panoramix_gateMint { panoramix_gateInit with locked := 2 } 1 panoramix_gateUnitCostWei = none := by decide
example : panoramix_gateAcceptOwner panoramix_gateInit 0 = none := by decide
end LeanVerify

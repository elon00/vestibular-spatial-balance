-- Grounded in vestibular-spatial-balance (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def vestibular_spatial_balanceUnitCostWei : Nat := 100000
def vestibular_spatial_balanceMaxCap : Nat := 10000
def vestibular_spatial_balanceDecimals : Nat := 18
inductive VestibularSpatialBalanceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in sundar-pichai-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def sundar_pichai_aiUnitCostWei : Nat := 1
def sundar_pichai_aiMaxCap : Nat := 10000
def sundar_pichai_aiDecimals : Nat := 9
inductive SundarPichaiAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in tunisia-sovereign-ai (src/conway_consensus.py, src/pqc_layer.py, src/sovereign_core.py, src/x402_telemetry.py)
namespace LeanVerify
def tunisia_sovereign_aiQuotaCap : Nat := 10000
def tunisia_sovereign_aiEpochUnit : Nat := 100000
inductive TunisiaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify

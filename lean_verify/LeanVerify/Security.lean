import LeanVerify.Invariants
namespace LeanVerify
theorem tunisia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : tunisia_sovereign_aiExecute st n c sig = none := by
  simp [tunisia_sovereign_aiExecute, hP]

theorem tunisia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    tunisia_sovereign_aiExecute st n c false = none := by
  simp [tunisia_sovereign_aiExecute]

theorem tunisia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : tunisia_sovereign_aiExecute st n c sig = none := by
  unfold tunisia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

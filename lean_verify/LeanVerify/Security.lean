import LeanVerify.Invariants
namespace LeanVerify
theorem romania_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : romania_sovereign_aiExecute st n c sig = none := by
  simp [romania_sovereign_aiExecute, hP]

theorem romania_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    romania_sovereign_aiExecute st n c false = none := by
  simp [romania_sovereign_aiExecute]

theorem romania_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : romania_sovereign_aiExecute st n c sig = none := by
  unfold romania_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

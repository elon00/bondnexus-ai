import LeanVerify.Invariants
namespace LeanVerify
theorem bondnexus_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bondnexus_aiExecute st n c sig = none := by
  simp [bondnexus_aiExecute, hP]

theorem bondnexus_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bondnexus_aiExecute st n c false = none := by
  simp [bondnexus_aiExecute]

theorem bondnexus_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bondnexus_aiExecute st n c sig = none := by
  unfold bondnexus_aiExecute
  rw [hSeen]
  simp
end LeanVerify

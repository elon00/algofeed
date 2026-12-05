import LeanVerify.Invariants
namespace LeanVerify
theorem algofeed_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : algofeedExecute st n c sig = none := by
  simp [algofeedExecute, hP]

theorem algofeed_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    algofeedExecute st n c false = none := by
  simp [algofeedExecute]

theorem algofeed_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : algofeedExecute st n c sig = none := by
  unfold algofeedExecute
  rw [hSeen]
  simp
end LeanVerify

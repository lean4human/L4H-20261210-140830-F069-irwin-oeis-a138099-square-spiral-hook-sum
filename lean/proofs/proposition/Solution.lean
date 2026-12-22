-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Polyomino.IrwinA138099HookSum

open D5.S3.Combinatorics.Polyomino.IrwinA138099HookSum

private def targetState (s : WalkState) : IrwinA138099WalkState :=
  ⟨s.cell, s.leg, s.used⟩

private theorem targetLegDirection_eq (leg : ℕ) :
    irwinA138099LegDirection leg = legDirection leg := by
  have hmod : leg % 4 < 4 := Nat.mod_lt _ (by decide)
  unfold irwinA138099LegDirection legDirection
  generalize leg % 4 = direction at hmod ⊢
  interval_cases direction <;> rfl

private theorem targetAdvance_eq (s : WalkState) :
    irwinA138099Advance (targetState s) = targetState (advance s) := by
  unfold irwinA138099Advance advance
  dsimp only [targetState]
  rw [targetLegDirection_eq]
  by_cases h : s.used + 1 = s.leg / 2 + 1
  · simp only [h, ↓reduceIte]
  · simp only [h, ↓reduceIte]

private theorem targetWalk_eq (n : ℕ) :
    irwinA138099Walk n = targetState (walk n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [irwinA138099Walk, walk, ih, targetAdvance_eq]

private theorem targetCell_eq (n : ℕ) :
    (irwinA138099Walk n).cell = (walk n).cell :=
  congrArg IrwinA138099WalkState.cell (targetWalk_eq n)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, IrwinA138099IsSequence, IsSourceSequence,
    irwinA138099TrianglePrefix, trianglePrefix, irwinA138099TriangleEntry, triangleEntry,
    IrwinA138099IsSpiral, IsSourceSpiral, targetCell_eq,
    irwinA138099HookSum, hookSum, irwinA138099HookLength, hookLength] using
    D5.S3.Combinatorics.Polyomino.IrwinA138099HookSum.result

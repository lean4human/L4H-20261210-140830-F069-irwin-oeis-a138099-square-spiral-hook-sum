import Mathlib

def irwinA138099TriangleEntry (k j : ℕ) : ℕ := j + k / 2

def irwinA138099TrianglePrefix (k : ℕ) : ℕ :=
  (Finset.range k).sum (fun i => (i + 2) / 2)

def IrwinA138099IsSequence (a : ℕ → ℕ) : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ j : ℕ, 1 ≤ j → j ≤ (k + 1) / 2 →
    a (irwinA138099TrianglePrefix (k - 1) + j) = irwinA138099TriangleEntry k j

def irwinA138099LegDirection (leg : ℕ) : ℤ × ℤ :=
  match leg % 4 with
  | 0 => (-1, 0)
  | 1 => (0, 1)
  | 2 => (1, 0)
  | _ => (0, -1)

structure IrwinA138099WalkState where
  cell : ℤ × ℤ
  leg : ℕ
  used : ℕ

def irwinA138099Advance (s : IrwinA138099WalkState) : IrwinA138099WalkState :=
  let d := irwinA138099LegDirection s.leg
  let p := (s.cell.1 + d.1, s.cell.2 + d.2)
  if s.used + 1 = s.leg / 2 + 1 then
    ⟨p, s.leg + 1, 0⟩
  else
    ⟨p, s.leg, s.used + 1⟩

def irwinA138099Walk : ℕ → IrwinA138099WalkState
  | 0 => ⟨(0, 0), 0, 0⟩
  | n + 1 => irwinA138099Advance (irwinA138099Walk n)

def IrwinA138099IsSpiral (T : ℕ → Finset (ℤ × ℤ)) : Prop :=
  T 0 = ∅ ∧ ∀ n : ℕ, T (n + 1) = insert (irwinA138099Walk n).cell (T n)

def irwinA138099HookLength (D : Finset (ℤ × ℤ)) (c : ℤ × ℤ) : ℕ :=
  1 + (D.filter (fun d => d.2 = c.2 ∧ c.1 < d.1)).card +
    (D.filter (fun d => d.1 = c.1 ∧ c.2 < d.2)).card

def irwinA138099HookSum (D : Finset (ℤ × ℤ)) : ℕ :=
  D.sum (fun c => irwinA138099HookLength D c)

def wishpool_target_prop : Prop :=
  (∃ a : ℕ → ℕ, IrwinA138099IsSequence a) ∧
  (∃ T : ℕ → Finset (ℤ × ℤ), IrwinA138099IsSpiral T) ∧
  ∀ (a : ℕ → ℕ) (T : ℕ → Finset (ℤ × ℤ)),
    IrwinA138099IsSequence a → IrwinA138099IsSpiral T →
      ∀ n : ℕ, 1 ≤ n →
        (a n : ℤ) = (irwinA138099HookSum (T n) : ℤ) - (irwinA138099HookSum (T (n - 1)) : ℤ)

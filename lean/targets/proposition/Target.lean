import Mathlib

/-- Legal knight moves between digits on the telephone keypad. -/
abbrev knightDiallerAdjacency (i j : Fin 10) : Prop :=
  (i = 0 ∧ (j = 4 ∨ j = 6)) ∨
  (i = 1 ∧ (j = 6 ∨ j = 8)) ∨
  (i = 2 ∧ (j = 7 ∨ j = 9)) ∨
  (i = 3 ∧ (j = 4 ∨ j = 8)) ∨
  (i = 4 ∧ (j = 3 ∨ j = 9 ∨ j = 0)) ∨
  (i = 6 ∧ (j = 1 ∨ j = 7 ∨ j = 0)) ∨
  (i = 7 ∧ (j = 2 ∨ j = 6)) ∨
  (i = 8 ∧ (j = 1 ∨ j = 3)) ∨
  (i = 9 ∧ (j = 2 ∨ j = 4))

/-- The number of digit strings formed by making exactly n knight moves. -/
def knightDiallerCount (n : ℕ) : ℕ :=
  ((Fintype.piFinset
      (fun _ : Fin (n + 1) => (Finset.univ : Finset (Fin 10)))).filter
    (fun s : Fin (n + 1) → Fin 10 =>
      ∀ i : Fin n, knightDiallerAdjacency (s i.castSucc) (s i.succ))).card

/-- Barker's recurrence for all digit string lengths above six. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    knightDiallerCount (n + 6) + 4 * knightDiallerCount (n + 2) =
      6 * knightDiallerCount (n + 4)

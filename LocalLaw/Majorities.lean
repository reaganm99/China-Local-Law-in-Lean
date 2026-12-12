import Std

namespace LocalLaw.Majorities

inductive Pool where
  | allMembers | present | voted
  deriving DecidableEq

structure Ballot where
  members : Nat
  present : Nat
  voting : Nat
  support : Nat

structure Rule where
  matter : String
  basis : String
  pool : Pool

def denominator (r : Rule) (b : Ballot) : Nat :=
  match r.pool with
  | .allMembers => b.members
  | .present => b.present
  | .voted => b.voting

/-- 仅核对选定会议的计数，限每人一票且投票人均到会的情形。
    资格、会议是否成立、票的效力、适用版本及其他程序均须由外部核实。 -/
def consistent (b : Ballot) : Prop :=
  b.support ≤ b.voting ∧ b.voting ≤ b.present ∧ b.present ≤ b.members
instance (b : Ballot) : Decidable (consistent b) := by unfold consistent; infer_instance

inductive Result where
  | invalid | exceedsHalf | insufficient
  deriving DecidableEq

def assess (r : Rule) (b : Ballot) : Result :=
  if consistent b ∧ 0 < denominator r b then
    if 2 * b.support > denominator r b then .exceedsHalf else .insufficient
  else .invalid

theorem threshold_iff (r : Rule) (b : Ballot) :
    assess r b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator r b ∧ denominator r b / 2 + 1 ≤ b.support := by
  unfold assess
  split
  · rename_i h
    simp only [h.1, h.2, true_and]
    split <;> simp <;> omega
  · rename_i h
    simp
    exact fun x y => False.elim (h ⟨x,y⟩)

def tests (r : Rule) : List Result :=
  [assess r ⟨10,10,10,5⟩, assess r ⟨10,10,10,6⟩, assess r ⟨9,9,9,5⟩,
   assess r ⟨12,10,8,6⟩, assess r ⟨12,10,8,5⟩,
   assess r ⟨10,10,8,9⟩, assess r ⟨10,9,10,6⟩,
   assess r ⟨10,11,9,6⟩, assess r ⟨0,0,0,0⟩]

example : assess ⟨"会议", "全体成员", .allMembers⟩ ⟨12,10,8,6⟩ = .insufficient := rfl
example : assess ⟨"会议", "到会人员", .present⟩ ⟨12,10,8,6⟩ = .exceedsHalf := rfl

end LocalLaw.Majorities

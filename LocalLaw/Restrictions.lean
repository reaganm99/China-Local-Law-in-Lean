import LocalLaw.Conditional

namespace LocalLaw.Restrictions
open LocalLaw.Conditional (Fact)

inductive Step where
  | approval | consent | procedure

inductive Kind where
  | direct | unilateral | prior (step : Step)

structure Rule where
  kind : Kind
  lead : String
  requirement : String
  action : String

/-- 同一具体事件。inScope 核实主体、地域、例外和其他前提，不含另列的事先手续。
    unilateral 需另核是否属于原文的“擅自”，不能从缺少某一文件推定。
    手续是否在行为发生时已具备，以及是否涵盖本次行为及主体，分别核实。 -/
structure Record where
  inScope : Fact
  occurred : Fact
  unilateral : Fact
  inTime : Step → Fact
  covers : Step → Fact

abbrev Evidence := Rule → Record

def absent (inTime covers : Fact) : Fact :=
  match inTime, covers with
  | .no, _ | _, .no => .yes
  | .yes, .yes => .no
  | _, _ => .unknown

def additional (kind : Kind) (x : Record) : Fact :=
  match kind with
  | .direct => .yes
  | .unilateral => x.unilateral
  | .prior s => absent (x.inTime s) (x.covers s)

inductive Result where
  | notTriggered | pending | conflict
  deriving DecidableEq

def check (kind : Kind) (x : Record) : Result :=
  match x.inScope, x.occurred, additional kind x with
  | .no, _, _ | _, .no, _ | _, _, .no => .notTriggered
  | .yes, .yes, .yes => .conflict
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) := check r.kind (e r)

def conflictFacts (r : Rule) (e : Evidence) : Prop :=
  (e r).inScope = .yes ∧ (e r).occurred = .yes ∧ additional r.kind (e r) = .yes

theorem conflict_iff (r : Rule) (e : Evidence) :
    review r e = .conflict ↔ conflictFacts r e := by
  cases h : (e r).inScope <;> cases a : (e r).occurred <;>
    cases q : additional r.kind (e r) <;> simp [review, check, conflictFacts, h, a, q]

def sample (r : Rule) (s a u t c : Fact) : Result :=
  review r (fun _ => ⟨s, a, u, fun _ => t, fun _ => c⟩)

def tests (r : Rule) : List Result :=
  [sample r .yes .yes .yes .no .yes, sample r .yes .yes .no .yes .yes,
   sample r .yes .yes .unknown .yes .no, sample r .yes .yes .yes .unknown .yes,
   sample r .no .yes .yes .no .no, sample r .yes .no .yes .no .no,
   sample r .unknown .yes .yes .no .no, sample r .yes .unknown .yes .no .no]

example : absent .unknown .no = .yes := rfl
example : absent .unknown .yes = .unknown := rfl
example : absent .yes .yes = .no := rfl
end LocalLaw.Restrictions

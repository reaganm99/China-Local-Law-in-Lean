import LocalLaw.Conditional

namespace LocalLaw.Branches
open LocalLaw.Conditional

/-- d 表示应当实施，b 表示不得实施。两项的顺序与原文相同。 -/
inductive Pattern where
  | d | b | dd | db | bb

structure Branch where
  kind : Pattern
  condition : String
  actor : String
  first : String
  second : String

/-- 必须同时核实主体和另外列出的前提。未单列前提时，只问主体是否适用。 -/
def applicable (r : Branch) (e : Key → Fact) : Fact :=
  let g := if r.condition = "" then Fact.yes else e (.condition r.condition)
  match e (.subject r.actor), g with
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def invert : Fact → Fact
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

def assess : Pattern → Fact → Fact → Result
  | .d, a, _ => dutyStatus a
  | .b, a, _ => banStatus a
  | .dd, a, b => joint a b
  | .db, a, b => joint a (invert b)
  | .bb, a, b => joint (invert a) (invert b)

def evaluate (r : Branch) (e : Key → Fact) : Result :=
  gate (applicable r e) (assess r.kind (e (.action r.actor r.first))
    (e (.additional r.actor r.second)))

/-- 只标记明确违背所选分句的证据，不从缺失记录推出否定事实。 -/
def Conflict : Pattern → Fact → Fact → Prop
  | .d, a, _ => a = .no
  | .b, a, _ => a = .yes
  | .dd, a, b => a = .no ∨ b = .no
  | .db, a, b => a = .no ∨ b = .yes
  | .bb, a, b => a = .yes ∨ b = .yes

def Violated (r : Branch) (e : Key → Fact) : Prop :=
  e (.subject r.actor) = .yes ∧
    (r.condition = "" ∨ e (.condition r.condition) = .yes) ∧
    Conflict r.kind (e (.action r.actor r.first)) (e (.additional r.actor r.second))

theorem applicable_iff (r : Branch) (e : Key → Fact) :
    applicable r e = .yes ↔ e (.subject r.actor) = .yes ∧
      (r.condition = "" ∨ e (.condition r.condition) = .yes) := by
  by_cases hc : r.condition = "" <;> cases ha : e (.subject r.actor) <;>
    cases hg : e (.condition r.condition) <;> simp [applicable, hc, ha, hg]

theorem conflict_iff (r : Branch) (e : Key → Fact) :
    evaluate r e = .opposed ↔ Violated r e := by
  have h (g : Fact) (s : Result) : gate g s = .opposed ↔ g = .yes ∧ s = .opposed := by
    cases g <;> simp [gate]
  have k (p : Pattern) (a b : Fact) : assess p a b = .opposed ↔ Conflict p a b := by
    cases p <;> cases a <;> cases b <;> simp [assess, Conflict, joint, invert, dutyStatus, banStatus]
  simp only [evaluate, Violated, h, k, applicable_iff, and_assoc]

def sample (r : Branch) (who pre a b : Fact) : Result :=
  evaluate r fun
    | .subject _ => who
    | .condition _ => pre
    | .action _ _ => a
    | .additional _ _ => b

def tests (r : Branch) : Result × Result × Result × Result × Result × Result × Result × Result :=
  (sample r .yes .yes .yes .yes, sample r .yes .yes .yes .no, sample r .yes .yes .no .yes,
   sample r .yes .yes .no .no, sample r .yes .yes .unknown .unknown,
   sample r .no .yes .no .yes, sample r .unknown .yes .no .yes, sample r .yes .no .no .yes)

end LocalLaw.Branches

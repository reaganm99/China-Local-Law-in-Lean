import LocalLaw.Conditional

namespace LocalLaw.LocalDefinitions
open LocalLaw.Conditional (Fact)

structure Rule where
  term : String
  meaning : String

inductive Classification where
  | outside | pending | includeCase | excludeCase | confirmedIn | confirmedOut | conflict
  deriving DecidableEq

/-- 对同一版本、同一对象和同一语境比对两份独立材料。描述一栏核实定义的完整条件，
    用语一栏记录是否已把该对象归入此名称。不以缺少描述证据否定资格。 -/
structure Review where
  sameVersion : Bool
  sameObject : Bool
  applies : String → Fact
  description : String → Fact
  usage : String → Fact

def compareUse : Fact → Fact → Classification
  | .yes, .yes => .confirmedIn
  | .no, .no => .confirmedOut
  | .yes, .unknown => .includeCase
  | .no, .unknown => .excludeCase
  | .unknown, _ => .pending
  | _, _ => .conflict

def assess (r : Rule) (e : Review) : Classification :=
  if !e.sameVersion || !e.sameObject then .outside else
    match e.applies r.term with
    | .no => .outside
    | .unknown => .pending
    | .yes => compareUse (e.description r.meaning) (e.usage r.term)

theorem compare_conflict (a b : Fact) :
    compareUse a b = .conflict ↔
      (a = .yes ∧ b = .no) ∨ (a = .no ∧ b = .yes) := by
  cases a <;> cases b <;> decide

theorem conflict_iff (r : Rule) (e : Review) :
    assess r e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies r.term = .yes ∧
      ((e.description r.meaning = .yes ∧ e.usage r.term = .no) ∨
       (e.description r.meaning = .no ∧ e.usage r.term = .yes)) := by
  cases hv : e.sameVersion <;> cases ho : e.sameObject <;> cases ha : e.applies r.term <;>
    simp [assess, hv, ho, ha, compare_conflict]

theorem no_inference (r : Rule) (e : Review) (hv : e.sameVersion = true)
    (ho : e.sameObject = true) (ha : e.applies r.term = .yes)
    (hg : e.description r.meaning = .unknown) : assess r e = .pending := by
  simp [assess, hv, ho, ha, hg, compareUse]

def tests (r : Rule) : List Classification :=
  let t := fun (desc used : Fact) =>
    assess r ⟨true,true,fun _ => .yes,fun _ => desc,fun _ => used⟩
  let x : Review := ⟨true,true,fun _ => .yes,fun _ => .yes,fun _ => .no⟩
  [t .yes .yes, t .no .no, t .yes .unknown, t .no .unknown, t .no .yes, t .yes .no,
   t .unknown .yes, t .unknown .no, t .unknown .unknown,
   assess r {x with sameVersion := false}, assess r {x with sameObject := false},
   assess r {x with applies := fun _ => .no}, assess r {x with applies := fun _ => .unknown}]

end LocalLaw.LocalDefinitions

import LocalLaw.Conditional

namespace LocalLaw.ConsequenceChecks
open LocalLaw.Conditional (Fact)

inductive Branch where
  | rectify | compensate | discipline | refer | impose | liability
  deriving DecidableEq

structure Rule where
  situation : String
  response : String
  branch : Branch

/-- 同一条文和同一事件。整段前提包括违反行为、主体资格和相关因果关系。
    具体后件中其他条件、裁量和例外须先核实。若涉及转引，需核准所引依据。
    赔偿分支另核损害归属。处分和追责的认定须由有权机关提供。 -/
structure Evidence where
  sameMatter : Bool
  facts : String → Fact
  responseScope : String → Fact
  exceptionApplies : Fact
  basis : Fact
  attributableLoss : Fact
  competentFinding : Fact
  record : Branch → String → Fact

def additional (m : Branch) (e : Evidence) : Fact :=
  match m with
  | .refer => e.basis
  | .compensate => e.attributableLoss
  | .discipline | .impose | .liability => e.competentFinding
  | .rectify => .yes

inductive Status where
  | otherCase | pending | notTriggered | exception | documented | unrecorded
  deriving DecidableEq

def inspectCase (r : Rule) (e : Evidence) : Status :=
  if !e.sameMatter then .otherCase else
  match e.facts r.situation, e.responseScope r.response, e.exceptionApplies, additional r.branch e,
      e.record r.branch r.response with
  | .no, _, _, _, _ => .notTriggered
  | _, .no, _, _, _ => .otherCase
  | _, _, .yes, _, _ => .exception
  | .yes, .yes, .no, .yes, .yes => .documented
  | .yes, .yes, .no, .yes, .no => .unrecorded
  | _, _, _, _, _ => .pending

theorem documented_iff (r : Rule) (e : Evidence) :
    inspectCase r e = .documented ↔ e.sameMatter = true ∧
    e.facts r.situation = .yes ∧ e.responseScope r.response = .yes ∧
    e.exceptionApplies = .no ∧ additional r.branch e = .yes ∧
    e.record r.branch r.response = .yes := by
  unfold inspectCase
  split
  · simp_all
  · split <;> simp_all

def tests (r : Rule) : List Status :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,.no,.yes,.yes,.yes,fun _ _ => .yes⟩
  [inspectCase r e, inspectCase r {e with sameMatter := false},
   inspectCase r {e with facts := fun _ => .no}, inspectCase r {e with facts := fun _ => .unknown},
   inspectCase r {e with responseScope := fun _ => .no}, inspectCase r {e with responseScope := fun _ => .unknown},
   inspectCase r {e with exceptionApplies := .yes}, inspectCase r {e with exceptionApplies := .unknown},
   inspectCase r {e with record := fun _ _ => .no}, inspectCase r {e with record := fun _ _ => .unknown},
   inspectCase r {e with basis := .unknown}, inspectCase r {e with attributableLoss := .unknown},
   inspectCase r {e with competentFinding := .unknown}]

end LocalLaw.ConsequenceChecks

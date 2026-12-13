import LocalLaw.Conditional

namespace LocalLaw.OfficeRemits
open LocalLaw.Conditional (Fact)

inductive Role where
  | responsible | duty | permission | prohibition | entitlement
  deriving DecidableEq

structure Rule where
  office : String
  remit : String
  role : Role

/-- 同一版本和事项下核对机关的法定身份、地域层级、事项权限以及其他启动条件。
    办理记录以整段事项为单位。主体内部分工、例外和后续条件均由外部查明。 -/
structure Evidence where
  sameCase : Bool
  identity : String → Fact
  jurisdiction : Fact
  withinRemit : String → Fact
  conditions : Fact
  action : String → String → Fact

inductive Outcome where
  | outside | pending | carriedOut | absent | used | unused | detected | notSeen
  deriving DecidableEq

def finding (m : Role) (done : Bool) : Outcome :=
  match m, done with
  | .prohibition, true => .detected
  | .prohibition, false => .notSeen
  | .permission, true | .entitlement, true => .used
  | .permission, false | .entitlement, false => .unused
  | _, true => .carriedOut
  | _, false => .absent

def review (r : Rule) (e : Evidence) : Outcome :=
  if !e.sameCase then .outside else
  match e.identity r.office, e.jurisdiction, e.withinRemit r.remit, e.conditions, e.action r.office r.remit with
  | .no, _, _, _, _ | _, .no, _, _, _ | _, _, .no, _, _ | _, _, _, .no, _ => .outside
  | .yes, .yes, .yes, .yes, .yes => finding r.role true
  | .yes, .yes, .yes, .yes, .no => finding r.role false
  | _, _, _, _, _ => .pending

theorem seen_iff (r : Rule) (e : Evidence) :
    review r e = finding r.role true ↔ e.sameCase = true ∧
    e.identity r.office = .yes ∧ e.jurisdiction = .yes ∧ e.withinRemit r.remit = .yes ∧
    e.conditions = .yes ∧ e.action r.office r.remit = .yes := by
  have h : Outcome.outside ≠ finding r.role true ∧ Outcome.pending ≠ finding r.role true ∧
      finding r.role false ≠ finding r.role true := by cases r.role <;> decide
  obtain ⟨h₁,h₂,h₃⟩ := h
  unfold review
  split
  · simp_all
  · split <;> simp_all

def tests (r : Rule) : List Outcome :=
  let e : Evidence := ⟨true,fun _ => .yes,.yes,fun _ => .yes,.yes,fun _ _ => .yes⟩
  [review r e, review r {e with action := fun _ _ => .no},
   review r {e with action := fun _ _ => .unknown}, review r {e with sameCase := false},
   review r {e with identity := fun _ => .no}, review r {e with identity := fun _ => .unknown},
   review r {e with jurisdiction := .no}, review r {e with jurisdiction := .unknown},
   review r {e with withinRemit := fun _ => .no}, review r {e with withinRemit := fun _ => .unknown},
   review r {e with conditions := .no}, review r {e with conditions := .unknown}]

end LocalLaw.OfficeRemits

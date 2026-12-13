import LocalLaw.Conditional

namespace LocalLaw.ScopeBoundaries
open LocalLaw.Conditional (Fact)

inductive Dimension where
  | area | actor
  deriving DecidableEq

structure Rule where
  dimension : Dimension
  boundary : String
  matter : String

inductive Outcome where
  | otherVersion | boundaryFailed | otherMatter | pending | matches
  deriving DecidableEq

/-- 同一案件中分别比对明示地域或主体和后列事项。材料缺失不等于不适用。
    区域与主体来自不同渠道，不能把地点相符用作主体相符的依据。 -/
structure Evidence where
  sameVersion : Bool
  place : String → Fact
  actor : String → Fact
  matter : String → Fact
  qualifications : Fact

def gate (r : Rule) (e : Evidence) : Fact :=
  match r.dimension with
  | .area => e.place r.boundary
  | .actor => e.actor r.boundary

def route (r : Rule) (e : Evidence) : Outcome :=
  if !e.sameVersion then .otherVersion else
    match gate r e, e.matter r.matter, e.qualifications with
    | .no, _, _ | _, _, .no => .boundaryFailed
    | _, .no, _ => .otherMatter
    | .yes, .yes, .yes => .matches
    | _, _, _ => .pending

theorem matches_iff (r : Rule) (e : Evidence) :
    route r e = .matches ↔ e.sameVersion = true ∧ gate r e = .yes ∧
      e.matter r.matter = .yes ∧ e.qualifications = .yes := by
  cases hv : e.sameVersion <;> cases hb : gate r e <;> cases hm : e.matter r.matter <;>
    cases hq : e.qualifications <;> simp [route,hv,hb,hm,hq]

def tests (r : Rule) : List Outcome :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,fun _ => .yes,.yes⟩
  [route r e, route r {e with sameVersion := false},
   route r {e with place := fun _ => .no}, route r {e with actor := fun _ => .no},
   route r {e with place := fun _ => .unknown}, route r {e with actor := fun _ => .unknown},
   route r {e with matter := fun _ => .no}, route r {e with matter := fun _ => .unknown},
   route r {e with qualifications := .no}, route r {e with qualifications := .unknown}]

end LocalLaw.ScopeBoundaries

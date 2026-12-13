import LocalLaw.Conditional

namespace LocalLaw.StatedAims
open LocalLaw.Conditional (Fact)

/-- 制定依据和地方实际是背景，均不列入目的清单。至少有两项目的。 -/
structure Rule where
  first : String
  second : String
  rest : List String
  basis : Option String
  locality : Option String

def aims (r : Rule) := r.first :: r.second :: r.rest

/-- 输入是对同一方案与各项目的关系所作的外部评价，不由目的条款推导具体义务。
背景证据表示是否与本条明列的制定依据和地方背景相符，不对依据的效力作出判断。 -/
inductive Effect where
  | supports | neutral | conflicts | unknown
  deriving DecidableEq

structure Evidence where
  basis : Fact
  locality : Fact
  effect : String → Effect

inductive Result where
  | wrongBasis | wrongLocality | pending | mixed | adverse
  | allSupported | partialSupport | neutral
  deriving DecidableEq

def background (text : Option String) (e : Fact) : Fact :=
  match text with
  | none => .yes
  | some _ => e

def supportsAll (r : Rule) (e : Evidence) : Bool :=
  (aims r).all fun goal => e.effect goal == .supports

def review (r : Rule) (e : Evidence) : Result :=
  match background r.basis e.basis, background r.locality e.locality with
  | .no, _ => .wrongBasis
  | _, .no => .wrongLocality
  | .yes, .yes =>
    if supportsAll r e then .allSupported
    else if (aims r).any (fun g => e.effect g == .unknown) then .pending
    else if (aims r).any (fun g => e.effect g == .conflicts) then
      if (aims r).any (fun g => e.effect g == .supports) then .mixed else .adverse
    else if (aims r).any (fun g => e.effect g == .supports) then .partialSupport else .neutral
  | _, _ => .pending

/-- 对每一项目的均有支持证据，且明列的背景已核对，才归入全面支持。 -/
def aligned (r : Rule) (e : Evidence) : Prop :=
  background r.basis e.basis = .yes ∧ background r.locality e.locality = .yes ∧
  ∀ g ∈ aims r, e.effect g = .supports

theorem allSupported_iff (r : Rule) (e : Evidence) :
    review r e = .allSupported ↔ aligned r e := by
  have ha : supportsAll r e = true ↔ ∀ g ∈ aims r, e.effect g = .supports := by
    simp [supportsAll]
  unfold review aligned
  cases background r.basis e.basis <;> cases background r.locality e.locality <;> simp
  rw [← ha]
  cases supportsAll r e
  all_goals repeat' first | split | simp

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, .yes, fun _ => .supports⟩
  let one := fun a b => review r {good with effect := fun g => if g = r.first then a else b}
  [review r good, one .neutral .supports, one .supports .neutral, one .neutral .neutral,
   one .conflicts .supports, one .supports .conflicts, one .conflicts .neutral,
   one .unknown .supports, one .supports .unknown, one .unknown .conflicts,
   review r {good with basis := .no}, review r {good with basis := .unknown},
   review r {good with locality := .no}, review r {good with locality := .unknown}]

end LocalLaw.StatedAims

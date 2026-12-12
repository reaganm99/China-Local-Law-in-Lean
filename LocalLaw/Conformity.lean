import LocalLaw.Standards

namespace LocalLaw.Conformity
open LocalLaw.Conditional (Fact)

inductive Relation where
  | observe | matchRule | principle | applyRule | basedOn | consider
  deriving DecidableEq

structure Rule where
  scope : String
  region : Option String
  relation : Relation
  basis : String
  first : String
  more : List String
  task : Option String

/-- 范围包括主体、地域、事项、适用版本与例外。单列行政区域时还要核对地域事实。identified 核对引用的完整要求或事实依据。
    conforms 区分遵守、符合、遵循原则、依规办理、根据、结合等关系，
    按每项的完整含义取证。另列动作时还要独立核实是否履行。 -/
structure Record where
  applies : Fact
  within : String → Fact
  identified : String → Fact
  conforms : Relation → String → Fact
  performed : String → Fact

abbrev Evidence := Rule → Record

def actions (r : Rule) (x : Record) : List Fact :=
  (r.first :: r.more).map (x.conforms r.relation) ++ r.task.toList.map x.performed

def applicable (r : Rule) (x : Record) : Fact :=
  match r.region with
  | none => x.applies
  | some region =>
    match x.applies, x.within region with
    | .no, _ | _, .no => .no
    | .yes, .yes => .yes
    | _, _ => .unknown

def review (r : Rule) (e : Evidence) : Standards.Result :=
  let x := e r
  match applicable r x, x.identified r.basis with
  | .no, _ => .outside
  | .yes, .yes => Standards.assess (actions r x)
  | _, _ => .pending

def gap (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  applicable r x = .yes ∧ x.identified r.basis = .yes ∧
    ((∃ c ∈ r.first :: r.more, x.conforms r.relation c = .no) ∨
     (∃ t ∈ r.task.toList, x.performed t = .no))

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .unmet ↔ gap r e := by
  cases a : applicable r (e r) <;> cases b : (e r).identified r.basis <;>
    simp only [review, gap, a, b, Standards.negative, actions, List.mem_append, List.mem_map] <;> simp

def tests (r : Rule) : List Standards.Result :=
  let f := fun s i a t => review r (fun _ => ⟨s, fun _ => .yes, fun _ => i, fun _ _ => a, fun _ => t⟩)
  let only := fun k => review r (fun _ =>
    ⟨.yes, fun _ => .yes, fun _ => .yes, fun m _ => if m == k then .yes else .unknown, fun _ => .yes⟩)
  [only .observe, only .matchRule, only .principle, only .applyRule, only .basedOn, only .consider,
   f .yes .yes .no .yes, f .yes .yes .yes .no, f .yes .yes .unknown .yes,
   f .yes .unknown .no .yes, f .no .yes .yes .yes, f .unknown .yes .yes .yes,
   review r (fun _ => ⟨.yes, fun _ => .no, fun _ => .yes, fun _ _ => .yes, fun _ => .yes⟩)]

example : review ⟨"事项", none, .principle, "公开、公平的原则", "公开", ["公平"], none⟩
    (fun _ => ⟨.yes, fun _ => .yes, fun _ => .yes, fun _ s => if s == "公平" then .no else .yes,
      fun _ => .yes⟩) = .unmet := rfl

end LocalLaw.Conformity

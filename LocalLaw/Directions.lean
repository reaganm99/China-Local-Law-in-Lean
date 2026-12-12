import LocalLaw.Conditional

namespace LocalLaw.Directions
open LocalLaw.Conditional (Fact)

inductive Wording where
  | encourage | support | both

inductive Claim where
  | encouraged | supported | both | mandatory | automaticGrant

structure Rule where
  wording : Wording
  lead : String
  qualification : Option String
  matter : String

/-- 只问原文有无对应表述。单独的鼓励或支持不推出必须实施或自动取得补助。 -/
def mentions : Wording → Claim → Bool
  | .encourage, .encouraged | .support, .supported => true
  | .both, .encouraged | .both, .supported | .both, .both => true
  | _, _ => false

/-- 对一个具体事项核实主体、地域、适用条件和例外，以及事项是否与完整原文相符。
    首部另列资格短语时，单独核实该项资格。 -/
structure Record where
  scope : Fact
  matchesMatter : Fact
  qualifies : String → Fact

abbrev Evidence := Rule → Record

def qualificationMet (r : Rule) (e : Evidence) : Fact :=
  match r.qualification with
  | none => .yes
  | some q => (e r).qualifies q

inductive Result where
  | notStated | outside | pending | matchesText
  deriving DecidableEq

def review (r : Rule) (e : Evidence) (c : Claim) : Result :=
  if mentions r.wording c then
    match (e r).scope, (e r).matchesMatter, qualificationMet r e with
    | .no, _, _ | _, .no, _ | _, _, .no => .outside
    | .yes, .yes, .yes => .matchesText
    | _, _, _ => .pending
  else .notStated

def applies (r : Rule) (e : Evidence) (c : Claim) : Prop :=
  mentions r.wording c = true ∧ (e r).scope = .yes ∧
    (e r).matchesMatter = .yes ∧ qualificationMet r e = .yes

theorem matches_iff (r : Rule) (e : Evidence) (c : Claim) :
    review r e c = .matchesText ↔ applies r e c := by
  cases w : mentions r.wording c <;> cases s : (e r).scope <;>
    cases m : (e r).matchesMatter <;> cases q : qualificationMet r e <;>
    simp [review, applies, w, s, m, q]

def sample (r : Rule) (c : Claim) (s m q : Fact) : Result :=
  review r (fun _ => ⟨s, m, fun _ => q⟩) c

def tests (r : Rule) (c : Claim) : List Result :=
  let yes := fun t => sample r t .yes .yes .yes
  [yes .encouraged, yes .supported, yes .both, yes .mandatory, yes .automaticGrant,
   sample r c .yes .yes .no, sample r c .yes .yes .unknown,
   sample r c .unknown .yes .yes, sample r c .yes .unknown .yes,
   sample r c .no .yes .yes, sample r c .yes .no .yes]

theorem no_automatic_grant (r : Rule) (e : Evidence) :
    review r e .automaticGrant = .notStated := by
  cases w : r.wording <;> simp [review, w, mentions]

end LocalLaw.Directions

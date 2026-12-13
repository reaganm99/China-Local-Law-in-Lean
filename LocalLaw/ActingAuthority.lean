import Std

namespace LocalLaw.ActingAuthority

inductive Route where
  | listed
  | either (other : String)
  | joined (partner : String)

structure Rule where
  context : String
  actor : String
  route : Route
  act : String

/-- 只比对同一事项的材料。对每一个候选主体都分别查其权限和实际办理记录。
    会同的第二方查的是参与该事项的记录，不要求第二方独自办结。 -/
structure Evidence where
  inScope : String → Bool
  sameMatter : Bool
  qualified : String → Bool
  handled : String → String → Bool
  participated : String → String → Bool
  coordinated : Bool

def acts (r : Rule) (e : Evidence) (who : String) : Bool :=
  e.qualified who && e.handled who r.act

def participants (r : Rule) (e : Evidence) : Bool :=
  match r.route with
  | .listed => acts r e r.actor
  | .either other => acts r e r.actor || acts r e other
  | .joined partner => acts r e r.actor && e.qualified partner &&
      e.participated partner r.act && e.coordinated

def recorded (r : Rule) (e : Evidence) : Bool :=
  e.inScope r.context && e.sameMatter && participants r e

def required (r : Rule) (e : Evidence) : Prop :=
  let done := fun who => e.qualified who = true ∧ e.handled who r.act = true
  match r.route with
  | .listed => done r.actor
  | .either other => done r.actor ∨ done other
  | .joined partner => done r.actor ∧ e.qualified partner = true ∧
      e.participated partner r.act = true ∧ e.coordinated = true

theorem recorded_iff (r : Rule) (e : Evidence) :
    recorded r e = true ↔ e.inScope r.context = true ∧ e.sameMatter = true ∧ required r e := by
  cases h : r.route <;> simp [recorded, participants, acts, required, h, and_assoc]

def tests (r : Rule) : List Bool :=
  let yes := fun (_ _ : String) => true
  let no := fun (_ _ : String) => false
  let e : Evidence := ⟨fun _ => true, true, fun _ => true, yes, yes, true⟩
  let first := fun s => s == r.actor
  let other := fun s => s != r.actor
  let t := fun q a => recorded r {e with qualified := q, handled := fun s _ => a s}
  [recorded r e, recorded r {e with inScope := fun _ => false},
   recorded r {e with sameMatter := false}, recorded r {e with handled := no},
   recorded r {e with qualified := fun _ => false}, t first other, t other first,
   t first first, t other other, t (fun _ => true) first,
   recorded r {e with participated := no}, recorded r {e with coordinated := false}]

end LocalLaw.ActingAuthority

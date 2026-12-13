import LocalLaw.Conditional

namespace LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | option

structure Rule where
  passage : String
  mode : Mode
  left : String
  right : String

/-- 两侧是定位片段。补全共用成分，核对适用的分支和完整行为之后才填入对应结果。
    例如“制定或者实施歧视性政策”的左侧也要核实对象为歧视性政策。 -/
structure Evidence where
  scope : String → Fact
  sameMatter : Fact
  sharedTermsChecked : Fact
  branch : String → Fact

inductive Finding where
  | outside | unrelated | pending | dutyBranch | dutyGap | prohibitedAct
  | noProhibitedAct | optionUsed | optionUnused
  deriving DecidableEq

def anyBranch (a b : Fact) : Fact :=
  match a, b with
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

def matched : Mode → Finding
  | .duty => .dutyBranch
  | .ban => .prohibitedAct
  | .option => .optionUsed

def neither : Mode → Finding
  | .duty => .dutyGap
  | .ban => .noProhibitedAct
  | .option => .optionUnused

def review (r : Rule) (e : Evidence) : Finding :=
  match e.scope r.passage, e.sameMatter, e.sharedTermsChecked with
  | .no, _, _ => .outside
  | .yes, .no, _ => .unrelated
  | .yes, .yes, .yes =>
    match anyBranch (e.branch r.left) (e.branch r.right) with
    | .yes => matched r.mode
    | .no => neither r.mode
    | .unknown => .pending
  | _, _, _ => .pending

theorem match_iff (r : Rule) (e : Evidence)
    (hs : e.scope r.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review r e = matched r.mode ↔ e.branch r.left = .yes ∨ e.branch r.right = .yes := by
  cases ha : e.branch r.left <;> cases hb : e.branch r.right <;>
    cases hk : r.mode <;> simp [review, hs, hm, ht, ha, hb, hk, anyBranch, matched, neither]

def tests (r : Rule) : List Finding :=
  let build := fun (a b : Fact) => Evidence.mk (fun _ => .yes) .yes .yes
    (fun k => if k == r.left then a else b)
  let e := build .yes .yes
  let t := fun a b => review r (build a b)
  [t .yes .yes, t .yes .no, t .no .yes, t .yes .unknown, t .unknown .yes,
   t .no .no, t .no .unknown, t .unknown .no, t .unknown .unknown,
   review r {e with scope := fun _ => .no}, review r {e with sameMatter := .no},
   review r {e with sharedTermsChecked := .no}, review r {e with sharedTermsChecked := .unknown}]

end LocalLaw.PairedChoices

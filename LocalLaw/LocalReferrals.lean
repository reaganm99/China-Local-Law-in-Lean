import LocalLaw.Conditional

namespace LocalLaw.LocalReferrals
open LocalLaw.Conditional (Fact)

inductive Mode where
  | direct | reference | gap
  deriving DecidableEq

structure Rule where
  matter : String
  basis : String
  action : String
  mode : Mode

/-- 核对转引所指的事项与文件版本。补充适用须另核本地没有相应规定。
    参照分支还须独立确认具体可比性。具体事实与文件效力不在此判定。 -/
structure Evidence where
  sameVersion : Bool
  inScope : String → Fact
  identified : String → Fact
  fits : String → String → Fact
  localGap : Fact
  comparable : Fact
  performed : String → String → Fact

def condition (m : Mode) (e : Evidence) : Bool :=
  match m with
  | .direct => true
  | .reference => e.comparable == .yes
  | .gap => e.localGap == .yes

def documented (r : Rule) (e : Evidence) : Bool :=
  e.sameVersion && e.inScope r.matter == .yes && e.identified r.basis == .yes &&
    e.fits r.matter r.basis == .yes && condition r.mode e && e.performed r.basis r.action == .yes

theorem documented_iff (r : Rule) (e : Evidence) :
    documented r e = true ↔ e.sameVersion = true ∧ e.inScope r.matter = .yes ∧
      e.identified r.basis = .yes ∧ e.fits r.matter r.basis = .yes ∧
      condition r.mode e = true ∧ e.performed r.basis r.action = .yes := by
  simp [documented,and_assoc]

theorem gap_needed (r : Rule) (e : Evidence) (h : r.mode = .gap)
    (h' : documented r e = true) : e.localGap = .yes := by
  simpa [condition,h] using ((documented_iff r e).mp h').2.2.2.2.1

def tests (r : Rule) : List Bool :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,fun _ _ => .yes,.yes,.yes,fun _ _ => .yes⟩
  [documented r e, documented r {e with sameVersion := false},
   documented r {e with inScope := fun _ => .no}, documented r {e with identified := fun _ => .unknown},
   documented r {e with fits := fun _ _ => .no}, documented r {e with performed := fun _ _ => .no},
   documented r {e with performed := fun _ _ => .unknown}, documented r {e with localGap := .no},
   documented r {e with localGap := .unknown}, documented r {e with comparable := .no},
   documented r {e with comparable := .unknown}]

end LocalLaw.LocalReferrals

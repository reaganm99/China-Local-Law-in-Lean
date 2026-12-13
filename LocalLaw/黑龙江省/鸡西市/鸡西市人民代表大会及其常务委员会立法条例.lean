import Std

/- 《鸡西市人民代表大会及其常务委员会立法条例》
鸡西市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市人民代表大会及其常务委员会立法条例»

/- 原文
第七条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
-/

/- 协同制定地方性法规。协同制定基于区域协调发展需要，协同方为有关设区的市人大及其常委会，实施区域须为本行政区域或有关区域。 -/
inductive ImplementationArea where
  | local | related | other
  deriving DecidableEq

def coordinatedEnactment (coordinationNeeded eligiblePartner : Bool)
    (area : ImplementationArea) : Prop :=
  coordinationNeeded = true ∧ eligiblePartner = true ∧
    (area = .local ∨ area = .related)

theorem coordinatedEnactmentRestrictsImplementationArea (need partner : Bool) :
    ¬ coordinatedEnactment need partner .other := by
  intro h
  rcases h.2.2 with h | h <;> contradiction

example : coordinatedEnactment true true .related := by
  unfold coordinatedEnactment
  decide
example : ¬ coordinatedEnactment true false .local := by
  unfold coordinatedEnactment
  decide

/- 原文
第六十七条　交付市人民代表大会或者常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。
-/

/- 未获通过的法规案重新提出。法规案经全体会议表决未获通过，提案人认为必须制定时，可以按规定程序重新提出。 -/
def mayResubmit (failedPlenaryVote deemedNecessary followsProcedure : Bool) : Prop :=
  failedPlenaryVote = true ∧ deemedNecessary = true ∧ followsProcedure = true

theorem resubmissionRequiresPrescribedProcedure (failed necessary procedure : Bool)
    (h : mayResubmit failed necessary procedure) : procedure = true :=
  h.2.2

example : mayResubmit true true true := by
  unfold mayResubmit
  decide
example : ¬ mayResubmit true false true := by
  unfold mayResubmit
  decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市人民代表大会及其常务委员会立法条例»

import Std

/- 《丹东市人民代表大会及其常务委员会立法条例》
丹东市人民代表大会 · 索引公布日 2024-08-12，施行日 2024-08-12
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市人民代表大会及其常务委员会立法条例»

/- 原文
第二十七条　常务委员会决定提请市人民代表大会审议的地方性法规案，一般在会议举行的二十日前将法规草案及有关资料发给市人民代表大会代表，并可以适时组织代表研读讨论，征求代表的意见。
-/

/- 提请审议条款的通常送达程序。草案和有关资料通常应在会议二十日前发给代表 -/
def ordinaryDispatch (daysBefore : Nat) (draft materials : Bool) : Bool :=
  decide (20 ≤ daysBefore) && draft && materials

theorem ordinaryDispatchRequiresTwentyDays (days : Nat) (draft materials : Bool)
    (h : ordinaryDispatch days draft materials = true) : 20 ≤ days := by
  simp [ordinaryDispatch, Bool.and_eq_true] at h
  exact h.1.1

example : ordinaryDispatch 20 true true = true := by decide
example : ordinaryDispatch 19 true true = false := by decide
example : ordinaryDispatch 20 true false = false := by decide

/- 原文
第六十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 表决未通过后的重新提出与审议机关。提案人认为必须制定且依程序重提时可重提，代表大会未通过的案须提请代表大会审议决定 -/
inductive PriorVote where
  | assemblyRejected | committeeRejected | other
  deriving DecidableEq

inductive ReintroductionRoute where
  | submitToAssembly | agendaDecision
  deriving DecidableEq

def reintroductionRoute (vote : PriorVote) (necessary procedureFollowed : Bool) :
    Option ReintroductionRoute :=
  if necessary && procedureFollowed then
    match vote with
    | .assemblyRejected => some .submitToAssembly
    | .committeeRejected => some .agendaDecision
    | .other => none
  else none

theorem assemblyReintroductionRoute (necessary procedureFollowed : Bool)
    (h : (necessary && procedureFollowed) = true) :
    reintroductionRoute .assemblyRejected necessary procedureFollowed = some .submitToAssembly := by
  simpa [reintroductionRoute, Bool.and_eq_true] using h

example : reintroductionRoute .committeeRejected true true = some .agendaDecision := by decide
example : reintroductionRoute .assemblyRejected true false = none := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市人民代表大会及其常务委员会立法条例»

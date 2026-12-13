import Std

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-07-30，施行日 2019-07-30
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省道路交通安全违法行为罚款执行标准规定»

/- 原文
第十一条　行人违反交通管制规定强行通行，不听劝阻的，处200元罚款。
-/

/- 仅涉及行人的该项罚款，行为事实和管制规定另核。行人违反交通管制规定强行通行且不听劝阻时，本项规定罚款二百元。 -/
def pedestrianFine (pedestrian contravention forcedPass ignoredAdvice : Bool) : Option Nat :=
  if pedestrian && contravention && forcedPass && ignoredAdvice then some 200 else none

theorem bothRequired (a b c d : Bool) (h : pedestrianFine a b c d = some 200) :
    c = true ∧ d = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [pedestrianFine]

example : pedestrianFine true true true true = some 200 := rfl
example : pedestrianFine true true true false = none := rfl
example : pedestrianFine true true false true = none := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省道路交通安全违法行为罚款执行标准规定»

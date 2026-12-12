import Std

/- 《江苏省各级人民代表大会选举实施细则》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
-/

namespace LocalLaw.«江苏省».«本级».«江苏省各级人民代表大会选举实施细则»

/- 原文
第十九条　设区的市和县级人民代表大会应选上一级人民代表大会代表的名额，由根据人口数计算确定的名额数、相同的地区基本名额数和其他应选名额数构成。根据人口数计算确定的名额数原则上不低于代表名额总数的三分之二，相同的地区基本名额数一般占代表名额总数的百分之十至十五，其他应选名额数原则上不超过代表名额总数的百分之二十。
县、乡两级人民代表大会代表名额按人口数分配。
-/

/- 设区的市和县级人大应选上一级人大代表的名额构成。名额分为按人口计算、地区基本和其他三类，并规定原则上适用的比例。 -/
def StandardSeatAllocation (total population regional other : Nat) : Prop :=
  0 < total ∧ population + regional + other = total ∧
  2 * total ≤ 3 * population ∧ 10 * total ≤ 100 * regional ∧
  100 * regional ≤ 15 * total ∧ 100 * other ≤ 20 * total

theorem standardSeatAllocation : StandardSeatAllocation 60 42 6 12 := by
  unfold StandardSeatAllocation
  decide

example : ¬ StandardSeatAllocation 60 41 6 13 := by
  unfold StandardSeatAllocation
  decide

example : ¬ StandardSeatAllocation 60 44 5 11 := by
  unfold StandardSeatAllocation
  decide

/- 原文
第五十二条　各级人民代表大会代表的选举，一律采取无记名投票的方法。选举人对于代表候选人可以投赞成票，可以投反对票，也可以投弃权票；表示反对的，可以另选他人。
选民或者代表如果是文盲或者因残疾不能写选票的，可以委托除代表候选人之外的他所信任的人代写，代写人应当按照委托人的意愿代写。
-/

/- 选民或者代表委托代写选票。文盲或者因残疾不能写选票的人可以委托信任的非候选人代写。 -/
def CanDelegateBallotWriting (illiterate unableDueToDisability trusted candidate : Bool) :
    Bool :=
  (illiterate || unableDueToDisability) && trusted && !candidate

theorem candidateCannotWriteBallot (illiterate : Bool) :
    CanDelegateBallotWriting illiterate true true true = false := by
  cases illiterate <;> decide

example : CanDelegateBallotWriting true false true false = true := by decide
example : CanDelegateBallotWriting false false true false = false := by decide
example : CanDelegateBallotWriting false true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省各级人民代表大会选举实施细则»

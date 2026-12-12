import Std

/- 《无锡市企业工资集体协商条例》
无锡市人民代表大会常务委员会 · 索引公布日 2011-03-24，施行日 2011-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市企业工资集体协商条例»

/- 原文
第八条　实行计件工资制的企业，应当协商劳动定额。协商确定的劳动定额标准，应当使本企业同岗位百分之九十以上的职工在法定工作时间内能够完成。
-/

/- 计件工资制的劳动定额达标比例。同岗位职工中能在法定工作时间内完成定额的人数须达到百分之九十以上 -/
def quotaCompletionMeetsThreshold (total completing : Nat) : Prop :=
  0 < total ∧ completing ≤ total ∧ 9 * total ≤ 10 * completing

theorem quotaAllowsExactlyNinetyPercent (total completing : Nat)
    (nonempty : 0 < total) (exactly : 9 * total = 10 * completing) :
    quotaCompletionMeetsThreshold total completing := by
  unfold quotaCompletionMeetsThreshold
  omega

example : quotaCompletionMeetsThreshold 10 9 := by unfold quotaCompletionMeetsThreshold; decide
example : ¬ quotaCompletionMeetsThreshold 10 8 := by unfold quotaCompletionMeetsThreshold; decide

/- 原文
第十五条　职工方和企业方可以聘请本企业以外的有关专业人员作为本方的顾问列席协商会议，但聘请人数不得超过本方协商代表的三分之一。
-/

/- 各方顾问聘请人数上限。聘请本企业以外有关专业人员列席协商时，人数不得超过本方协商代表人数的三分之一 -/
def advisersWithinLimit (representatives advisers : Nat) : Prop :=
  3 * advisers ≤ representatives

theorem advisersAtLimit (advisers : Nat) :
    advisersWithinLimit (3 * advisers) advisers ∧
      ¬ advisersWithinLimit (3 * advisers) (advisers + 1) := by
  unfold advisersWithinLimit
  omega

example : advisersWithinLimit 8 2 := by unfold advisersWithinLimit; decide
example : ¬ advisersWithinLimit 8 3 := by unfold advisersWithinLimit; decide

end LocalLaw.«江苏省».«无锡市».«无锡市企业工资集体协商条例»

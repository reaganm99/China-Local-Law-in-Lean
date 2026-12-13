import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十九条（节选）　两年内再次出国(境)的，可以不重复开展行前教育。
分项核对（行前教育免于重复）
-/
-- 仅译本条所列团组与人员已接受行前教育且两年内再次出国境时可以不重复的情形，日期由外部核定。
def appliesTo_1f71c0aa5ab6_19 (coveredGroup priorEducation travelsAgainWithinTwoYears : Bool) : Bool :=
  coveredGroup && (priorEducation && travelsAgainWithinTwoYears)
theorem rule_1f71c0aa5ab6_19 (coveredGroup priorEducation travelsAgainWithinTwoYears : Bool) :
    appliesTo_1f71c0aa5ab6_19 coveredGroup priorEducation travelsAgainWithinTwoYears = true ↔ coveredGroup = true ∧ (priorEducation = true ∧ travelsAgainWithinTwoYears = true) := by
  simp [appliesTo_1f71c0aa5ab6_19]
example : appliesTo_1f71c0aa5ab6_19 true true true = true := by decide
example : appliesTo_1f71c0aa5ab6_19 true true false = false := by decide
example : appliesTo_1f71c0aa5ab6_19 true false true = false := by decide
example : appliesTo_1f71c0aa5ab6_19 true false false = false := by decide
example : appliesTo_1f71c0aa5ab6_19 false true true = false := by decide
example : appliesTo_1f71c0aa5ab6_19 false true false = false := by decide

end LocalLaw.Supplement

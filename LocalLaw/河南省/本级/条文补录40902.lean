import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十五条（节选）　家庭成员、亲属之间娱乐中带有少量财物输赢的活动，不以赌博追究。
亲属娱乐活动不以赌博追究
-/
-- 少量财物输赢由外部认定。
def appliesTo_0c0869e07a9b_25 (familyMembers relatives entertainment smallStake : Bool) : Bool :=
  (familyMembers || relatives) && entertainment && smallStake
theorem rule_0c0869e07a9b_25 : appliesTo_0c0869e07a9b_25 false true true true = true ∧ appliesTo_0c0869e07a9b_25 false false true true = false := by decide
example : appliesTo_0c0869e07a9b_25 false true true true = true := by decide
example : appliesTo_0c0869e07a9b_25 true false true true = true := by decide
example : appliesTo_0c0869e07a9b_25 false false true true = false := by decide
example : appliesTo_0c0869e07a9b_25 false true false true = false := by decide
example : appliesTo_0c0869e07a9b_25 false true true false = false := by decide

end LocalLaw.Supplement

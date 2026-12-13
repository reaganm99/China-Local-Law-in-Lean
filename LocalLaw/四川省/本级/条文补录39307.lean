import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十一条（节选）　除确有必要的情形以外，志愿服务活动的组织者和志愿者一般应当避免安排和从事需要承担重大管理责任、经济责任或者具有较大人身伤害风险的服务活动。
志愿服务重大风险的一般回避
-/
-- 仅核对一般应避免安排和从事的活动，确有必要时不适用此分支。
def appliesTo_1daca8618902_31 (organizer volunteer strictlyNecessary majorManagementDuty economicLiability higherInjuryRisk : Bool) : Bool :=
  (organizer || volunteer) && !strictlyNecessary && (majorManagementDuty || economicLiability || higherInjuryRisk)
theorem rule_1daca8618902_31 : appliesTo_1daca8618902_31 false true false false false true = true ∧ appliesTo_1daca8618902_31 false false false false false true = false := by decide
example : appliesTo_1daca8618902_31 false true false false false true = true := by decide
example : appliesTo_1daca8618902_31 false true false false true false = true := by decide
example : appliesTo_1daca8618902_31 false true false true false false = true := by decide
example : appliesTo_1daca8618902_31 true false false false false true = true := by decide
example : appliesTo_1daca8618902_31 true false false false true false = true := by decide
example : appliesTo_1daca8618902_31 true false false true false false = true := by decide
example : appliesTo_1daca8618902_31 false false false false false true = false := by decide
example : appliesTo_1daca8618902_31 false true true false false true = false := by decide
example : appliesTo_1daca8618902_31 false true false false false false = false := by decide

end LocalLaw.Supplement

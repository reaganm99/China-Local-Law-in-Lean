import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十五条（节选）　发生过火灾的建（构）筑物在继续使用前，应当进行消防安全状况、消防设施、电气的评估、检测，符合消防安全要求的，方可继续使用。
火灾后继续使用的条件
-/
-- 限曾发生火灾的建筑构筑物，评估检测须涵盖原文所列项目。
def appliesTo_0495550ab552_25 (affectedBuilding evaluationDone testingDone fireRequirementsMet : Bool) : Bool :=
  affectedBuilding && evaluationDone && testingDone && fireRequirementsMet
theorem rule_0495550ab552_25 : appliesTo_0495550ab552_25 true true true true = true ∧ appliesTo_0495550ab552_25 false true true true = false := by decide
example : appliesTo_0495550ab552_25 true true true true = true := by decide
example : appliesTo_0495550ab552_25 false true true true = false := by decide
example : appliesTo_0495550ab552_25 true false true true = false := by decide
example : appliesTo_0495550ab552_25 true true false true = false := by decide
example : appliesTo_0495550ab552_25 true true true false = false := by decide

end LocalLaw.Supplement

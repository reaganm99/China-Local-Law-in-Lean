import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四十五条（节选）　省医学科学院相关人员在推进管理创新、基础医学研究、临床应用转化和产业发展等活动中，创新探索，出现失误偏差，未能实现预期目标，但符合下列条件的，应当免除相关责任：（一）符合国家和本省战略方向、发展规划；（二）决策程序符合规定；（三）勤勉尽责、未牟取非法利益；（四）未违反法律、法规规定。
省医学科学院创新免责
-/
-- 限所列人员及创新活动，战略与规划同时核对国家和本省标准，全部条件共同满足。
def appliesTo_724feb0f9d73_45 (eligibleWorkerAndActivity innovationError missedGoal alignedWithStrategiesAndPlans properProcedure diligent illicitGain legalViolation : Bool) : Bool :=
  eligibleWorkerAndActivity && innovationError && missedGoal && alignedWithStrategiesAndPlans && properProcedure && diligent && !illicitGain && !legalViolation
theorem rule_724feb0f9d73_45 : appliesTo_724feb0f9d73_45 true true true true true true false false = true ∧ appliesTo_724feb0f9d73_45 false true true true true true false false = false := by decide
example : appliesTo_724feb0f9d73_45 true true true true true true false false = true := by decide
example : appliesTo_724feb0f9d73_45 false true true true true true false false = false := by decide
example : appliesTo_724feb0f9d73_45 true false true true true true false false = false := by decide
example : appliesTo_724feb0f9d73_45 true true false true true true false false = false := by decide
example : appliesTo_724feb0f9d73_45 true true true false true true false false = false := by decide
example : appliesTo_724feb0f9d73_45 true true true true false true false false = false := by decide
example : appliesTo_724feb0f9d73_45 true true true true true false false false = false := by decide
example : appliesTo_724feb0f9d73_45 true true true true true true true false = false := by decide
example : appliesTo_724feb0f9d73_45 true true true true true true false true = false := by decide

end LocalLaw.Supplement

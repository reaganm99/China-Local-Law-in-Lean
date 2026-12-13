import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十八条（节选）　技术合同登记人员须经省技术市场主管部门或者由其委托的地、市技术市场主管部门培训，方可进行技术合同登记工作。
技术合同登记培训来源
-/
-- 省级主管部门培训或其委托的地市主管部门培训，仅判定培训要件。
def appliesTo_6dd7ebcc7278_28 (registrationStaff provincialTraining localTraining provincialDelegation : Bool) : Bool :=
  registrationStaff && (provincialTraining || (localTraining && provincialDelegation))
theorem rule_6dd7ebcc7278_28 : appliesTo_6dd7ebcc7278_28 true false true true = true ∧ appliesTo_6dd7ebcc7278_28 false true false false = false := by decide
example : appliesTo_6dd7ebcc7278_28 true false true true = true := by decide
example : appliesTo_6dd7ebcc7278_28 true true false false = true := by decide
example : appliesTo_6dd7ebcc7278_28 false true false false = false := by decide
example : appliesTo_6dd7ebcc7278_28 true false false false = false := by decide
example : appliesTo_6dd7ebcc7278_28 true false false true = false := by decide
example : appliesTo_6dd7ebcc7278_28 true false true false = false := by decide

end LocalLaw.Supplement

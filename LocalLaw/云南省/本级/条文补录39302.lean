import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二十条（节选）　经济困难的标准，以省人民政府或者省人民政府授权的部门认定低收入人口的标准确定，并根据本省经济发展状况和法律援助工作需要实行动态调整。
经济困难标准的认定主体
-/
-- 限省政府或其授权部门认定低收入人口的标准，动态调整另核。
def appliesTo_88ed7bdd31cf_20 (lowIncomeCriterion provincialGovernment authorizedDepartment : Bool) : Bool :=
  lowIncomeCriterion && (provincialGovernment || authorizedDepartment)
theorem rule_88ed7bdd31cf_20 : appliesTo_88ed7bdd31cf_20 true false true = true ∧ appliesTo_88ed7bdd31cf_20 false false true = false := by decide
example : appliesTo_88ed7bdd31cf_20 true false true = true := by decide
example : appliesTo_88ed7bdd31cf_20 true true false = true := by decide
example : appliesTo_88ed7bdd31cf_20 false false true = false := by decide
example : appliesTo_88ed7bdd31cf_20 true false false = false := by decide

end LocalLaw.Supplement

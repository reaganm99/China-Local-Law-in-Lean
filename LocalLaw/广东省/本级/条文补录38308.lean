import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十八条（节选）　野外环境自然生长繁殖的陆生脊椎野生动物，或者其他存在危害公共卫生安全、生态安全、公共秩序风险的野生动物，不得作为宠物饲养。
宠物饲养禁令适用范围
-/
-- 限原文野生动物，其他野生动物的法定风险独立认定。
def appliesTo_325032f06bc0_18 (petKeeping terrestrialVertebrate wildBorn otherAtRiskWildlife : Bool) : Bool :=
  petKeeping && ((terrestrialVertebrate && wildBorn) || otherAtRiskWildlife)
theorem rule_325032f06bc0_18 : appliesTo_325032f06bc0_18 true false false true = true ∧ appliesTo_325032f06bc0_18 false false false true = false := by decide
example : appliesTo_325032f06bc0_18 true false false true = true := by decide
example : appliesTo_325032f06bc0_18 true true true false = true := by decide
example : appliesTo_325032f06bc0_18 false false false true = false := by decide
example : appliesTo_325032f06bc0_18 true false true false = false := by decide
example : appliesTo_325032f06bc0_18 true true false false = false := by decide
example : appliesTo_325032f06bc0_18 true false false false = false := by decide

end LocalLaw.Supplement

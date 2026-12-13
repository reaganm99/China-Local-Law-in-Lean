import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十二条（节选）　在划定的地质灾害危险区内，除实施地质灾害防治工程外，禁止爆破、削坡、进行工程建设和下列可能引发、加剧地质灾害的行为：(一)在崩塌、滑坡前缘坡脚采石、取土、挖沙或者在后缘堆放渣土；
地质灾害危险区内建设和削坡限制
-/
-- 在划定地质灾害危险区内，只核对削坡和工程建设，明示排除实施地质灾害防治工程。
def appliesTo_370b732889c7_22 (designatedDangerZone hazardMitigationProject slopeCutting construction : Bool) : Bool :=
  designatedDangerZone && !hazardMitigationProject && (slopeCutting || construction)
theorem rule_370b732889c7_22 : appliesTo_370b732889c7_22 true false false true = true ∧ appliesTo_370b732889c7_22 false false false true = false := by decide
example : appliesTo_370b732889c7_22 true false false true = true := by decide
example : appliesTo_370b732889c7_22 true false true false = true := by decide
example : appliesTo_370b732889c7_22 false false false true = false := by decide
example : appliesTo_370b732889c7_22 true true false true = false := by decide
example : appliesTo_370b732889c7_22 true false false false = false := by decide

end LocalLaw.Supplement

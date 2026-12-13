import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十二条（节选）　建设单位应当按照人民防空警报建设规划要求，
分项核对（规划义务）
-/
-- 仅核对本条所列项目建设单位未遵循所引规划要求的情形，项目范围和规划执行情况由外部核实。
def appliesTo_1ad0fbf75278_22 (coveredProject developer compliesWithPlan : Bool) : Bool :=
  coveredProject && (developer && !compliesWithPlan)
theorem rule_1ad0fbf75278_22 (coveredProject developer compliesWithPlan : Bool) :
    appliesTo_1ad0fbf75278_22 coveredProject developer compliesWithPlan = true ↔ coveredProject = true ∧ (developer = true ∧ compliesWithPlan = false) := by
  simp [appliesTo_1ad0fbf75278_22]
example : appliesTo_1ad0fbf75278_22 true true false = true := by decide
example : appliesTo_1ad0fbf75278_22 true true true = false := by decide
example : appliesTo_1ad0fbf75278_22 true false true = false := by decide
example : appliesTo_1ad0fbf75278_22 true false false = false := by decide
example : appliesTo_1ad0fbf75278_22 false true true = false := by decide
example : appliesTo_1ad0fbf75278_22 false true false = false := by decide

end LocalLaw.Supplement

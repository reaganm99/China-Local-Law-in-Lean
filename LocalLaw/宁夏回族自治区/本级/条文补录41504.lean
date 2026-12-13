import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十五条（节选）　计划、规划、建设部门在审查批准城市民用建筑项目时，由人民防空主管部门对结合民用建筑修建防空地下室的部分进行审查；未经人民防空主管部门审查通过的，规划建设部门不得颁发建筑工程规划许可证。
规划许可证颁发的限制
-/
-- 限条文所称城市民用建筑审批情形，未经主管部门审查通过时不得颁证。
def appliesTo_9d7d8f4f1e0e_15 (coveredCivilBuilding requiresBasement reviewPassed : Bool) : Bool :=
  coveredCivilBuilding && requiresBasement && !reviewPassed
theorem rule_9d7d8f4f1e0e_15 : appliesTo_9d7d8f4f1e0e_15 true true false = true ∧ appliesTo_9d7d8f4f1e0e_15 false true false = false := by decide
example : appliesTo_9d7d8f4f1e0e_15 true true false = true := by decide
example : appliesTo_9d7d8f4f1e0e_15 false true false = false := by decide
example : appliesTo_9d7d8f4f1e0e_15 true false false = false := by decide
example : appliesTo_9d7d8f4f1e0e_15 true true true = false := by decide

end LocalLaw.Supplement

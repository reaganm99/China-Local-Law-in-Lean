import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第十五条（节选）　凡学校领导和负责管理人员由于玩忽职守，致使学校校园、校舍受到损失者，视其情节轻重，追究其行政或刑事责任。
学校资产损失追责条件
-/
-- 仅核对因玩忽职守导致损失的追责条件，不选择责任种类。
def appliesTo_de1b0fa35d92_15 (schoolLeader responsibleManager neglect causedCampusOrBuildingLoss : Bool) : Bool :=
  (schoolLeader || responsibleManager) && neglect && causedCampusOrBuildingLoss
theorem rule_de1b0fa35d92_15 : appliesTo_de1b0fa35d92_15 false true true true = true ∧ appliesTo_de1b0fa35d92_15 false false true true = false := by decide
example : appliesTo_de1b0fa35d92_15 false true true true = true := by decide
example : appliesTo_de1b0fa35d92_15 true false true true = true := by decide
example : appliesTo_de1b0fa35d92_15 false false true true = false := by decide
example : appliesTo_de1b0fa35d92_15 false true false true = false := by decide
example : appliesTo_de1b0fa35d92_15 false true true false = false := by decide

end LocalLaw.Supplement

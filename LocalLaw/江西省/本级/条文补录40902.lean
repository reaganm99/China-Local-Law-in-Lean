import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十七条（节选）　在建设工程规划许可证中规定应当予以拆除的原有建筑物、构筑物和临时搭建的工程，建设单位或者个人应当在建设工程规划条件核实前予以拆除并清理场地。
规划核实前的清理要求
-/
-- 限建设工程规划许可要求拆除的原建筑构筑物及临时工程。
def appliesTo_e1b3cf9d3cad_57 (permitSpecifiesRemoval coveredStructure demolished siteCleared beforeVerification : Bool) : Bool :=
  permitSpecifiesRemoval && coveredStructure && demolished && siteCleared && beforeVerification
theorem rule_e1b3cf9d3cad_57 : appliesTo_e1b3cf9d3cad_57 true true true true true = true ∧ appliesTo_e1b3cf9d3cad_57 false true true true true = false := by decide
example : appliesTo_e1b3cf9d3cad_57 true true true true true = true := by decide
example : appliesTo_e1b3cf9d3cad_57 false true true true true = false := by decide
example : appliesTo_e1b3cf9d3cad_57 true false true true true = false := by decide
example : appliesTo_e1b3cf9d3cad_57 true true false true true = false := by decide
example : appliesTo_e1b3cf9d3cad_57 true true true false true = false := by decide
example : appliesTo_e1b3cf9d3cad_57 true true true true false = false := by decide

end LocalLaw.Supplement

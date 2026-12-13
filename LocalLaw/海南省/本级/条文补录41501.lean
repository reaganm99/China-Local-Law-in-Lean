import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十条（节选）　原农村集体经济组织中部分成员和土地并入国有农场，未并入场的原农村集体经济组织的土地，属于未并入场农民目前所在的农村集体经济组织的农民集体所有。
部分并入农场后的土地归属
-/
-- 限原集体部分成员和土地并入国有农场后的未并土地，核对未并农民目前所在组织的农民集体归属。
def appliesTo_21ef2179a007_10 (partialMerger landNotMerged collectiveOfRemainingFarmers : Bool) : Bool :=
  partialMerger && landNotMerged && collectiveOfRemainingFarmers
theorem rule_21ef2179a007_10 : appliesTo_21ef2179a007_10 true true true = true ∧ appliesTo_21ef2179a007_10 false true true = false := by decide
example : appliesTo_21ef2179a007_10 true true true = true := by decide
example : appliesTo_21ef2179a007_10 false true true = false := by decide
example : appliesTo_21ef2179a007_10 true false true = false := by decide
example : appliesTo_21ef2179a007_10 true true false = false := by decide

end LocalLaw.Supplement

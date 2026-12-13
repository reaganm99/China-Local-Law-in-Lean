import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第三十二条（节选）　国家和自治区在农村牧区贫困地区安排的公益性建设项目，取消旗县级以下以及国家确定的集中连片特困地区盟市配套资金。
农村牧区公益建设项目配套取消
-/
-- 盟市一支须属于国家确定的集中连片特困地区，另一支按原文旗县级以下口径给定。
def appliesTo_c79355125bd7_32 (national regional poorRuralPastoralArea publicProject belowBannerCounty designatedContiguousPrefecture : Bool) : Bool :=
  (national || regional) && poorRuralPastoralArea && publicProject && (belowBannerCounty || designatedContiguousPrefecture)
theorem rule_c79355125bd7_32 : appliesTo_c79355125bd7_32 false true true true false true = true ∧ appliesTo_c79355125bd7_32 false false true true false true = false := by decide
example : appliesTo_c79355125bd7_32 false true true true false true = true := by decide
example : appliesTo_c79355125bd7_32 false true true true true false = true := by decide
example : appliesTo_c79355125bd7_32 true false true true false true = true := by decide
example : appliesTo_c79355125bd7_32 true false true true true false = true := by decide
example : appliesTo_c79355125bd7_32 false false true true false true = false := by decide
example : appliesTo_c79355125bd7_32 false true false true false true = false := by decide
example : appliesTo_c79355125bd7_32 false true true false false true = false := by decide
example : appliesTo_c79355125bd7_32 false true true true false false = false := by decide

end LocalLaw.Supplement

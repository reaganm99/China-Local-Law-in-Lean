import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十三条（节选）　禁止将病害高发期或者发生疫情时的养殖用水向自然水域排放。
养殖用水排放的时段限制
-/
-- 两类时段取其一即触发向自然水域排放的禁令。
def appliesTo_cd30c5ab4628_33 (aquacultureWater dischargeIntoNaturalWaters highIncidencePeriod outbreak : Bool) : Bool :=
  aquacultureWater && dischargeIntoNaturalWaters && (highIncidencePeriod || outbreak)
theorem rule_cd30c5ab4628_33 : appliesTo_cd30c5ab4628_33 true true false true = true ∧ appliesTo_cd30c5ab4628_33 false true false true = false := by decide
example : appliesTo_cd30c5ab4628_33 true true false true = true := by decide
example : appliesTo_cd30c5ab4628_33 true true true false = true := by decide
example : appliesTo_cd30c5ab4628_33 false true false true = false := by decide
example : appliesTo_cd30c5ab4628_33 true false false true = false := by decide
example : appliesTo_cd30c5ab4628_33 true true false false = false := by decide

end LocalLaw.Supplement

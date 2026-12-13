import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三十三条（节选）　第二次国内革命战争时期中央苏区县内，具有重要纪念意义、教育意义或者史料价值的重要革命史迹、代表性建筑和文献、实物等，列为中央苏区革命文物予以保护。
中央苏区革命文物认定
-/
-- 限原文时期、地区及文物对象，价值输入均达到原文重要性要求。
def appliesTo_a0463a945a8f_33 (specifiedPeriodAndCounty listedHeritage commemorative educational historical : Bool) : Bool :=
  specifiedPeriodAndCounty && listedHeritage && (commemorative || educational || historical)
theorem rule_a0463a945a8f_33 : appliesTo_a0463a945a8f_33 true true false false true = true ∧ appliesTo_a0463a945a8f_33 false true false false true = false := by decide
example : appliesTo_a0463a945a8f_33 true true false false true = true := by decide
example : appliesTo_a0463a945a8f_33 true true false true false = true := by decide
example : appliesTo_a0463a945a8f_33 true true true false false = true := by decide
example : appliesTo_a0463a945a8f_33 false true false false true = false := by decide
example : appliesTo_a0463a945a8f_33 true false false false true = false := by decide
example : appliesTo_a0463a945a8f_33 true true false false false = false := by decide

end LocalLaw.Supplement

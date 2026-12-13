import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第四十三条（节选）　微咸水丰富的缺水地区，在不影响生态环境安全、不造成土壤盐碱化的前提下，稳妥发展咸淡混灌、咸淡轮灌等微咸水灌溉利用模式，因地制宜推广种植耐盐碱作物品种。
微咸水利用政策的前提
-/
-- 仅核对开展相关政策所列自然与生态条件。
def appliesTo_6a8723e49c97_43 (abundantBrackishWater waterScarcity ecologicalHarm soilSalinization : Bool) : Bool :=
  abundantBrackishWater && waterScarcity && !ecologicalHarm && !soilSalinization
theorem rule_6a8723e49c97_43 : appliesTo_6a8723e49c97_43 true true false false = true ∧ appliesTo_6a8723e49c97_43 false true false false = false := by decide
example : appliesTo_6a8723e49c97_43 true true false false = true := by decide
example : appliesTo_6a8723e49c97_43 false true false false = false := by decide
example : appliesTo_6a8723e49c97_43 true false false false = false := by decide
example : appliesTo_6a8723e49c97_43 true true true false = false := by decide
example : appliesTo_6a8723e49c97_43 true true false true = false := by decide

end LocalLaw.Supplement

import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第二十三条（节选）　禁止销售下列食用农产品：（一）含有国家禁止使用的农药、兽药、化学物质和其他可能危害人体健康物质的；
食用农产品的禁售分支
-/
-- 食用农产品的禁售分支。只处理第一项含国家禁止使用物质的销售，物质类别由外部核实。
def produceSaleBan_fe71c29d6ed8_23 (edibleAgriculturalProduct offeredForSale containsProhibitedSubstance : Bool)  : Bool :=
  edibleAgriculturalProduct && offeredForSale && containsProhibitedSubstance
theorem rule_fe71c29d6ed8_23 : produceSaleBan_fe71c29d6ed8_23 true true true = true ∧ produceSaleBan_fe71c29d6ed8_23 true true false = false := by decide
example : produceSaleBan_fe71c29d6ed8_23 true true true = true := by decide
example : produceSaleBan_fe71c29d6ed8_23 true true false = false := by decide
example : produceSaleBan_fe71c29d6ed8_23 true false true = false := by decide
example : produceSaleBan_fe71c29d6ed8_23 false true true = false := by decide

end LocalLaw.Supplement

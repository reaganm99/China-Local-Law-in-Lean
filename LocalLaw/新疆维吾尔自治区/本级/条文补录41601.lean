import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十条（节选）　坎儿井暗渠地上两侧各三十米内，限制重型机动车辆通行。
坎儿井暗渠重型车辆通行限制
-/
-- 坎儿井暗渠重型车辆通行限制。按地上两侧相应距离厘米数判断，限制并非一律禁止。
def canalTraffic_b4af8d981ad3_20 (heavyVehicle aboveEitherSide : Bool) (cm : Nat) : Bool :=
  heavyVehicle && aboveEitherSide && decide (cm ≤ 3000)
theorem rule_b4af8d981ad3_20 : canalTraffic_b4af8d981ad3_20 true true 3000 = true ∧ canalTraffic_b4af8d981ad3_20 true true 3001 = false := by decide
example : canalTraffic_b4af8d981ad3_20 true true 3000 = true := by decide
example : canalTraffic_b4af8d981ad3_20 true true 0 = true := by decide
example : canalTraffic_b4af8d981ad3_20 true true 3001 = false := by decide
example : canalTraffic_b4af8d981ad3_20 false true 100 = false := by decide
example : canalTraffic_b4af8d981ad3_20 true false 100 = false := by decide

end LocalLaw.Supplement

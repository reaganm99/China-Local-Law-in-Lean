import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十二条（节选）　学校周围直线延伸二百米范围内禁止设立易燃易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用场所或者设施。
学校周边危险物品场所设施设立禁令
-/
-- 学校周边危险物品场所设施设立禁令。限原文明列物品及生产经营储存使用四类活动，以学校周围直线距离整米核对。
def schoolHazardSites_a2efe1393b67_32 (listedHazard activityCovered venueOrFacility : Bool) (distanceM : Nat) : Bool :=
  listedHazard && activityCovered && venueOrFacility && decide (distanceM ≤ 200)
theorem rule_a2efe1393b67_32 : schoolHazardSites_a2efe1393b67_32 true true true 200 = true ∧ schoolHazardSites_a2efe1393b67_32 true true true 201 = false := by decide
example : schoolHazardSites_a2efe1393b67_32 true true true 200 = true := by decide
example : schoolHazardSites_a2efe1393b67_32 true true true 1 = true := by decide
example : schoolHazardSites_a2efe1393b67_32 true true true 201 = false := by decide
example : schoolHazardSites_a2efe1393b67_32 false true true 1 = false := by decide
example : schoolHazardSites_a2efe1393b67_32 true false true 1 = false := by decide
example : schoolHazardSites_a2efe1393b67_32 true true false 1 = false := by decide

end LocalLaw.Supplement

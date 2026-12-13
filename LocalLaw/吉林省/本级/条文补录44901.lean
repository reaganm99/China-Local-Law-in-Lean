import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十五条（节选）　在下列范围内禁止从事采矿、采石、取土、爆破作业等危及公路及其设施安全的活动:（一）国道、省道、县道的公路用地外缘起向外一百米，乡道、村道的公路用地外缘起向外五十米；
采矿危及公路安全的用地外缘分档
-/
-- 采矿危及公路安全的用地外缘分档。只译第一项，首组限国省县道，第二组为乡村道，距离按外缘向外整米计。
def miningNearRoad_7a7bb120f123_45 (countyOrHigher townshipOrVillage hazardousMining : Bool) (outsideMetres : Nat) : Bool :=
  hazardousMining && ((countyOrHigher && decide (outsideMetres ≤ 100)) || (townshipOrVillage && decide (outsideMetres ≤ 50)))
theorem rule_7a7bb120f123_45 : miningNearRoad_7a7bb120f123_45 true false true 100 = true ∧ miningNearRoad_7a7bb120f123_45 true false true 101 = false := by decide
example : miningNearRoad_7a7bb120f123_45 true false true 100 = true := by decide
example : miningNearRoad_7a7bb120f123_45 false true true 50 = true := by decide
example : miningNearRoad_7a7bb120f123_45 true false true 101 = false := by decide
example : miningNearRoad_7a7bb120f123_45 false true true 51 = false := by decide
example : miningNearRoad_7a7bb120f123_45 false false true 0 = false := by decide
example : miningNearRoad_7a7bb120f123_45 false true false 25 = false := by decide

end LocalLaw.Supplement

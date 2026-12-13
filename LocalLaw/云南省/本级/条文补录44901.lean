import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三十九条（节选）　禁止在下列范围内从事采矿、采石、取土、爆破作业等危及农村公路、公路桥梁、公路渡口和公路隧道安全的活动：（一）县道的公路用地外缘起向外100米，乡道、村道的公路用地外缘起向外50米；
农村公路用地外缘采矿分档
-/
-- 农村公路用地外缘采矿分档。仅处理第一项县道与乡村道，限危及农村公路安全的行为，以外缘向外的整米距离核对。
def ruralRoadMining_d68e3d3cfcfe_39 (countyRoad townshipOrVillage harmfulMining : Bool) (metres : Nat) : Bool :=
  harmfulMining && ((countyRoad && decide (metres ≤ 100)) || (townshipOrVillage && decide (metres ≤ 50)))
theorem rule_d68e3d3cfcfe_39 : ruralRoadMining_d68e3d3cfcfe_39 true false true 100 = true ∧ ruralRoadMining_d68e3d3cfcfe_39 true false true 101 = false := by decide
example : ruralRoadMining_d68e3d3cfcfe_39 true false true 100 = true := by decide
example : ruralRoadMining_d68e3d3cfcfe_39 false true true 50 = true := by decide
example : ruralRoadMining_d68e3d3cfcfe_39 true false true 101 = false := by decide
example : ruralRoadMining_d68e3d3cfcfe_39 false true true 51 = false := by decide
example : ruralRoadMining_d68e3d3cfcfe_39 false false true 1 = false := by decide
example : ruralRoadMining_d68e3d3cfcfe_39 true false false 5 = false := by decide

end LocalLaw.Supplement

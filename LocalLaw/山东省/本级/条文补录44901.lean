import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第四十五条（节选）　禁止在村道的公路用地外缘起向外五十米、大中型桥梁和渡口周围二百米、隧道上方和洞口外一百米范围内从事采石、爆破等危及村道安全的活动。
危及村道安全的采石范围
-/
-- 危及村道安全的采石范围。每次取一个参照物，依次为村道用地外缘、大中型桥梁和渡口、隧道上方或洞口外，距离按整米输入。
def villageRoadQuarry_c8ff79c0c7bf_45 (byRoadLand byBridgeOrFerry byTunnel unsafeQuarrying : Bool) (distanceM : Nat) : Bool :=
  unsafeQuarrying && ((byRoadLand && decide (distanceM ≤ 50)) || (byBridgeOrFerry && decide (distanceM ≤ 200)) || (byTunnel && decide (distanceM ≤ 100)))
theorem rule_c8ff79c0c7bf_45 : villageRoadQuarry_c8ff79c0c7bf_45 true false false true 50 = true ∧ villageRoadQuarry_c8ff79c0c7bf_45 true false false true 51 = false := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 true false false true 50 = true := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 false true false true 200 = true := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 false false true true 100 = true := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 true false false true 51 = false := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 false true false true 201 = false := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 false false true true 101 = false := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 false false false true 20 = false := by decide
example : villageRoadQuarry_c8ff79c0c7bf_45 true false false false 1 = false := by decide

end LocalLaw.Supplement

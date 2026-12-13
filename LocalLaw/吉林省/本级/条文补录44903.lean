import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十六条（节选）　禁止实施下列危害国家一般气象站探测环境的行为:（一）在观测场1000米范围内实施爆破、钻探、采石、挖砂、取土等危及地面气象观测场安全的活动；（二）在观测场周边800米探测环境保护范围内修建高度超过距观测场距离1/8的建筑物和构筑物、种植高度超过距观测场距离1/8的树木、作物等；
国家一般气象站周边高度限制
-/
-- 国家一般气象站周边高度限制。只译第二项建筑物、构筑物与树木作物，高度和距观测场距离用厘米，八分之一等号不触发。
def ordinaryStationHeight_0821c50c221d_16 (ordinaryStation listedConstructionOrPlanting : Bool) (distanceCm heightCm : Nat) : Bool :=
  ordinaryStation && listedConstructionOrPlanting && decide (distanceCm ≤ 80000 ∧ distanceCm < 8 * heightCm)
theorem rule_0821c50c221d_16 : ordinaryStationHeight_0821c50c221d_16 true true 80000 10001 = true ∧ ordinaryStationHeight_0821c50c221d_16 true true 80000 10000 = false := by decide
example : ordinaryStationHeight_0821c50c221d_16 true true 80000 10001 = true := by decide
example : ordinaryStationHeight_0821c50c221d_16 true true 1600 201 = true := by decide
example : ordinaryStationHeight_0821c50c221d_16 true true 80000 10000 = false := by decide
example : ordinaryStationHeight_0821c50c221d_16 true true 80001 20000 = false := by decide
example : ordinaryStationHeight_0821c50c221d_16 false true 500 200 = false := by decide
example : ordinaryStationHeight_0821c50c221d_16 true false 500 200 = false := by decide

end LocalLaw.Supplement

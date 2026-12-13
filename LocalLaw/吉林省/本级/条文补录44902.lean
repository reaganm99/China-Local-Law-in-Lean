import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十五条（节选）　禁止实施下列危害国家基准气候站、国家基本气象站探测环境的行为:（一）在国家基准气候站观测场周边2000米探测环境保护范围内或者国家基本气象站观测场周边1000米探测环境保护范围内修建高度超过距观测场距离1/10的建筑物和构筑物、种植高度超过距观测场距离1/10的树木、作物等；
国家基准气候站与基本气象站周边高度限制
-/
-- 国家基准气候站与基本气象站周边高度限制。限第一项建筑、构筑物或树木作物，距观测场距离与高度均按厘米输入，恰为十分之一不满足超过。
def meteorologicalSiteHeight_0821c50c221d_15 (referenceStation basicStation coveredConstructionOrPlanting : Bool) (distanceCm heightCm : Nat) : Bool :=
  coveredConstructionOrPlanting && ((referenceStation && decide (distanceCm ≤ 200000)) || (basicStation && decide (distanceCm ≤ 100000))) && decide (distanceCm < 10 * heightCm)
theorem rule_0821c50c221d_15 : meteorologicalSiteHeight_0821c50c221d_15 true false true 200000 20001 = true ∧ meteorologicalSiteHeight_0821c50c221d_15 true false true 200000 20000 = false := by decide
example : meteorologicalSiteHeight_0821c50c221d_15 true false true 200000 20001 = true := by decide
example : meteorologicalSiteHeight_0821c50c221d_15 false true true 100000 10001 = true := by decide
example : meteorologicalSiteHeight_0821c50c221d_15 true false true 200000 20000 = false := by decide
example : meteorologicalSiteHeight_0821c50c221d_15 false true true 100001 12000 = false := by decide
example : meteorologicalSiteHeight_0821c50c221d_15 true false false 30 4 = false := by decide
example : meteorologicalSiteHeight_0821c50c221d_15 false false true 100 12 = false := by decide

end LocalLaw.Supplement

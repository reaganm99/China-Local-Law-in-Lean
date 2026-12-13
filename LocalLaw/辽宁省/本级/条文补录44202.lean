import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十七条（节选）　电力电缆线路保护区：（一）地下电缆：线路地面标桩两侧各0.75米所形成的两平行线内的区域；
电力电缆线路保护区的第一项
-/
-- 电力电缆线路保护区的第一项。以地下电缆地面标桩为基准，核对两侧零点七五米即七十五厘米之内的部分。
def cableLandBoundary_28c7987d7db7_17 (buriedCable : Bool) (lateralCm : Nat) : Bool :=
  buriedCable && decide (lateralCm ≤ 75)
theorem rule_28c7987d7db7_17 : cableLandBoundary_28c7987d7db7_17 true 75 = true ∧ cableLandBoundary_28c7987d7db7_17 true 76 = false := by decide
example : cableLandBoundary_28c7987d7db7_17 true 75 = true := by decide
example : cableLandBoundary_28c7987d7db7_17 true 74 = true := by decide
example : cableLandBoundary_28c7987d7db7_17 true 76 = false := by decide
example : cableLandBoundary_28c7987d7db7_17 false 30 = false := by decide

end LocalLaw.Supplement

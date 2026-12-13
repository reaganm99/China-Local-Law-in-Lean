import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十条（节选）　发电、供电专用的输水、输油、供热、冲灰管道（沟）的保护区（以下统称输送管路保护区）为距管道（沟）两侧各一点五米内的区域。
输送管路保护区界限
-/
-- 输送管路保护区界限。仅限发电或供电专用的所列管道或沟，按两侧距离厘米计。
def supplyPipe_eb386d22c9e8_10 (powerSupplyOrGeneration dedicatedListedLine : Bool) (distanceCm : Nat) : Bool :=
  powerSupplyOrGeneration && dedicatedListedLine && decide (distanceCm ≤ 150)
theorem rule_eb386d22c9e8_10 : supplyPipe_eb386d22c9e8_10 true true 0 = true ∧ supplyPipe_eb386d22c9e8_10 true true 151 = false := by decide
example : supplyPipe_eb386d22c9e8_10 true true 0 = true := by decide
example : supplyPipe_eb386d22c9e8_10 true true 150 = true := by decide
example : supplyPipe_eb386d22c9e8_10 true true 151 = false := by decide
example : supplyPipe_eb386d22c9e8_10 true false 25 = false := by decide
example : supplyPipe_eb386d22c9e8_10 false true 25 = false := by decide

end LocalLaw.Supplement

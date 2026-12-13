import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十二条（节选）　发电厂的输水、输油、输煤、供热、排灰、送气等管道保护区为管道侧面向外延伸3米所形成的区域。
发电厂条列管道侧面保护区
-/
-- 发电厂条列管道侧面保护区。仅译六种明列管道，从侧面向外延伸的距离换算成厘米计。
def powerPlantPipe_6609f2a8cf6b_22 (plantPipeline namedType : Bool) (distanceCm : Nat) : Bool :=
  plantPipeline && namedType && decide (distanceCm ≤ 300)
theorem rule_6609f2a8cf6b_22 : powerPlantPipe_6609f2a8cf6b_22 true true 300 = true ∧ powerPlantPipe_6609f2a8cf6b_22 true true 301 = false := by decide
example : powerPlantPipe_6609f2a8cf6b_22 true true 300 = true := by decide
example : powerPlantPipe_6609f2a8cf6b_22 true true 1 = true := by decide
example : powerPlantPipe_6609f2a8cf6b_22 true true 301 = false := by decide
example : powerPlantPipe_6609f2a8cf6b_22 true false 1 = false := by decide
example : powerPlantPipe_6609f2a8cf6b_22 false true 18 = false := by decide

end LocalLaw.Supplement

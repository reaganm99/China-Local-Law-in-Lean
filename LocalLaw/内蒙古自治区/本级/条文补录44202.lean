import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第十一条（节选）　发电厂、变电站专用的输水、输油、供热、冲灰管道的保护区为两侧各一点五米所形成的两平行线内的区域。
发电厂与变电站专用管道保护区
-/
-- 发电厂与变电站专用管道保护区。距条列管道两侧的横向距离按厘米计，限输水、输油、供热、冲灰四类。
def utilityPipeZone_cf1ce8b61574_11 (dedicatedToPlantOrSubstation listedPipeline : Bool) (distanceCm : Nat) : Bool :=
  dedicatedToPlantOrSubstation && listedPipeline && decide (distanceCm ≤ 150)
theorem rule_cf1ce8b61574_11 : utilityPipeZone_cf1ce8b61574_11 true true 150 = true ∧ utilityPipeZone_cf1ce8b61574_11 true true 151 = false := by decide
example : utilityPipeZone_cf1ce8b61574_11 true true 150 = true := by decide
example : utilityPipeZone_cf1ce8b61574_11 true true 0 = true := by decide
example : utilityPipeZone_cf1ce8b61574_11 true true 151 = false := by decide
example : utilityPipeZone_cf1ce8b61574_11 true false 42 = false := by decide
example : utilityPipeZone_cf1ce8b61574_11 false true 50 = false := by decide

end LocalLaw.Supplement

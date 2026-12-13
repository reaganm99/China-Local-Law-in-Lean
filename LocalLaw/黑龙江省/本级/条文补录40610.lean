import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十条（节选）　高速公路用地范围为高速公路两侧隔离栅外缘起一米内的区域。
高速公路用地边界
-/
-- 高速公路用地边界。距两侧隔离栅外缘向外的距离以厘米给定。
def highwayLand_41a05fc83c29_30 (outsideFence : Bool) (cm : Nat) : Bool :=
  outsideFence && decide (cm ≤ 100)
theorem rule_41a05fc83c29_30 : highwayLand_41a05fc83c29_30 true 100 = true ∧ highwayLand_41a05fc83c29_30 true 101 = false := by decide
example : highwayLand_41a05fc83c29_30 true 100 = true := by decide
example : highwayLand_41a05fc83c29_30 true 0 = true := by decide
example : highwayLand_41a05fc83c29_30 true 101 = false := by decide
example : highwayLand_41a05fc83c29_30 false 50 = false := by decide

end LocalLaw.Supplement

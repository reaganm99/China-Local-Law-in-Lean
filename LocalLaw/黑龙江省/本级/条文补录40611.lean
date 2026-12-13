import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十一条（节选）　高速公路用地两侧外缘起五十米，高速公路弯道内侧、互通立交、大型桥梁外侧一百米为高速公路建筑控制区。
高速公路建筑控制区
-/
-- 高速公路建筑控制区。特殊段指弯道内侧、互通立交、大型桥梁外侧，从对应法定外缘向外按厘米计。
def highwayBuildingZone_41a05fc83c29_31 (specialSection : Bool) (cm : Nat) : Bool :=
  decide (cm ≤ (if specialSection then 10000 else 5000))
theorem rule_41a05fc83c29_31 : highwayBuildingZone_41a05fc83c29_31 false 5000 = true ∧ highwayBuildingZone_41a05fc83c29_31 false 5001 = false := by decide
example : highwayBuildingZone_41a05fc83c29_31 false 5000 = true := by decide
example : highwayBuildingZone_41a05fc83c29_31 true 10000 = true := by decide
example : highwayBuildingZone_41a05fc83c29_31 false 5001 = false := by decide
example : highwayBuildingZone_41a05fc83c29_31 true 10001 = false := by decide

end LocalLaw.Supplement

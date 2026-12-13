import Std

/- 《黑河市饮用水水源保护条例》
黑河市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市饮用水水源保护条例»

/- 原文
第二十一条　市人民政府、以地表水为单一水源供水的县（市）人民政府，应当建设应急水源或者备用水源，有条件的地区可以开展区域联网供水，保障公众饮用水应急供应。
-/

/- 应急或备用水源建设。市政府均承担建设义务，县（市）政府在地表水是单一供水水源时承担该义务 -/
def SourceConstructionCompliant (isCityGovernment isCountyOrCountyCity surfaceWaterOnly
    buildsEmergencySource buildsBackupSource : Bool) : Prop :=
  (isCityGovernment = true ∨ (isCountyOrCountyCity = true ∧ surfaceWaterOnly = true)) →
    buildsEmergencySource = true ∨ buildsBackupSource = true

theorem countyRequiresEmergencyOrBackupSource (emergency backup : Bool)
    (compliant : SourceConstructionCompliant false true true emergency backup) :
    emergency = true ∨ backup = true :=
  compliant (Or.inr ⟨rfl, rfl⟩)

example : SourceConstructionCompliant false true true false true := by
  unfold SourceConstructionCompliant
  decide

example : ¬ SourceConstructionCompliant false true true false false := by
  unfold SourceConstructionCompliant
  decide

example : SourceConstructionCompliant false true false false false := by
  unfold SourceConstructionCompliant
  decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市饮用水水源保护条例»

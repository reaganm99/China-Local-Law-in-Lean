import Std

/- 《四平市河道管理条例》
四平市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
-/

namespace LocalLaw.«吉林省».«四平市».«四平市河道管理条例»

/- 原文
第五条　市、县（市）区人民政府应当建立健全部门联动的河道管理机制，依法划定本行政区域内的河道管理范围，督促各级河（湖）长履行河道保护职责，依法清退河道管理范围内的耕地和林地（护坡护岸林除外）等。
-/

/- 河道管理范围内耕地和林地的依法清退。市、县（市）区人民政府依法清退河道管理范围内的耕地及林地，护坡护岸林除外 -/
inductive RiverbankLand where
  | farmland | ordinaryWoodland | bankProtectionWoodland | other

def listedLandClearance (withinRiverManagementArea : Bool) (land : RiverbankLand) : Bool :=
  withinRiverManagementArea &&
    (match land with
    | .farmland | .ordinaryWoodland => true
    | .bankProtectionWoodland | .other => false)

theorem woodlandClearanceRespectsLocationAndException (withinRiverManagementArea protective : Bool) :
    listedLandClearance withinRiverManagementArea
      (if protective then .bankProtectionWoodland else .ordinaryWoodland) =
      (withinRiverManagementArea && !protective) := by
  cases protective <;> cases withinRiverManagementArea <;> rfl

example : listedLandClearance true .ordinaryWoodland = true := by decide
example : listedLandClearance true .bankProtectionWoodland = false := by decide
example : listedLandClearance false .farmland = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市河道管理条例»

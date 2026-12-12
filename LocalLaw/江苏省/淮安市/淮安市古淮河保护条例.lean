import Std

/- 《淮安市古淮河保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市古淮河保护条例»

/- 原文
第三条　古淮河设立保护区，保护区范围为古淮河水域及其两岸迎水坡坡顶外延一百米陆域。
市人民政府应当在古淮河保护区陆域边界设立公告牌、警示标识和地理界标。
-/

/- 市人民政府在保护区陆域边界设置标识。保护区陆域边界应同时设立公告牌、警示标识和地理界标。 -/
def protectionBoundarySignsComplete (noticeBoard warningSign geographicMarker : Bool) : Bool :=
  noticeBoard && warningSign && geographicMarker

theorem boundarySignsRequireGeographicMarker (noticeBoard warningSign : Bool) :
    protectionBoundarySignsComplete noticeBoard warningSign false = false := by
  cases noticeBoard <;> cases warningSign <;> rfl

example : protectionBoundarySignsComplete true true true = true := rfl
example : protectionBoundarySignsComplete true false true = false := rfl

/- 原文
第十八条　古淮河饮用水水源地划分为饮用水水源保护区和饮用水水源准保护区，饮用水水源保护区包括一级保护区、二级保护区。
古淮河饮用水取水口上游一千米至下游五百米水域，及其两岸迎水坡坡顶外延一百米范围内的陆域为一级保护区；一级保护区以外上溯二千米、下延五百米范围内的水域和陆域为二级保护区；二级保护区以外上溯二千米、下延一千米范围内的水域和陆域为准保护区。
古淮河饮用水水源地所在的县（区）人民政府应当设立饮用水水源保护区标志牌。
-/

/- 饮用水水源地所在县（区）人民政府设立保护区标志牌。县（区）政府的设牌职责以水源地所在辖区为条件，标志牌对象为饮用水水源保护区，保护区包含一级和二级。 -/
inductive DrinkingWaterZone where
  | primary | secondary | quasiProtected

def drinkingWaterZoneSignDuty (sourceInCounty : Bool) (zone : DrinkingWaterZone) : Bool :=
  sourceInCounty && (match zone with
    | .primary | .secondary => true
    | .quasiProtected => false)

theorem sourceCountySignsCoverBothProtectedLevels :
    drinkingWaterZoneSignDuty true .primary = true ∧
    drinkingWaterZoneSignDuty true .secondary = true := ⟨rfl, rfl⟩

example : drinkingWaterZoneSignDuty false .primary = false := rfl
example : drinkingWaterZoneSignDuty true .quasiProtected = false := rfl

end LocalLaw.«江苏省».«淮安市».«淮安市古淮河保护条例»

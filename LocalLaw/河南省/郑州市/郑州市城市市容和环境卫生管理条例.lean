import Std

/- 《郑州市城市市容和环境卫生管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市市容和环境卫生管理条例»

/- 原文
第二十三条　临街建（构）筑物需要与城市道路、广场设置分界的，应当根据城市容貌标准选用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界，但需采取特别保卫措施的单位除外。
-/

/- 临街分界容貌条件和保卫例外。临街建筑需分界时依容貌标准选择条列开放或绿化分界，需特别保卫的单位除外 -/
def roadsideBoundaryAppearanceRule (streetFacingConstruction needsBoundaryWithRoadOrSquare requiresSpecialProtection : Bool) : Bool :=
  streetFacingConstruction && needsBoundaryWithRoadOrSquare && !requiresSpecialProtection

theorem roadsideBoundaryAppearanceRuleBoundary :
    roadsideBoundaryAppearanceRule true true false = true ∧ roadsideBoundaryAppearanceRule true true true = false := by decide

example : roadsideBoundaryAppearanceRule true true false = true := by decide
example : roadsideBoundaryAppearanceRule true true true = false := by decide

/- 原文
第四十二条　环境卫生专业单位应当对垃圾收集站（点）和处理场定期灭害消毒，垃圾箱（桶）应当加盖（罩），防止污染环境和蚊蝇滋生。
-/

/- 垃圾收集点和处理场的卫生管理职责。环卫专业单位应定期维护垃圾站场卫生，按规定覆盖垃圾箱桶 -/
def publicSanitationWasteManagementDuty (sanitationProvider wasteCollectionOrTreatmentSite periodicHygiene containersCovered : Bool) : Bool :=
  sanitationProvider && wasteCollectionOrTreatmentSite && periodicHygiene && containersCovered

theorem publicSanitationWasteManagementDutyBoundary :
    publicSanitationWasteManagementDuty true true true true = true ∧ publicSanitationWasteManagementDuty true true true false = false := by decide

example : publicSanitationWasteManagementDuty true true true true = true := by decide
example : publicSanitationWasteManagementDuty true true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城市市容和环境卫生管理条例»

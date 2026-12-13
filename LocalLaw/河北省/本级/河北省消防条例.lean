import Std

/- 《河北省消防条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-09-25，施行日 2024-11-09
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
-/

namespace LocalLaw.«河北省».«本级».«河北省消防条例»

/- 原文
第六条　任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务，都有举报、投诉和制止危害公共消防安全行为的权利。有关部门应当对举报、投诉人的信息予以保密，保护其合法权益。
任何单位和成年人都有参加有组织的灭火工作的义务。
-/

/- 举报投诉人信息保密与权益保护。有关部门应当对消防安全举报人、投诉人的信息予以保密并保护其合法权益 -/
inductive ReporterProtection where
  | informationConfidentiality
  | protectionOfLawfulInterests

def reporterProtections (reported complained : Bool) : List ReporterProtection :=
  if reported || complained then
    [.informationConfidentiality, .protectionOfLawfulInterests]
  else
    []

theorem complaintTriggersBothProtections (reported : Bool) :
    reporterProtections reported true =
      [.informationConfidentiality, .protectionOfLawfulInterests] := by
  simp [reporterProtections]

example : reporterProtections false true =
    [.informationConfidentiality, .protectionOfLawfulInterests] := rfl
example : reporterProtections false false = [] := rfl

/- 原文
第二十三条　消防规划确定的消防站和其他公共消防设施建设用地，任何单位和个人不得擅自变更。
-/

/- 消防规划设施建设用地保护。单位和个人不得擅自变更消防规划确定的消防站或者其他公共消防设施建设用地 -/
inductive FacilityLandUse where
  | fireStation
  | otherPublicFireFacility
  | unrelated

def unauthorizedChangeProhibited (designatedInPlan authorizationObtained : Bool)
    (landUse : FacilityLandUse) : Bool :=
  designatedInPlan && !authorizationObtained &&
    (match landUse with
     | .fireStation | .otherPublicFireFacility => true
     | .unrelated => false)

theorem bothPlannedLandTypesProtected :
    unauthorizedChangeProhibited true false .fireStation = true ∧
    unauthorizedChangeProhibited true false .otherPublicFireFacility = true := by
  exact ⟨rfl, rfl⟩

example : unauthorizedChangeProhibited true false .otherPublicFireFacility = true := rfl
example : unauthorizedChangeProhibited false false .fireStation = false := rfl
example : unauthorizedChangeProhibited true true .fireStation = false := rfl

end LocalLaw.«河北省».«本级».«河北省消防条例»

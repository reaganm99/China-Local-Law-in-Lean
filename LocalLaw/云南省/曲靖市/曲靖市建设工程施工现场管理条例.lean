import Std

/- 《曲靖市建设工程施工现场管理条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2018-06-01，施行日 2018-08-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市建设工程施工现场管理条例»

/- 原文
第二十条　施工现场主要出入口应当标有施工企业名称或者企业标志，设置规划许可、施工许可、工程概况、管理人员名单及监督电话、消防保卫、安全生产、文明施工和环境保护、扬尘污染防治、应急救援、施工现场总平面图等公示牌。
-/

/- 施工现场主要出入口的企业标识及公示牌设置。主要出入口须标有施工企业名称或企业标志，并设置列明的公示牌。消防保卫、安全生产和应急救援仅作为公示牌类别。 -/
structure EntranceDisclosure where
  companyName : Bool
  companyLogo : Bool
  planningPermit : Bool
  constructionPermit : Bool
  projectOverview : Bool
  staffAndOversightPhone : Bool
  fireProtectionAndSecurity : Bool
  workSafety : Bool
  orderlyConstructionAndEnvironment : Bool
  dustControl : Bool
  emergencyRescue : Bool
  sitePlan : Bool

def entranceDisclosure (entry : EntranceDisclosure) : Bool :=
  (entry.companyName || entry.companyLogo) &&
    (entry.planningPermit && entry.constructionPermit && entry.projectOverview &&
      entry.staffAndOversightPhone && entry.fireProtectionAndSecurity &&
      entry.workSafety && entry.orderlyConstructionAndEnvironment &&
      entry.dustControl && entry.emergencyRescue && entry.sitePlan)

theorem entranceDisclosure_iff (entry : EntranceDisclosure) :
    entranceDisclosure entry = true ↔
      (entry.companyName = true ∨ entry.companyLogo = true) ∧
        entry.planningPermit = true ∧ entry.constructionPermit = true ∧
        entry.projectOverview = true ∧ entry.staffAndOversightPhone = true ∧
        entry.fireProtectionAndSecurity = true ∧ entry.workSafety = true ∧
        entry.orderlyConstructionAndEnvironment = true ∧ entry.dustControl = true ∧
        entry.emergencyRescue = true ∧ entry.sitePlan = true := by
  simp [entranceDisclosure, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example :
    entranceDisclosure ⟨false, true, true, true, true, true, true, true, true, true, true, true⟩ =
      true := by decide

example :
    entranceDisclosure ⟨true, false, true, true, true, true, true, true, true, false, true, true⟩ =
      false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市建设工程施工现场管理条例»

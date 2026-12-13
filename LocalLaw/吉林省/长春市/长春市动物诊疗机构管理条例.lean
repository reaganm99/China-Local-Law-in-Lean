import Std

/- 《长春市动物诊疗机构管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
-/

namespace LocalLaw.«吉林省».«长春市».«长春市动物诊疗机构管理条例»

/- 原文
第一条　为了加强动物诊疗机构的管理，规范动物诊疗行为，保障公共卫生安全，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条文目的包括加强动物诊疗机构管理和保障公共卫生安全。 -/
def animalClinicPurposeRule (strengthensInstitutionManagement protectsPublicHealth : Bool) : Bool :=
  strengthensInstitutionManagement && protectsPublicHealth

theorem animalClinicPurpose (strengthensInstitutionManagement : Bool) :
    animalClinicPurposeRule strengthensInstitutionManagement false = false := by
  simp [animalClinicPurposeRule]

example : animalClinicPurposeRule true true = true := by decide
example : animalClinicPurposeRule true false = false := by decide
example : animalClinicPurposeRule false true = false := by decide

/- 原文
第三条　本条例所称动物诊疗机构，是指从事动物疾病预防、诊断、治疗和绝育手术、保健等经营性活动的动物医院和动物诊所。
本条例所称执业兽医，是指执业兽医师和执业助理兽医师。
-/

/- 执业兽医的法定类别。执业兽医包括执业兽医师和执业助理兽医师。 -/
inductive VeterinaryRole where
  | veterinarian
  | assistantVeterinarian
  | other
def isPracticingVeterinarian : VeterinaryRole → Bool
  | .veterinarian | .assistantVeterinarian => true
  | .other => false

theorem assistantIsVeterinarian :
    isPracticingVeterinarian .assistantVeterinarian = true := rfl

example : isPracticingVeterinarian .veterinarian = true := rfl
example : isPracticingVeterinarian .other = false := rfl

/- 原文
第十八条　动物诊疗机构发现动物染疫或者疑似染疫的，应当按照国家规定立即向所在地畜牧兽医主管部门、动物卫生监督机构或者动物疫病预防控制机构报告，并采取隔离和消毒等控制措施，防止动物疫情扩散。
动物诊疗机构发现动物患有或者疑似患有国家规定应当扑杀的疫病时，不得擅自进行治疗。
-/

/- 行政报告义务。发现动物染疫或疑似染疫的动物诊疗机构应立即按国家规定报告当地所列主管或监督防控机构之一。 -/
def animalDiseaseNotificationRule (observedOrSuspectedDisease immediateReportToListedAuthority : Bool) : Bool :=
  !observedOrSuspectedDisease || immediateReportToListedAuthority

theorem animalDiseaseNotification (immediateReportToListedAuthority : Bool) :
    animalDiseaseNotificationRule true immediateReportToListedAuthority = immediateReportToListedAuthority := by
  simp [animalDiseaseNotificationRule]

example : animalDiseaseNotificationRule true true = true := by decide
example : animalDiseaseNotificationRule true false = false := by decide
example : animalDiseaseNotificationRule false false = true := by decide

/- 原文
第二十二条　动物诊疗机构兼营宠物用品、宠物食品、宠物美容等项目的，兼营区域与动物诊疗区域应当分别独立设置。
-/

/- 兼营区域独立设置。兼营宠物用品等项目的，兼营区域与动物诊疗区域应分别独立设置。 -/
def separateBusinessAreasRule (hasOtherBusiness independentAreas : Bool) : Bool :=
  !hasOtherBusiness || independentAreas

theorem separateBusinessAreas (independentAreas : Bool) :
    separateBusinessAreasRule true independentAreas = independentAreas := by
  simp [separateBusinessAreasRule]

example : separateBusinessAreasRule true true = true := by decide
example : separateBusinessAreasRule true false = false := by decide
example : separateBusinessAreasRule false false = true := by decide

/- 原文
第二十四条　动物诊疗机构应当配备下列暂存病死动物、动物病理组织及医疗废弃物的设备，并按照国家有关规定对医疗废弃物进行处理。
（一）暂存病死动物、动物病理组织的专用设备；
（二）暂存废弃的医用针、手术刀、玻璃器皿等医用锐器的防渗漏、防锐器穿透的专用包装物或者密闭容器；
（三）暂存被动物血液、体液、排泄物污染的物品，过期、变质或者被污染的废弃药品以及具有毒性、腐蚀性、易燃易爆性的废弃的化学物品等医疗废弃物的防渗漏的专用包装物或者密闭容器；
（四）国家规定应当配备的其他设备。
-/

/- 法定义务框架。动物诊疗机构应配备法定暂存设备并按国家有关规定处理医疗废弃物。 -/
def wasteComplianceRule (hasRequiredStorage compliesWithNationalWasteRules : Bool) : Bool :=
  hasRequiredStorage && compliesWithNationalWasteRules

theorem wasteCompliance (hasRequiredStorage : Bool) :
    wasteComplianceRule hasRequiredStorage false = false := by
  simp [wasteComplianceRule]

example : wasteComplianceRule true true = true := by decide
example : wasteComplianceRule true false = false := by decide
example : wasteComplianceRule false true = false := by decide

/- 原文
第二十五条　病死动物、动物病理组织及医疗废弃物的暂存设备应当设置明显的警示标志和防渗漏、防鼠、防蚊蝇等安全措施，并定期消毒和清洁。
-/

/- 暂存设备警示标志。条文所列暂存设备应设置明显警示标志。 -/
def storageWarningRule (usesCoveredStorage visibleWarningSign : Bool) : Bool :=
  !usesCoveredStorage || visibleWarningSign

theorem storageWarning (visibleWarningSign : Bool) :
    storageWarningRule true visibleWarningSign = visibleWarningSign := by
  simp [storageWarningRule]

example : storageWarningRule true true = true := by decide
example : storageWarningRule true false = false := by decide
example : storageWarningRule false false = true := by decide

/- 原文
第二十七条　市、县（市）、双阳区、九台区人民政府应当加强病死动物、动物病理组织及医疗废弃物无害化处理设施建设，对无害化处理的费用给予适当补贴。
-/

/- 政府设施建设及补贴。列举的地方政府应加强无害化处理设施建设并对处理费用给予适当补贴。 -/
def governmentWasteSupportRule (strengthensFacilities providesAppropriateSubsidy : Bool) : Bool :=
  strengthensFacilities && providesAppropriateSubsidy

theorem governmentWasteSupport (strengthensFacilities : Bool) :
    governmentWasteSupportRule strengthensFacilities false = false := by
  simp [governmentWasteSupportRule]

example : governmentWasteSupportRule true true = true := by decide
example : governmentWasteSupportRule true false = false := by decide
example : governmentWasteSupportRule false true = false := by decide

/- 原文
第三十条　违反本条例规定，动物诊疗场所不再具备本条例第七条规定条件的，由动物卫生监督机构给予警告，责令限期改正；逾期仍达不到规定条件的，由原发证机关收回、注销其动物诊疗许可证。
-/

/- 逾期未改正的许可证处理。期限届满仍达不到法定条件的，由原发证机关收回、注销其动物诊疗许可证。 -/
def licenceCancellationRule (stillNoncompliantAtDeadline issuingAuthorityRecoversAndCancelsLicence : Bool) : Bool :=
  !stillNoncompliantAtDeadline || issuingAuthorityRecoversAndCancelsLicence

theorem licenceCancellation (issuingAuthorityRecoversAndCancelsLicence : Bool) :
    licenceCancellationRule true issuingAuthorityRecoversAndCancelsLicence = issuingAuthorityRecoversAndCancelsLicence := by
  simp [licenceCancellationRule]

example : licenceCancellationRule true true = true := by decide
example : licenceCancellationRule true false = false := by decide
example : licenceCancellationRule false false = true := by decide

end LocalLaw.«吉林省».«长春市».«长春市动物诊疗机构管理条例»

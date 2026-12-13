import Std

/- 《七台河市医疗废物管理若干规定》
七台河市人民代表大会常务委员会 · 索引公布日 2026-09-22，施行日 2026-09-22
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市医疗废物管理若干规定»

/- 原文
第一条　为了加强对医疗废物的管理，防止危害公众健康、污染环境，根据《中华人民共和国生态环境法典》、《中华人民共和国传染病防治法》、《医疗废物管理条例》等有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的。加强管理、防止危害公众健康、防止污染环境是制定目的。 -/
inductive LegislativeAim where
  | strengthenManagement
  | protectPublicHealth
  | preventPollution
  | generateRevenue

def isLegislativePurpose : LegislativeAim → Bool
  | .strengthenManagement | .protectPublicHealth | .preventPollution => true
  | .generateRevenue => false

theorem environmentProtectionIsLegislativePurpose :
    isLegislativePurpose .preventPollution = true := rfl

example : isLegislativePurpose .protectPublicHealth = true := rfl
example : isLegislativePurpose .generateRevenue = false := rfl

/- 原文
第十条　县级以上人民政府卫生健康主管部门、生态环境主管部门或者其他有关部门，未按照本规定履行监督检查职责，发现医疗卫生机构和医疗废物集中处置单位的违法行为不及时处理，以及有其他玩忽职守、失职、渎职行为的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；造成传染病传播或者环境污染事故的，对主要负责人、负有责任的主管人员和其他直接责任人员依法给予降级、撤职、开除的行政处分。
-/

/- 未履行监督检查职责的一般行政责任。对县级以上人民政府有关主管部门未依法履行本规定所设监督检查职责的情形，由本级人民政府或者上级人民政府有关部门责令改正、通报批评。 -/
structure OversightOmission where
  relevantDepartmentAtCountyLevelOrAbove : Bool
  failedToPerformRequiredInspection : Bool

inductive AdministrativeMeasure where
  | orderCorrection
  | circulateCriticism
  deriving DecidableEq

def measuresForOversightOmission (facts : OversightOmission) : List AdministrativeMeasure :=
  if facts.relevantDepartmentAtCountyLevelOrAbove && facts.failedToPerformRequiredInspection then
    [.orderCorrection, .circulateCriticism]
  else []

theorem oversightFailureTriggersBothMeasures :
    measuresForOversightOmission ⟨true, true⟩ =
      [.orderCorrection, .circulateCriticism] := rfl

example : measuresForOversightOmission ⟨true, false⟩ = [] := rfl
example : measuresForOversightOmission ⟨false, true⟩ = [] := rfl

end LocalLaw.«黑龙江省».«七台河市».«七台河市医疗废物管理若干规定»


/- 《七台河市医疗废物管理若干规定》
七台河市人民代表大会常务委员会 · 索引公布日 2026-09-22，施行日 2026-09-22
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市医疗废物管理若干规定».Extra3

/- 原文
第三条　本规定所称医疗废物，是指医疗卫生机构、科研院所、大中专院校等在医疗、预防、保健、计划生育技术服务、医学科研、教学、尸体检查、采供血和其他相关活动中产生的具有直接或间接感染性、毒性以及其他危害性的废物，包括医疗机构收治的传染病人和疑似传染病人产生的生活垃圾。
-/

/- 医疗废物行政分类。所列机构在相关活动产生具有感染性、毒性等危害性废物，及医疗机构收治的确诊或疑似传染病患者产生的生活垃圾，进入本规定医疗废物范围。 -/
def medicalWasteClassification (coveredInstitution relatedActivity infectiousDirectlyOrIndirectly toxic
    otherwiseHarmful admittedConfirmedOrSuspectedPatient householdWaste : Bool) : Bool :=
  (coveredInstitution && relatedActivity && (infectiousDirectlyOrIndirectly || toxic || otherwiseHarmful)) ||
    (admittedConfirmedOrSuspectedPatient && householdWaste)
theorem admittedSuspectedPatientWaste :
    medicalWasteClassification false false false false false true true = true := by decide
example : medicalWasteClassification true true false true false false false = true := by decide
example : medicalWasteClassification true true false false false false true = false := by decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市医疗废物管理若干规定».Extra3

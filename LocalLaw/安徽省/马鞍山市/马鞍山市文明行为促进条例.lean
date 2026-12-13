import Std

/- 《马鞍山市文明行为促进条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2019-10-16，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市文明行为促进条例»

/- 原文
第三十三条　物业服务企业应当对物业管理区域内禁止的不文明行为，及时予以劝阻、制止，劝阻、制止无效的，应当及时向有关行政主管部门报告。
-/

/- 物业管理区域内禁止的不文明行为。物业服务企业应当及时劝阻、制止，措施无效时应当及时向有关行政主管部门报告。 -/
def propertyInterventionRequired (insideManagedArea prohibitedConduct : Bool) : Bool :=
  insideManagedArea && prohibitedConduct

def propertyReportRequired
    (insideManagedArea prohibitedConduct interventionUnsuccessful : Bool) : Bool :=
  propertyInterventionRequired insideManagedArea prohibitedConduct && interventionUnsuccessful

theorem propertyCompanyMustReportAfterUnsuccessfulIntervention
    (insideManagedArea prohibitedConduct interventionUnsuccessful : Bool)
    (hArea : insideManagedArea = true) (hConduct : prohibitedConduct = true)
    (hIntervention : interventionUnsuccessful = true) :
    propertyReportRequired insideManagedArea prohibitedConduct interventionUnsuccessful = true := by
  simp [propertyReportRequired, propertyInterventionRequired, hArea, hConduct, hIntervention]

example : propertyReportRequired true true true = true := by decide
example : propertyReportRequired true true false = false := by decide
example : propertyReportRequired false true true = false := by decide

/- 原文
第三十四条　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报。
市、县（区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密。
-/

/- 市、县（区）人民政府对不文明行为的投诉举报。市、县（区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，及时查处、反馈结果，并为投诉人、举报人保密。 -/
def confidentialityRequired (uncivilConduct complaintReceived reportReceived : Bool) : Bool :=
  uncivilConduct && (complaintReceived || reportReceived)

theorem complaintOrReportTriggersConfidentiality
    (uncivilConduct complaintReceived reportReceived : Bool)
    (hConduct : uncivilConduct = true)
    (hSubmission : complaintReceived = true ∨ reportReceived = true) :
    confidentialityRequired uncivilConduct complaintReceived reportReceived = true := by
  rcases hSubmission with hComplaint | hReport
  · simp [confidentialityRequired, hConduct, hComplaint]
  · simp [confidentialityRequired, hConduct, hReport]

example : confidentialityRequired true true false = true := by decide
example : confidentialityRequired true false true = true := by decide
example : confidentialityRequired true false false = false := by decide
example : confidentialityRequired false true true = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市文明行为促进条例»

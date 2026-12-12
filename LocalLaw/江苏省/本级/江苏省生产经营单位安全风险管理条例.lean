import Std

/- 《江苏省生产经营单位安全风险管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-05-29，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
-/

namespace LocalLaw.«江苏省».«本级».«江苏省生产经营单位安全风险管理条例»

/- 原文
第七条　生产经营单位是安全风险管理的责任主体，应当将安全风险辨识、评估和管控作为安全生产管理的重要内容，并将其纳入本单位全员安全生产责任制，加强监督考核。
生产经营单位主要负责人对本单位安全风险管理全面负责。其他负责人对职责范围内的安全风险管理工作负责。
生产经营单位向职工大会或者职工代表大会报告安全生产工作，应当包括安全风险辨识、评估和管控情况。
-/

/- 第三款。生产经营单位向职工大会或职工代表大会报告安全生产工作时，报告应当包括风险辨识、评估及管控情况。 -/
def staffReportComplies
    (toStaffAssembly toStaffRepresentatives identification assessment management : Bool) : Bool :=
  !(toStaffAssembly || toStaffRepresentatives) || (identification && assessment && management)

theorem staffReportRequiresAssessment (identification management : Bool) :
    staffReportComplies true false identification false management = false ∧
    staffReportComplies false true identification false management = false := by
  cases identification <;> cases management <;> decide

example : staffReportComplies true false true true true = true := by decide
example : staffReportComplies false true true true false = false := by decide

/- 原文
第十五条　生产经营单位应当按照要求填报较大以上安全风险信息；没有较大以上安全风险的，也应当按照要求进行确认。
生产经营单位主要负责人对本单位填报的安全风险信息的真实性、准确性负责，并签署安全风险报告承诺书，在填报安全风险信息时一并提交。
-/

/- 第一款。有较大以上安全风险的单位应按要求填报信息，没有该等级风险的单位也应按要求确认。 -/
def reportingObligationMet (hasReportableRisk filedAsRequired confirmedAsRequired : Bool) : Bool :=
  if hasReportableRisk then filedAsRequired else confirmedAsRequired

theorem absenceRequiresConfirmation (filedAsRequired : Bool) :
    reportingObligationMet false filedAsRequired false = false := by
  rfl

example : reportingObligationMet false false true = true := by decide
example : reportingObligationMet true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省生产经营单位安全风险管理条例»

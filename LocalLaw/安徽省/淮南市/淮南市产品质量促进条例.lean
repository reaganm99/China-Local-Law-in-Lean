import Std

/- 《淮南市产品质量促进条例》
淮南市人民代表大会常务委员会 · 索引公布日 2025-12-15，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市产品质量促进条例»

/- 原文
第二十四条　市和县、区人民政府及其有关部门应当采取下列措施，加强产品质量监测、预警和处置：
（一）利用大数据平台，强化质量舆情研判，完善重要产品追溯体系；
（二）加强疫苗、药品、特种设备、危险化学品等重点领域产品质量监管；
（三）选择部分医院、学校、商场等重点场所设立缺陷产品伤害风险监测点，做好缺陷产品召回相关工作；
（四）建立健全企业重大质量事故报告制度，依法开展质量安全事故上报、应急处置、调查处理、案件移送等工作。
-/

/- 市、县、区人民政府及其有关部门的产品质量行政职责。利用大数据平台研判质量舆情并完善重要产品追溯体系，加强重点领域产品质量监管，选择重点场所设风险监测点并做好缺陷产品召回工作，健全重大质量事故报告制度并依法上报、应急处置、调查处理及移送案件。重点领域及场所按行政类别抽象。 -/
structure ProductQualityMeasures where
  bigDataUsedForQualityPublicOpinionAnalysis : Bool
  majorProductTraceabilityImproved : Bool
  oversightInPriorityProductSectorsStrengthened : Bool
  defectInjuryRiskSitesSetUpInSelectedKeyLocations : Bool
  defectiveProductRecallWorkCarriedOut : Bool
  majorEnterpriseAccidentReportingSystemImproved : Bool
  accidentsReportedLawfully : Bool
  emergencyResponseCarriedOutLawfully : Bool
  investigationAndHandlingConductedLawfully : Bool
  casesReferredLawfully : Bool

def accidentReportingAndResponseComplete (measures : ProductQualityMeasures) : Bool :=
  measures.majorEnterpriseAccidentReportingSystemImproved &&
    measures.accidentsReportedLawfully &&
    measures.emergencyResponseCarriedOutLawfully &&
    measures.investigationAndHandlingConductedLawfully &&
    measures.casesReferredLawfully

def productQualityMeasuresComplete (measures : ProductQualityMeasures) : Bool :=
  measures.bigDataUsedForQualityPublicOpinionAnalysis &&
    measures.majorProductTraceabilityImproved &&
    measures.oversightInPriorityProductSectorsStrengthened &&
    measures.defectInjuryRiskSitesSetUpInSelectedKeyLocations &&
    measures.defectiveProductRecallWorkCarriedOut &&
    accidentReportingAndResponseComplete measures

theorem productQualityMeasuresRequireAccidentResponse (measures : ProductQualityMeasures)
    (analysis : measures.bigDataUsedForQualityPublicOpinionAnalysis = true)
    (trace : measures.majorProductTraceabilityImproved = true)
    (oversight : measures.oversightInPriorityProductSectorsStrengthened = true)
    (monitoring : measures.defectInjuryRiskSitesSetUpInSelectedKeyLocations = true)
    (recall : measures.defectiveProductRecallWorkCarriedOut = true) :
    productQualityMeasuresComplete measures = true ↔
      accidentReportingAndResponseComplete measures = true := by
  simp [productQualityMeasuresComplete, analysis, trace, oversight, monitoring, recall]

example : productQualityMeasuresComplete
    ⟨true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : productQualityMeasuresComplete
    ⟨true, true, true, true, true, true, true, true, true, false⟩ = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市产品质量促进条例»

import Std

/- 《重庆市艾滋病防治条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
-/

namespace LocalLaw.«重庆市».«本级».«重庆市艾滋病防治条例»

/- 原文
第五条　卫生健康部门牵头组织协调艾滋病疫情应对工作，负责艾滋病医疗救治的组织指导工作。
疾病预防控制部门负责艾滋病预防、控制的组织指导工作，开展艾滋病疫情应对相关工作，并承担艾滋病防治工作协调机制的具体工作。
教育、公安、民政、司法行政、人力资源社会保障、住房城乡建设、农业农村、商务、文化旅游、市场监管、药品监管、医疗保障、海关等部门和单位，在各自职责范围内负责艾滋病防治及其监督管理工作。
-/

/- 部门行政职责。卫生健康部门牵头疫情应对并组织指导医疗救治，疾控部门组织指导预防控制并承担协调机制工作，其他部门依职防治监管。 -/
def hivAdministrativeResponsibilities (healthCoordinatesResponse healthOrganizesMedicalServices diseaseControlOrganizesPrevention diseaseControlParticipatesInResponse diseaseControlRunsCoordinationMechanism otherDepartmentsOperateWithinRemits : Bool) : Bool :=
  healthCoordinatesResponse && healthOrganizesMedicalServices && diseaseControlOrganizesPrevention && diseaseControlParticipatesInResponse && diseaseControlRunsCoordinationMechanism && otherDepartmentsOperateWithinRemits

theorem hivAdministrativeResponsibilitiesIff (healthCoordinatesResponse healthOrganizesMedicalServices diseaseControlOrganizesPrevention diseaseControlParticipatesInResponse diseaseControlRunsCoordinationMechanism otherDepartmentsOperateWithinRemits : Bool) :
    hivAdministrativeResponsibilities healthCoordinatesResponse healthOrganizesMedicalServices diseaseControlOrganizesPrevention diseaseControlParticipatesInResponse diseaseControlRunsCoordinationMechanism otherDepartmentsOperateWithinRemits = true ↔ healthCoordinatesResponse = true ∧ healthOrganizesMedicalServices = true ∧ diseaseControlOrganizesPrevention = true ∧ diseaseControlParticipatesInResponse = true ∧ diseaseControlRunsCoordinationMechanism = true ∧ otherDepartmentsOperateWithinRemits = true := by
  simp [hivAdministrativeResponsibilities, Bool.and_eq_true, and_assoc]

example : hivAdministrativeResponsibilities true true true true true true = true := by decide
example : hivAdministrativeResponsibilities false true true true true true = false := by decide
example : hivAdministrativeResponsibilities true false true true true true = false := by decide
example : hivAdministrativeResponsibilities true true false true true true = false := by decide
example : hivAdministrativeResponsibilities true true true false true true = false := by decide
example : hivAdministrativeResponsibilities true true true true false true = false := by decide
example : hivAdministrativeResponsibilities true true true true true false = false := by decide

/- 原文
第二十七条　采供血机构、医疗机构、血液制品生产单位不得采集、使用未经艾滋病核酸检测、核查或者检测结果为阳性的血液、血浆及其制品和体液，卫生健康部门应当加强管理和监督。
-/

/- 禁止采集使用及监管。所列机构不得采集使用检测核查不符合要求或检测阳性的血液等，卫生健康部门加强监管。模型核对行政合规状态。 -/
def hivCollectionOrUseBanned (coveredActorAndMaterial verifiedAsRequired positiveResult : Bool) : Bool :=
  coveredActorAndMaterial && (!verifiedAsRequired || positiveResult)
def hivHealthOversightComplies (management oversight : Bool) : Bool := management && oversight
theorem hivScreeningAdministrativeProhibition (verifiedAsRequired positiveResult : Bool) :
    hivCollectionOrUseBanned true verifiedAsRequired positiveResult = true ↔
    verifiedAsRequired = false ∨ positiveResult = true := by
  cases verifiedAsRequired <;> cases positiveResult <;> decide
example : hivCollectionOrUseBanned true false false = true := by decide
example : hivCollectionOrUseBanned true true false = false := by decide

/- 原文
第三十四条　开展艾滋病检测的医疗卫生机构和海关对检测发现的感染者和病人，应当及时向属地区县（自治县）疾病预防控制机构报告疫情，提供结果告知、咨询和抗病毒治疗转介等服务，必要时提供医学指导和心理支持，并协助完成流行病学调查和随访建档。
-/

/- 属地报告与服务。检测机构及海关发现感染者和病人后须及时向属地县级疾控报告并开展通知、咨询、转介和协作，需要时提供医学指导和心理支持。 -/
def hivDetectedCaseAdministration (coveredHealthFacilityOrCustoms identifiedCase promptLocalCountyReport resultNotification counselling treatmentReferral assistsInvestigation assistsFollowUpFile guidanceAndSupportWhereNecessary : Bool) : Bool :=
  !(coveredHealthFacilityOrCustoms && identifiedCase) || (promptLocalCountyReport && resultNotification && counselling && treatmentReferral && assistsInvestigation && assistsFollowUpFile && guidanceAndSupportWhereNecessary)
theorem hivDetectedCaseAdministrationRequired (promptLocalCountyReport resultNotification counselling treatmentReferral assistsInvestigation assistsFollowUpFile guidanceAndSupportWhereNecessary : Bool) :
    hivDetectedCaseAdministration true true promptLocalCountyReport resultNotification counselling treatmentReferral assistsInvestigation assistsFollowUpFile guidanceAndSupportWhereNecessary = true ↔ promptLocalCountyReport = true ∧ resultNotification = true ∧ counselling = true ∧ treatmentReferral = true ∧ assistsInvestigation = true ∧ assistsFollowUpFile = true ∧ guidanceAndSupportWhereNecessary = true := by
  simp [hivDetectedCaseAdministration, Bool.and_eq_true, and_assoc]
example : hivDetectedCaseAdministration true true true true true true true true true = true := by decide
example : hivDetectedCaseAdministration true true false true true true true true true = false := by decide

/- 原文
第四十三条　医疗保障部门按照职责，做好下列工作：
（一）将抗艾滋病病毒药品及相关诊疗服务项目按规定纳入基本医疗保险有关目录；
（二）将艾滋病机会性感染按规定纳入基本医疗保险门诊特殊疾病；
（三）将符合条件的感染者和病人按规定纳入基本医疗保险、大病保险和医疗救助范围；
（四）做好艾滋病医疗保障与市级艾滋病公共卫生相关项目的衔接。
-/

/- 医保部门职责。按规定落实药品和服务目录、门诊特殊疾病、符合条件者参保及救助，并衔接公共卫生项目。 -/
def hivHealthCoverageAdministration (requiredDrugsAndServicesListed opportunisticInfectionsClassifiedWhereRequired eligibleCasesInBasicMajorIllnessAndAssistance coordinatesMunicipalPublicHealthProjects : Bool) : Bool :=
  requiredDrugsAndServicesListed && opportunisticInfectionsClassifiedWhereRequired && eligibleCasesInBasicMajorIllnessAndAssistance && coordinatesMunicipalPublicHealthProjects

theorem hivHealthCoverageAdministrationIff (requiredDrugsAndServicesListed opportunisticInfectionsClassifiedWhereRequired eligibleCasesInBasicMajorIllnessAndAssistance coordinatesMunicipalPublicHealthProjects : Bool) :
    hivHealthCoverageAdministration requiredDrugsAndServicesListed opportunisticInfectionsClassifiedWhereRequired eligibleCasesInBasicMajorIllnessAndAssistance coordinatesMunicipalPublicHealthProjects = true ↔ requiredDrugsAndServicesListed = true ∧ opportunisticInfectionsClassifiedWhereRequired = true ∧ eligibleCasesInBasicMajorIllnessAndAssistance = true ∧ coordinatesMunicipalPublicHealthProjects = true := by
  simp [hivHealthCoverageAdministration, Bool.and_eq_true, and_assoc]

example : hivHealthCoverageAdministration true true true true = true := by decide
example : hivHealthCoverageAdministration false true true true = false := by decide
example : hivHealthCoverageAdministration true false true true = false := by decide
example : hivHealthCoverageAdministration true true false true = false := by decide
example : hivHealthCoverageAdministration true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市艾滋病防治条例»

import Std

/- 《黑龙江省企业事业单位公开管理条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e63ab7255b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省企业事业单位公开管理条例»

/- 原文
第八条　国有、集体企业及其控股的混合所有制企业以外的其他企业下列事项应当公开：
（一）规章制度；
（二）辞退和处分职工的情况及理由；
（三）职工养老、医疗等社会保障基金的缴纳情况；
（四）劳动、安全、卫生保护情况；
（五）集体合同和工资集体协议的签订、续订、变更和履行情况；
（六）涉及职工合法权益的其他事项；
（七）企业经营者和工会经协商同意公开的其他事项。
-/

/- 第七项。其他企业的其他事项，经经营者与工会协商同意公开的，应当公开，公开仍受第四条保密原则约束 -/
def agreedMatterDisclosure (otherEnterprise agreedAfterConsultation
    disclosureAllowed : Bool) : Bool :=
  otherEnterprise && agreedAfterConsultation && disclosureAllowed

theorem disclosureRequiresConsultationAgreement (otherEnterprise agreed allowed : Bool)
    (h : agreedMatterDisclosure otherEnterprise agreed allowed = true) : agreed = true := by
  cases agreed
  · simp [agreedMatterDisclosure] at h
  · rfl

example : agreedMatterDisclosure true true true = true := by decide
example : agreedMatterDisclosure true false true = false := by decide
example : agreedMatterDisclosure true true false = false := by decide

/- 原文
第九条　国有、集体企业及其控股的混合所有制企业应当成立由有关领导人员组成的公开管理领导小组，负责公开管理的组织领导工作
;
应当成立由内部有关部门人员和职工代表组成的公开管理监督小组，负责组织职工对公开管理工作进行评议和检查等监督工作。
-/

/- 两个小组及其组成。国有、集体企业及其控股的混合所有制企业应设置由有关领导人员组成的领导小组和由内部有关部门人员及职工代表组成的监督小组 -/
def groupsComply (covered leadershipEstablished leadersOnLeadership
    supervisionEstablished departmentStaffOnSupervision workersOnSupervision : Bool) : Bool :=
  !covered || (leadershipEstablished && leadersOnLeadership && supervisionEstablished &&
    departmentStaffOnSupervision && workersOnSupervision)

theorem coveredEnterpriseNeedsWorkerRepresentatives (leadership leaders supervision staff : Bool) :
    groupsComply true leadership leaders supervision staff false = false := by
  simp [groupsComply]

example : groupsComply true true true true true true = true := by decide
example : groupsComply true true true true true false = false := by decide

/- 原文
第十条　国有、集体企业及其控股的混合所有制企业以外的其他企业和教育、科技、文化、卫生、体育等事业单位，应当结合单位的实际确定相应的公开管理组织机构或者管理人员。
-/

/- 机构或管理人员。其他企业及事业单位应结合实际确定公开管理组织机构或者管理人员 -/
inductive DisclosureUnit where
  | stateCollectiveOrControlled | otherEnterprise | publicInstitution

def designationComplies (unit : DisclosureUnit)
    (appropriateBody appropriateStaff : Bool) : Bool :=
  match unit with
  | .stateCollectiveOrControlled => true
  | .otherEnterprise | .publicInstitution => appropriateBody || appropriateStaff

theorem designatedStaffCanSatisfyArticle (unit : DisclosureUnit) :
    designationComplies unit false true = true := by
  cases unit <;> decide

example : designationComplies .publicInstitution false true = true := by decide
example : designationComplies .otherEnterprise false false = false := by decide

/- 原文
第十五条　省、市（地）、县（市、区）公开管理的机构对违反本条例规定，不实行公开管理或者搞假公开的，责令限期改正；拒不改正的，可以对其法定代表人或者主要负责人通报批评；情节严重的，可以建议主管部门给予相关责任人行政或者纪律处分，并取消单位和相关责任人当年评选先进、授予荣誉称号的资格。
-/

/- 责令改正和后续处理。违反条例且不实行公开管理或搞假公开时责令限期改正，拒不改正的可通报批评，情节严重的可建议主管部门给予处分，并取消当年有关评优授荣资格 -/
structure DisclosureEnforcement where
  correctionOrderRequired : Bool
  criticismPermitted : Bool
  disciplineRecommendationPermitted : Bool
  currentYearHonorsDisqualificationRequired : Bool

def disclosureEnforcement (violatesRegulation omitsDisclosure fakeDisclosure
    refusesCorrection serious : Bool) : DisclosureEnforcement :=
  let covered := violatesRegulation && (omitsDisclosure || fakeDisclosure)
  ⟨covered, covered && refusesCorrection, covered && serious, covered && serious⟩

theorem criticismRequiresRefusalToCorrect (violation omission fake serious : Bool) :
    (disclosureEnforcement violation omission fake false serious).criticismPermitted = false := by
  simp [disclosureEnforcement]

example : (disclosureEnforcement true false true true true).criticismPermitted = true := by decide
example : (disclosureEnforcement true true false false false).criticismPermitted = false := by decide
example : (disclosureEnforcement true false true false true).currentYearHonorsDisqualificationRequired =
    true := by decide
example : (disclosureEnforcement true true false true false).disciplineRecommendationPermitted =
    false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省企业事业单位公开管理条例»

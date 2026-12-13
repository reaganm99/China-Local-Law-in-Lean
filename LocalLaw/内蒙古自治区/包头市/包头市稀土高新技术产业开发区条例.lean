import Std

/- 《包头市稀土高新技术产业开发区条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e658f8257a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市稀土高新技术产业开发区条例»

/- 原文
第十二条　开发区管委会可以在机构编制部门核定的机构、人员编制总额内设立内设机构，进行人员调配，并报市机构编制部门备案。
开发区管委会的内设机构，在开发区新建区内行使包头市人民政府相应工作部门的职能。
-/

/- 内设机构及人员编制。管委会设立内设机构或调配人员须在核定的机构及人员编制总额内并向市机构编制部门备案 -/
def internalOrganizationCompliant (organizationCount organizationLimit staffCount staffLimit : Nat)
    (filedWithMunicipalAuthority : Bool) : Prop :=
  organizationCount ≤ organizationLimit ∧ staffCount ≤ staffLimit ∧
    filedWithMunicipalAuthority = true

theorem staffOverLimitFails (orgs orgLimit staff staffLimit : Nat) (filed : Bool)
    (excess : staffLimit < staff) :
    ¬ internalOrganizationCompliant orgs orgLimit staff staffLimit filed := by
  intro compliant
  exact (Nat.not_le_of_gt excess) compliant.2.1

example : internalOrganizationCompliant 2 2 4 4 true := by
  unfold internalOrganizationCompliant
  decide
example : ¬ internalOrganizationCompliant 2 2 4 4 false := by
  unfold internalOrganizationCompliant
  decide

/- 原文
第十七条　开发区的企业申报高新技术企业，应当向开发区管委会提出申请，经初评并报自治区人民政府科技主管部门认定批准后，方可获得高新技术企业资格。
-/

/- 高新技术企业资格认定。开发区企业经向管委会申请、初评、上报并由自治区政府科技主管部门认定批准后方可获得资格 -/
def qualificationProcedureComplete (enterpriseInZone appliedToCommittee passedPreliminaryReview
    submittedToRegionalScienceAuthority approvedByRegionalScienceAuthority : Bool) : Bool :=
  enterpriseInZone && appliedToCommittee && passedPreliminaryReview &&
    submittedToRegionalScienceAuthority && approvedByRegionalScienceAuthority

theorem approvalRemainsNecessary (inZone applied passed submitted : Bool) :
    qualificationProcedureComplete inZone applied passed submitted false = false := by
  simp [qualificationProcedureComplete]

example : qualificationProcedureComplete true true true true true = true := by decide
example : qualificationProcedureComplete true true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市稀土高新技术产业开发区条例»

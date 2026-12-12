import Std

/- 《广西壮族自治区科学技术协会条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区科学技术协会条例»

/- 原文
第十一条　科协可以接受国家机关或者有关部门的委托，推荐或者组织相关学科的专家、学者承担科学技术项目的论证、咨询，参与成果鉴定、自然灾害损失评估、技术标准制定与修改等事务。
-/

/- 受托推荐或组织专家参与列举事务。科协受国家机关或者有关部门委托，可以推荐或者组织相关学科专家、学者参加本条列举的科技事务。 -/
inductive ScienceAffair where
  | projectReview | consultation | appraisal | disasterLossAssessment
  | standardDrafting | standardRevision | other
  deriving DecidableEq

def mayRecommendOrOrganize (agencyCommission departmentCommission relevant : Bool)
    (affair : ScienceAffair) : Bool :=
  (agencyCommission || departmentCommission) && relevant && decide (affair ≠ .other)

theorem commissionedStandardsWorkPermitted (agency department : Bool)
    (commission : (agency || department) = true) :
    mayRecommendOrOrganize agency department true .standardDrafting = true ∧
    mayRecommendOrOrganize agency department true .standardRevision = true := by
  simp [mayRecommendOrOrganize, commission]

example : mayRecommendOrOrganize false true true .consultation = true := by decide
example : mayRecommendOrOrganize false false true .appraisal = false := by decide
example : mayRecommendOrOrganize true false false .projectReview = false := by decide

/- 原文
第十六条　县级以上科协的建立或者变更，须经同级科协代表大会讨论通过，并依法办理有关手续后，报上一级科协备案。
-/

/- 县级以上科协建立或变更的备案程序。县级以上科协建立或者变更，应经同级科协代表大会讨论通过并依法办理有关手续后，再报上一级科协备案。 -/
def readyToFileWithUpperAssociation (countyOrAbove establishmentOrChange
    congressApproved proceduresCompleted : Bool) : Bool :=
  countyOrAbove && establishmentOrChange && congressApproved && proceduresCompleted

theorem filingReadinessRequiresProcedures (level change approval completed : Bool)
    (h : readyToFileWithUpperAssociation level change approval completed = true) :
    completed = true := by
  have conditions : ((level = true ∧ change = true) ∧ approval = true) ∧ completed = true := by
    simpa [readyToFileWithUpperAssociation, Bool.and_eq_true] using h
  exact conditions.2

example : readyToFileWithUpperAssociation true true true true = true := by decide
example : readyToFileWithUpperAssociation true true true false = false := by decide
example : readyToFileWithUpperAssociation true true false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区科学技术协会条例»

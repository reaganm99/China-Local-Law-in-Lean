import Std

/- 《杭州市慈善促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市慈善促进条例»

/- 原文
第二十二条　民政部门和金融监管部门根据各自法定职责，联合或者委托第三方机构对慈善信托的规范管理、慈善目的实现和慈善信托财产的运用效益等进行评估，公开评估结果，加强评估结果运用。
-/

/- 慈善信托评估方式及评估要求。民政部门和金融监管部门按各自法定职责联合或委托第三方评估，并公开结果、加强运用 -/
def meetsAssessmentRequirements (withinDuties joint delegated disclosed applied : Bool) : Bool :=
  withinDuties && (joint || delegated) && disclosed && applied

theorem assessmentSatisfiesBothFollowUpRequirements
    (withinDuties joint delegated disclosed applied : Bool)
    (h : meetsAssessmentRequirements withinDuties joint delegated disclosed applied = true) :
    disclosed = true ∧ applied = true := by
  simp [meetsAssessmentRequirements, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : meetsAssessmentRequirements true false true true true = true := by decide
example : meetsAssessmentRequirements true true false false true = false := by decide
example : meetsAssessmentRequirements true true false true false = false := by decide

/- 原文
第二十三条　民政部门和财政、税务、公安、市场监督管理、金融监管等部门应当依法加强对慈善组织、慈善活动的监督管理。
发展和改革部门应当会同民政部门依法将慈善组织及其负责人、慈善信托的受托人信用情况纳入公共信用信息服务平台。
-/

/- 第二款信用信息纳入公共信用信息服务平台的对象及协作要求。发展和改革部门应会同民政部门依法纳入慈善组织及其负责人、慈善信托受托人的信用情况 -/
inductive CreditSubject where
  | organization
  | organizationHead
  | charitableTrustTrustee
  | other

def meetsCreditInclusionRequirements (subject : CreditSubject)
    (coordinated includedLawfully : Bool) : Bool :=
  match subject with
  | .organization | .organizationHead | .charitableTrustTrustee =>
    coordinated && includedLawfully
  | .other => false

theorem coveredCreditSubjectsRequireCoordination (subject : CreditSubject)
    (coordinated includedLawfully : Bool)
    (h : meetsCreditInclusionRequirements subject coordinated includedLawfully = true) :
    coordinated = true ∧ includedLawfully = true := by
  cases subject <;> simp [meetsCreditInclusionRequirements, Bool.and_eq_true] at h
  all_goals exact h

example : meetsCreditInclusionRequirements .charitableTrustTrustee true true = true := by decide
example : meetsCreditInclusionRequirements .organizationHead false true = false := by decide
example : meetsCreditInclusionRequirements .other true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市慈善促进条例»

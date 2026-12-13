import Std

/- 《大连市医疗纠纷预防和处理条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-08-02，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市医疗纠纷预防和处理条例»

/- 原文
第二十四条　医疗纠纷人民调解委员会获悉医疗机构内发生重大医疗纠纷，可以指派人民调解员赶赴纠纷现场，主动引导医患双方申请人民调解。
-/

/- 重大纠纷的人民调解指派程序。委员会获悉医疗机构内发生重大纠纷，才符合本条指派人民调解员到场引导申请的条件 -/
def MayAssignOnSiteMediator (committeeInformed insideInstitution majorDispute : Bool) : Prop :=
  committeeInformed = true ∧ insideInstitution = true ∧ majorDispute = true

theorem on_site_assignment_requires_institution_location (informed major : Bool) :
    ¬ MayAssignOnSiteMediator informed false major := by
  simp [MayAssignOnSiteMediator]

example : MayAssignOnSiteMediator true true true := by
  simp [MayAssignOnSiteMediator]

example : ¬ MayAssignOnSiteMediator true true false := by
  simp [MayAssignOnSiteMediator]

/- 原文
第二十六条　申请医疗纠纷行政调解的，医患双方应当参照本条例第二十三条的规定向医疗纠纷发生地的区（市）县人民政府卫生健康主管部门提出申请。
-/

/- 行政调解申请机关和地域。行政调解须向医疗纠纷发生地的区（市）县政府卫生健康主管部门申请，程序另参照第二十三条 -/
def AdministrativeMediationRecipient (districtCountyHealthDepartment atDisputeLocation : Bool) :
    Prop :=
  districtCountyHealthDepartment = true ∧ atDisputeLocation = true

theorem administrative_mediation_requires_dispute_location (healthDepartment : Bool) :
    ¬ AdministrativeMediationRecipient healthDepartment false := by
  simp [AdministrativeMediationRecipient]

example : AdministrativeMediationRecipient true true := by
  simp [AdministrativeMediationRecipient]

example : ¬ AdministrativeMediationRecipient false true := by
  simp [AdministrativeMediationRecipient]

end LocalLaw.«辽宁省».«大连市».«大连市医疗纠纷预防和处理条例»

import Std

/- 《宁夏回族自治区生态环境教育条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生态环境教育条例»

/- 原文
第二十一条　实行排污许可重点管理的单位和新建项目单位的负责人，应当每年接受不少于一次的生态环境主管部门组织的生态环境教育培训。
企业生态环境保护设施运行管理人员应当接受生态环境、人力资源社会保障部门组织的生态环境教育培训。
-/

/- 第一款年度培训。重点排污许可管理单位或新建项目单位负责人每年须参加至少一次主管部门组织的培训。 -/
def annualTrainingMet (priorityPermit newProject : Bool) (departmentSessions : Nat) : Prop :=
  (priorityPermit = true ∨ newProject = true) → 1 ≤ departmentSessions
theorem annualTrainingRejectsZero (priorityPermit newProject : Bool)
    (covered : priorityPermit = true ∨ newProject = true) :
    ¬ annualTrainingMet priorityPermit newProject 0 := by
  intro compliant
  exact (by decide : ¬ (1 ≤ (0 : Nat))) (compliant covered)
example : annualTrainingMet false true 1 := by
  unfold annualTrainingMet
  decide
example : ¬ annualTrainingMet true false 0 := by
  apply annualTrainingRejectsZero
  exact Or.inl rfl

/- 原文
第二十六条　县级以上人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当将生态环境教育工作情况纳入报告内容，接受监督检查。
-/

/- 年度报告范围与内容。县级以上人民政府每年向本级人大或其常委会报告生态环境状况和目标完成情况时，应纳入生态环境教育工作情况。 -/
inductive ReportRecipient where
  | sameLevelCongress | sameLevelStandingCommittee | other
  deriving DecidableEq
def educationReportMet (countyOrAbove : Bool) (recipient : ReportRecipient)
    (annualStatusAndGoals includesEducation : Bool) : Prop :=
  (countyOrAbove = true ∧ annualStatusAndGoals = true ∧
    (recipient = .sameLevelCongress ∨ recipient = .sameLevelStandingCommittee)) →
      includesEducation = true
theorem standingCommitteeReportMustIncludeEducation :
    ¬ educationReportMet true .sameLevelStandingCommittee true false := by
  unfold educationReportMet
  decide
example : educationReportMet true .sameLevelCongress true true := by
  unfold educationReportMet
  decide
example : ¬ educationReportMet true .sameLevelCongress true false := by
  unfold educationReportMet
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生态环境教育条例»

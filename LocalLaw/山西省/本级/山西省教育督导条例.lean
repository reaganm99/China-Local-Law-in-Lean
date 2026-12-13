import Std

/- 《山西省教育督导条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-07-22，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
-/

namespace LocalLaw.«山西省».«本级».«山西省教育督导条例»

/- 原文
第十条　兼职督学的通信、交通、食宿、劳务等教育督导工作费用，由组织实施教育督导的机构承担。
-/

/- 兼职督学的教育督导工作费用。兼职督学因教育督导工作产生的通信、交通、食宿、劳务等费用，由组织实施教育督导的机构承担 -/
def organizerPaysExpense (partTimeSupervisor educationSupervisionExpense : Bool) : Bool :=
  partTimeSupervisor && educationSupervisionExpense

theorem organizerPaysPartTimeExpense (partTimeSupervisor educationSupervisionExpense : Bool) :
    organizerPaysExpense partTimeSupervisor educationSupervisionExpense = true ↔
      partTimeSupervisor = true ∧ educationSupervisionExpense = true := by
  cases partTimeSupervisor <;> cases educationSupervisionExpense <;> decide

example : organizerPaysExpense true true = true := rfl
example : organizerPaysExpense true false = false := rfl
example : organizerPaysExpense false true = false := rfl

/- 原文
第二十四条　督导报告应当作为县级以上人民政府或者相关主管部门考核、评价被督导单位以及考核、奖惩其主要负责人的重要依据。
-/

/- 督导报告作为考核评价及奖惩的重要依据。县级以上人民政府或相关主管部门在考核评价被督导单位、考核奖惩其主要负责人时，应当将督导报告作为重要依据 -/
def usesReportAsImportantBasis (countyOrHigherGovernment competentDepartment
    unitEvaluation principalAssessmentOrRewardDiscipline : Bool) : Bool :=
  (countyOrHigherGovernment || competentDepartment) &&
    (unitEvaluation || principalAssessmentOrRewardDiscipline)

theorem departmentUsesReportForPrincipal (countyOrHigherGovernment unitEvaluation : Bool) :
    usesReportAsImportantBasis countyOrHigherGovernment true unitEvaluation true = true := by
  cases countyOrHigherGovernment <;> cases unitEvaluation <;> rfl

example : usesReportAsImportantBasis true false true false = true := rfl
example : usesReportAsImportantBasis false true false true = true := rfl
example : usesReportAsImportantBasis false false false true = false := rfl
example : usesReportAsImportantBasis true false false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省教育督导条例»

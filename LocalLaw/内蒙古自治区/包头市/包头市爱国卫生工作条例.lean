import Std

/- 《包头市爱国卫生工作条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282281a96475
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市爱国卫生工作条例»

/- 原文
第十八条　苏木乡镇人民政府、街道办事处以及嘎查村民委员会、居民委员会、社区工作站应当在所辖区域内，设置健康教育宣传栏，通过各种形式向居民普及卫生与健康教育知识。
-/

/- 所辖区域内的健康教育宣传栏。本条列举的基层机关和组织应当在所辖区域内设置健康教育宣传栏。 -/
inductive OutreachBody where
  | sumuTownshipGovernment | subdistrictOffice | gachaaVillageCommittee
  | residentsCommittee | communityWorkStation | other

def listedOutreachBody : OutreachBody → Bool
  | .sumuTownshipGovernment | .subdistrictOffice | .gachaaVillageCommittee
  | .residentsCommittee | .communityWorkStation => true
  | .other => false

def boardDutyApplies (body : OutreachBody) (withinJurisdiction : Bool) : Bool :=
  listedOutreachBody body && withinJurisdiction

theorem healthEducationBoardWithinJurisdiction (body : OutreachBody) (withinJurisdiction : Bool) :
    boardDutyApplies body withinJurisdiction = true ↔
      (body = .sumuTownshipGovernment ∨ body = .subdistrictOffice ∨
       body = .gachaaVillageCommittee ∨ body = .residentsCommittee ∨
       body = .communityWorkStation) ∧ withinJurisdiction = true := by
  cases body <;> cases withinJurisdiction <;> simp [boardDutyApplies, listedOutreachBody]

example : boardDutyApplies .subdistrictOffice true = true := rfl
example : boardDutyApplies .communityWorkStation false = false := rfl
example : boardDutyApplies .other true = false := rfl

/- 原文
第二十七条　对于违反爱国卫生有关规定的行为，任何单位和个人有权劝阻，并可以向有关行政管理部门或者爱国卫生工作机构举报。
-/

/- 举报受理渠道。单位和个人可将违反爱国卫生有关规定的行为向有关行政管理部门或者爱国卫生工作机构举报。 -/
inductive ReportRecipient where
  | relevantAdministrativeDepartment | patrioticHealthWorkAgency | other

def listedReportRecipient : ReportRecipient → Bool
  | .relevantAdministrativeDepartment | .patrioticHealthWorkAgency => true
  | .other => false

def mayReportViolation (violatesRelevantRules : Bool) (recipient : ReportRecipient) : Bool :=
  violatesRelevantRules && listedReportRecipient recipient

theorem reportToListedPatrioticHealthRecipients (violatesRelevantRules : Bool)
    (recipient : ReportRecipient) :
    mayReportViolation violatesRelevantRules recipient = true ↔
      violatesRelevantRules = true ∧
      (recipient = .relevantAdministrativeDepartment ∨ recipient = .patrioticHealthWorkAgency) := by
  cases violatesRelevantRules <;> cases recipient <;>
    simp [mayReportViolation, listedReportRecipient]

example : mayReportViolation true .patrioticHealthWorkAgency = true := rfl
example : mayReportViolation true .other = false := rfl
example : mayReportViolation false .relevantAdministrativeDepartment = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市爱国卫生工作条例»

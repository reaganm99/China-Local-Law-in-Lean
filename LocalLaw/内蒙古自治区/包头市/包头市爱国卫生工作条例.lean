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


/- 《包头市爱国卫生工作条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282281a96475
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市爱国卫生工作条例».Extra3

/- 原文
第三条　爱国卫生工作坚持政府组织、属地管理、成员单位分工负责、全民参与、社会监督、统筹协调、科学治理的原则。
-/

/- 爱国卫生工作的一般治理原则。爱国卫生工作的治理安排须贯彻政府组织、属地管理、成员单位分工负责、全民参与、社会监督、统筹协调、科学治理。 -/
inductive SanitationPrinciple where
  | governmentOrganization | territorialManagement | memberResponsibilities
  | publicParticipation | publicOversight | coordination | scienceBased
  deriving DecidableEq

def accountsForPrinciples (principles : List SanitationPrinciple) : Bool :=
  ([.governmentOrganization, .territorialManagement, .memberResponsibilities,
    .publicParticipation, .publicOversight, .coordination, .scienceBased] :
    List SanitationPrinciple).all (fun p => principles.contains p)

theorem public_oversight_required (principles : List SanitationPrinciple)
    (h : SanitationPrinciple.publicOversight ∉ principles) :
    accountsForPrinciples principles = false := by
  simp [accountsForPrinciples, List.all_cons, h]

example : accountsForPrinciples [.governmentOrganization, .territorialManagement,
    .memberResponsibilities, .publicParticipation, .publicOversight,
    .coordination, .scienceBased] = true := by decide
example : accountsForPrinciples [.governmentOrganization, .territorialManagement,
    .memberResponsibilities, .publicParticipation, .coordination, .scienceBased] = false := by decide

/- 原文
第二十一条　市和旗县区爱卫会应当根据本行政区域人口分布、病媒生物密度、传染病流行等情况确定病媒生物重点预防控制地区、场所，提出具体的预防控制目标和要求。
-/

/- 市和旗县区爱卫会的行政工作产出。市和旗县区爱卫会须确定重点地区及场所，并提出具体目标和要求。 -/
inductive CommitteeLevel where
  | city | bannerCountyOrDistrict

def fulfilsDesignationDuty (level : CommitteeLevel) (designatedAreasAndSites
    specificObjectives specificRequirements : Bool) : Bool :=
  match level with
  | .city | .bannerCountyOrDistrict =>
    designatedAreasAndSites && specificObjectives && specificRequirements

theorem specific_requirements_are_necessary (level : CommitteeLevel) :
    fulfilsDesignationDuty level true true false = false := by
  cases level <;> decide

example : fulfilsDesignationDuty .city true true true = true := by decide
example : fulfilsDesignationDuty .bannerCountyOrDistrict true false true = false := by decide

/- 原文
第二十四条　食品生产经营单位、娱乐场所、医院、机场、车站、公园、宾馆、饭店、网吧、商场超市、粮库、集贸市场、单位食堂、集体宿舍、养殖场、建筑工地、废品收购站、垃圾处理场、垃圾转运站、公厕等容易孳生或者栖息病媒生物的场所，应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，进行经常性病媒生物杀灭工作，病媒生物密度应当达到国家规定的标准。
-/

/- 适用场所的制度建设义务。本条所适用的场所应当建立健全病媒生物预防控制制度。 -/
def institutionalDutyMet (coveredSite systemEstablished systemMaintained : Bool) : Bool :=
  !coveredSite || (systemEstablished && systemMaintained)

theorem covered_site_needs_system (systemMaintained : Bool) :
    institutionalDutyMet true false systemMaintained = false := by
  simp [institutionalDutyMet]

example : institutionalDutyMet true true true = true := by decide
example : institutionalDutyMet true true false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市爱国卫生工作条例».Extra3

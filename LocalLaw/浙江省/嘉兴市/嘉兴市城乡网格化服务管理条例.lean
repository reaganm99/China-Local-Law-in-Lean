import Std

/- 《嘉兴市城乡网格化服务管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2024-01-08，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市城乡网格化服务管理条例»

/- 原文
第六条　市网格化服务管理主管部门应当制定网格划分和调整的具体办法，可以根据工作需要在网格内设立微网格。
镇人民政府、街道办事处根据具体办法划分和调整网格、微网格。
其他部门、单位不得在村（社区）另行划分网格、微网格，法律、法规另有规定的除外。
-/

/- 第三款的另行划分限制。其他部门、单位在村或社区另行划分网格、微网格原则上受禁，法律、法规另有规定的除外 -/
def separateDivisionProhibited
    (otherDepartmentOrUnit inVillageOrCommunity statutoryException : Bool) : Bool :=
  otherDepartmentOrUnit && inVillageOrCommunity && !statutoryException

theorem separateDivisionException (otherDepartmentOrUnit inVillageOrCommunity : Bool) :
    separateDivisionProhibited otherDepartmentOrUnit inVillageOrCommunity true = false := by
  simp [separateDivisionProhibited]

example : separateDivisionProhibited true true false = true := rfl
example : separateDivisionProhibited true false false = false := rfl

/- 原文
第二十条　统一招聘的专职网格员纳入村（社区）工作者队伍管理，其薪酬参照村（社区）工作者合理确定。
对表现优秀、成绩突出的专职网格员，可以优先招录为村（社区）工作者；在招聘事业单位或者国有企业工作人员时，同等条件下可以优先考虑。
-/

/- 第二款的两类招聘优先情形。两类优先均要求专职网格员表现优秀、成绩突出，事业单位和国有企业招聘还要求同等条件 -/
inductive GridRecruitmentRoute where
  | communityWorker
  | publicInstitution
  | stateOwnedEnterprise

def gridPriorityAvailable (route : GridRecruitmentRoute)
    (excellentPerformance outstandingResults equalConditions : Bool) : Bool :=
  excellentPerformance && outstandingResults &&
    (match route with
     | .communityWorker => true
     | .publicInstitution | .stateOwnedEnterprise => equalConditions)

theorem institutionalPriorityRequiresEqualConditions (performance results : Bool) :
    gridPriorityAvailable .publicInstitution performance results false = false ∧
      gridPriorityAvailable .stateOwnedEnterprise performance results false = false := by
  simp [gridPriorityAvailable]

example : gridPriorityAvailable .communityWorker true true false = true := rfl
example : gridPriorityAvailable .publicInstitution true true true = true := rfl
example : gridPriorityAvailable .stateOwnedEnterprise true false true = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市城乡网格化服务管理条例»


/- 《嘉兴市城乡网格化服务管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2024-01-08，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市城乡网格化服务管理条例».Extra7

/- 原文
第七条　网格化服务管理人员一般由网格长、专职网格员、兼职网格员、网格指导员、微网格长等组成。
网格长负责并统筹协调网格内的服务管理工作。
专职网格员协助网格长做好信息收集、隐患排查、矛盾调解、走访服务、应急处置、平安宣传等工作。
兼职网格员协助网格长、专职网格员处理网格内日常事务。
网格指导员负责指导、督促、协调、参与网格化服务管理工作。
微网格长承担微网格内的相关任务。
-/

/- 典型人员和职责。本条列举网格长、专兼职网格员、指导员、微网格长及相应职责。 -/
inductive GridRole where
  | chief | fullTimeMember | partTimeMember | advisor | microGridChief
  deriving DecidableEq

inductive GridDuty where
  | overseesAndCoordinates
  | assistsWithInformationRisksMediationVisitsEmergenciesAndOutreach
  | supportsChiefInRoutineMatters
  | supportsFullTimeMemberInRoutineMatters
  | guidesSupervisesCoordinatesAndParticipates
  | handlesMicroGridTasks
  deriving DecidableEq

def listedGridDuties : GridRole → List GridDuty
  | .chief => [.overseesAndCoordinates]
  | .fullTimeMember => [.assistsWithInformationRisksMediationVisitsEmergenciesAndOutreach]
  | .partTimeMember => [.supportsChiefInRoutineMatters, .supportsFullTimeMemberInRoutineMatters]
  | .advisor => [.guidesSupervisesCoordinatesAndParticipates]
  | .microGridChief => [.handlesMicroGridTasks]

theorem partTimeDuties (duty : GridDuty) :
    duty ∈ listedGridDuties .partTimeMember ↔
      duty = .supportsChiefInRoutineMatters ∨ duty = .supportsFullTimeMemberInRoutineMatters := by
  cases duty <;> decide

example : GridDuty.handlesMicroGridTasks ∈ listedGridDuties .microGridChief := by decide
example : GridDuty.overseesAndCoordinates ∉ listedGridDuties .fullTimeMember := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市城乡网格化服务管理条例».Extra7

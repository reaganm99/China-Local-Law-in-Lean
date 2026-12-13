import Std

/- 《盘锦市烟花爆竹燃放管理规定》
盘锦市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市烟花爆竹燃放管理规定»

/- 原文
第一条　本市行政区域内烟花爆竹的燃放活动适用本规定。
-/

/- 地域与事项适用范围。本市行政区域内的相关活动适用本规定 -/
def appliesToActivity (withinCity coveredActivity : Bool) : Bool :=
  withinCity && coveredActivity

theorem outsideCityNotCovered (coveredActivity : Bool) :
    appliesToActivity false coveredActivity = false := by
  rfl

example : appliesToActivity true true = true := by decide
example : appliesToActivity true false = false := by decide

/- 原文
第三条　国家机关、社会团体、企事业单位和其他组织是本单位烟花爆竹燃放管理的责任主体，应当做好本单位燃放烟花爆竹的管理工作。
村（居）民委员会、业主委员会应当协助做好烟花爆竹燃放管理工作，可以就本居住区域有关烟花爆竹燃放事项依法制定规约。
物业服务企业、酒店、宾馆等对服务区域或者责任区域内违法燃放烟花爆竹的行为，应当予以劝阻；劝阻无效的，及时向公安机关报告。
-/

/- 责任主体、社区协助及报告义务。单位承担本单位管理责任，村居民委员会和业委会负有协助义务并可依法制定居住区域规约，服务或责任区域内劝阻无效时及时向公安机关报告 -/
inductive ManagementActor where
  | organization | communityCommittee | ownersCommittee | serviceProvider

def hasInternalManagementDuty : ManagementActor → Bool
  | .organization => true
  | _ => false

def hasCommunityAssistanceDuty : ManagementActor → Bool
  | .communityCommittee | .ownersCommittee => true
  | _ => false

def mayAdoptCommunityRules (actor : ManagementActor)
    (withinResidentialArea lawful : Bool) : Bool :=
  hasCommunityAssistanceDuty actor && withinResidentialArea && lawful

def mustIntervene (actor : ManagementActor) (inAssignedArea violation : Bool) : Bool :=
  match actor with
  | .serviceProvider => inAssignedArea && violation
  | _ => false

def mustPromptlyReportToPolice (actor : ManagementActor)
    (inAssignedArea violation interventionFailed : Bool) : Bool :=
  mustIntervene actor inAssignedArea violation && interventionFailed

theorem unsuccessfulInterventionRequiresReport :
    mustPromptlyReportToPolice .serviceProvider true true true = true := by decide

example : mustPromptlyReportToPolice .serviceProvider true true false = false := by decide
example : mustIntervene .serviceProvider false true = false := by decide
example : hasInternalManagementDuty .organization = true := by decide
example : mayAdoptCommunityRules .ownersCommittee true false = false := by decide

/- 原文
第四条　市、县（区）人民政府和相关部门应当组织开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
广播、电视、报刊、网络等媒体应当开展依法燃放烟花爆竹和移风易俗等公益宣传以及典型案件的报道。
-/

/- 政府部门及媒体的宣传职责。市县区政府和相关部门组织宣传教育，媒体开展公益宣传及典型案件报道 -/
inductive PublicityActor where
  | cityGovernment | countyOrDistrictGovernment | relevantDepartment | media

inductive PublicityDuty where
  | organizeEducation | publicInterestPublicity | reportRepresentativeCases

def publicityDuty : PublicityActor → PublicityDuty → Bool
  | .cityGovernment, .organizeEducation
  | .countyOrDistrictGovernment, .organizeEducation
  | .relevantDepartment, .organizeEducation
  | .media, .publicInterestPublicity
  | .media, .reportRepresentativeCases => true
  | _, _ => false

theorem mediaHasBothCommunicationDuties :
    publicityDuty .media .publicInterestPublicity = true ∧
    publicityDuty .media .reportRepresentativeCases = true := by decide

example : publicityDuty .countyOrDistrictGovernment .organizeEducation = true := by decide
example : publicityDuty .media .organizeEducation = false := by decide

/- 原文
第六条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，依法向公安部门提出申请。受理申请的公安部门依法进行审查，对符合条件的，核发《焰火燃放许可证》。
-/

/- 大型活动申请与受理审查。主办单位依分级管理向公安部门申请，受理申请的公安部门依法审查 -/
inductive ApplicationActor where
  | organizer | receivingPolice | otherAgency

def mustApplyToPolice (actor : ApplicationActor) (largeEvent : Bool) : Bool :=
  match actor with
  | .organizer => largeEvent
  | _ => false

def mustReviewApplication : ApplicationActor → Bool
  | .receivingPolice => true
  | _ => false

theorem reviewAssignedToReceivingPolice :
    mustReviewApplication .receivingPolice = true ∧
    mustReviewApplication .otherAgency = false := by decide

example : mustApplyToPolice .organizer true = true := by decide
example : mustApplyToPolice .otherAgency true = false := by decide

/- 原文
第七条　特殊情况需要对禁止燃放烟花爆竹的时间或者地点进行临时调整的，由市、县（区）人民政府决定并向社会公告。
-/

/- 临时调整的决定和公告程序。特殊情况需要临时调整时，市县区政府决定并向社会公告 -/
inductive AdjustmentAuthority where
  | cityGovernment | countyOrDistrictGovernment | other

def canDecideAdjustment : AdjustmentAuthority → Bool
  | .cityGovernment | .countyOrDistrictGovernment => true
  | .other => false

def meetsTemporaryAdjustmentProcedure
    (authority : AdjustmentAuthority) (specialNeed hasDecision publicNotice : Bool) : Bool :=
  canDecideAdjustment authority && specialNeed && hasDecision && publicNotice

theorem temporaryAdjustmentNeedsPublicNotice
    (authority : AdjustmentAuthority) (specialNeed hasDecision : Bool) :
    meetsTemporaryAdjustmentProcedure authority specialNeed hasDecision false = false := by
  cases authority <;> cases specialNeed <;> cases hasDecision <;> decide

example : meetsTemporaryAdjustmentProcedure .cityGovernment true true true = true := by decide
example : meetsTemporaryAdjustmentProcedure .other true true true = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市烟花爆竹燃放管理规定»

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


/- 《盘锦市烟花爆竹燃放管理规定》
盘锦市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市烟花爆竹燃放管理规定».Extra5

/- 原文
第五条　本市全域范围内实行烟花爆竹限时燃放制度。
农历腊月二十三、除夕至正月初五、正月十五，可以燃放烟花爆竹。
其他时间和市人民政府发布的重污染天气预警期间，禁止燃放烟花爆竹。
-/

/- 全文。本市全域在指定农历日期以外或市政府发布的重污染天气预警期间禁止燃放。日期按所在年实际除夕及有效农历日认定。 -/
inductive LunarDate where
  | twelfthMonth (day : Nat) (isEve : Bool)
  | firstMonth (day : Nat)
  | otherMonth

def withinFestivalWindow : LunarDate → Bool
  | .twelfthMonth day isEve => day == 23 || isEve
  | .firstMonth day => (1 ≤ day && day ≤ 5) || day == 15
  | .otherMonth => false

def fireworksTimeProhibited (inCity cityWarning : Bool) (date : LunarDate) : Bool :=
  inCity && (cityWarning || !withinFestivalWindow date)

theorem warningOverridesCalendar (date : LunarDate) :
    fireworksTimeProhibited true true date = true := rfl

example : fireworksTimeProhibited true false (.firstMonth 5) = false := by decide
example : fireworksTimeProhibited true false (.firstMonth 6) = true := by decide
example : fireworksTimeProhibited true false (.twelfthMonth 29 true) = false := by decide
example : fireworksTimeProhibited true true (.firstMonth 15) = true := by decide
example : fireworksTimeProhibited false true .otherMonth = false := by decide

/- 原文
第八条　下列地点禁止燃放烟花爆竹：
（一）国家机关驻地；
（二）文物保护单位；
（三）车站、码头等交通枢纽，铁路线路安全保护区内；
（四）易燃易爆物品生产、储存单位；
（五）幼儿园、学校、养老机构、医疗机构；
（六）输变电设施安全保护区内；
（七）油田重要设施、苇田、稻田、林地、草原等重点防火区；
（八）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 全文。场所符合任一法定列举类别或由市、县（区）人民政府规定为禁放地点，即适用本条禁令。 -/
structure FireworksSite where
  governmentPremises : Bool := false
  protectedCulturalSite : Bool := false
  transportHub : Bool := false
  railwayProtectionZone : Bool := false
  flammableOrExplosiveProductionOrStorage : Bool := false
  kindergarten : Bool := false
  school : Bool := false
  elderCareInstitution : Bool := false
  medicalInstitution : Bool := false
  powerTransmissionProtectionZone : Bool := false
  keyFirePreventionZone : Bool := false
  designatedByCityGovernment : Bool := false
  designatedByCountyOrDistrictGovernment : Bool := false

def fireworksSiteProhibited (site : FireworksSite) : Bool :=
  site.governmentPremises || site.protectedCulturalSite || site.transportHub ||
  site.railwayProtectionZone || site.flammableOrExplosiveProductionOrStorage ||
  site.kindergarten || site.school || site.elderCareInstitution ||
  site.medicalInstitution || site.powerTransmissionProtectionZone ||
  site.keyFirePreventionZone || site.designatedByCityGovernment ||
  site.designatedByCountyOrDistrictGovernment

theorem schoolIsProhibited :
    fireworksSiteProhibited { school := true } = true := by decide

example : fireworksSiteProhibited { designatedByCountyOrDistrictGovernment := true } = true := by decide
example : fireworksSiteProhibited {} = false := by decide

/- 原文
第九条　燃放烟花爆竹，应当按照燃放说明燃放，不得以危害公共安全和人身、财产安全的方式燃放。
-/

/- 全文。燃放行为必须遵守燃放说明，且方式不得危害公共、人身或财产安全。 -/
def compliesWithFireworksConduct (followsInstructions endangersPublic
    endangersPerson endangersProperty : Bool) : Bool :=
  followsInstructions && !(endangersPublic || endangersPerson || endangersProperty)

theorem propertyDangerDespiteInstructions (publicDanger personDanger : Bool) :
    compliesWithFireworksConduct true publicDanger personDanger true = false := by
  cases publicDanger <;> cases personDanger <;> decide

example : compliesWithFireworksConduct true false false false = true := by decide
example : compliesWithFireworksConduct false false false false = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市烟花爆竹燃放管理规定».Extra5

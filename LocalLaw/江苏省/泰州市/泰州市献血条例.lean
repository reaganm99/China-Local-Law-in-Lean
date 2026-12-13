import Std

/- 《泰州市献血条例》
泰州市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市献血条例»

/- 原文
第六条　市、县级市（区）人民政府应当根据本行政区域医疗水平、临床用血需求、人口数量和结构等情况，制定和下达年度献血计划，动员和组织公民献血，并加强监督考核，对年度献血计划完成情况进行通报。
国家机关、企业事业单位、社会团体、高等学校、村民委员会、居民委员会应当按照年度献血计划，动员和组织本单位、本居住区的适龄公民参加献血，保证年度献血计划的完成。
-/

/- 年度献血计划行政职责。市、县级市（区）人民政府应制定并下达年度计划，动员组织公民献血，加强监督考核并通报计划完成情况。 -/
def annualPlanDutiesFulfilled
    (formulated issued mobilizedAndOrganized oversightAndAssessment completionReported : Bool) : Bool :=
  formulated && issued && mobilizedAndOrganized && oversightAndAssessment && completionReported

theorem missingCompletionReportLeavesDutiesUnfulfilled
    (formulated issued mobilizedAndOrganized oversightAndAssessment : Bool) :
    annualPlanDutiesFulfilled formulated issued mobilizedAndOrganized oversightAndAssessment false = false := by
  simp [annualPlanDutiesFulfilled]

example : annualPlanDutiesFulfilled true true true true true = true := by decide
example : annualPlanDutiesFulfilled true false true true true = false := by decide

/- 原文
第二十九条　公民在采血点献血可以享受免费停车服务。
鼓励商场、影院、餐饮等社会单位为无偿献血者、造血干细胞捐献者提供优惠或者优待服务。
-/

/- 献血免费停车及社会优待。公民在采血点献血可以享受免费停车。鼓励社会单位为无偿献血者或造血干细胞捐献者提供优惠、优待。 -/
def qualifiesForFreeParking (citizen donatedAtSite : Bool) : Bool :=
  citizen && donatedAtSite

def encouragedToOfferPreferentialService
    (socialEntity voluntaryBloodDonor stemCellDonor : Bool) : Bool :=
  socialEntity && (voluntaryBloodDonor || stemCellDonor)

theorem citizenDonatingAtSiteQualifiesForFreeParking :
    qualifiesForFreeParking true true = true := by decide

example : qualifiesForFreeParking true false = false := by decide
example : encouragedToOfferPreferentialService true false true = true := by decide
example : encouragedToOfferPreferentialService true false false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市献血条例»


/- 《泰州市献血条例》
泰州市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市献血条例».Extra2

/- 原文
第二条　本市行政区域内的献血、采血、供血、临床用血及其监督管理活动，适用本条例。
-/

/- 地域及事项范围。限市域内五类活动 -/
inductive BloodActivity where
  | donation | collection | supply | clinicalUse | supervision | other

def appliesToActivity (inCity : Bool) (activity : BloodActivity) : Bool :=
  inCity && match activity with
  | .other => false
  | _ => true

theorem outsideCityExcluded (activity : BloodActivity) :
    appliesToActivity false activity = false := rfl

example : appliesToActivity true .supervision = true := by decide
example : appliesToActivity true .other = false := by decide

/- 原文
第十二条　血站应当开展献血宣传工作，通过设立开放日等活动，普及血液采集、储存、分离、检验和供应等知识，引导社会公众积极参加无偿献血。
-/

/- 血站宣传义务。宣传包含知识普及和引导自愿献血，开放日仅为活动示例 -/
def outreachDutyMet (providesEducation encouragesUnpaidDonation : Bool) : Bool :=
  providesEducation && encouragesUnpaidDonation

theorem educationAloneInsufficient : outreachDutyMet true false = false := by decide

example : outreachDutyMet true true = true := by decide
example : outreachDutyMet false true = false := by decide

/- 原文
第十六条　血站应当向社会公开采血点服务时间、地址、联系方式、投诉举报受理方式及其程序，每月公布采血量、供血量、免交临床用血费用数额等信息。
对组织献血人数较多的单位，血站可以提供预约上门采血服务。
-/

/- 公开义务。公开采血点时间、地址、联系方式及投诉举报受理方式和程序，并每月发布采血量、供血量及免交费用数额等信息 -/
def stationDisclosureMet (hours address contact complaintChannel complaintProcedure
    collectionVolume supplyVolume waivedFees : Bool) : Bool :=
  hours && address && contact && complaintChannel && complaintProcedure &&
    collectionVolume && supplyVolume && waivedFees

theorem complaintProcedureRequired (h a c k x y z : Bool) :
    stationDisclosureMet h a c k false x y z = false := by
  simp [stationDisclosureMet]

example : stationDisclosureMet true true true true true true true true = true := by decide
example : stationDisclosureMet true true true true true true true false = false := by decide

/- 原文
第三十二条　违反本条例第十八条第二款规定，擅自阻止流动采血车停靠，干扰和妨碍流动采血车正常工作，构成违反治安管理行为的，由公安机关依法予以处罚。
-/

/- 违法责任。擅自阻止停靠并干扰妨碍正常工作且构成治安管理违法时，由公安机关依法处罚 -/
def policePenaltyTriggered (unauthorizedObstruction interferesWithWork publicOrderOffense : Bool) : Bool :=
  unauthorizedObstruction && interferesWithWork && publicOrderOffense

theorem publicOrderOffenseRequired (a b : Bool) :
    policePenaltyTriggered a b false = false := by simp [policePenaltyTriggered]

example : policePenaltyTriggered true true true = true := by decide
example : policePenaltyTriggered true false true = false := by decide

/- 原文
第三十四条　外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民在本市无偿献血以及捐献造血干细胞的，享受同等待遇。
-/

/- 同等待遇。列举身份人员在本市无偿捐献时享受同等待遇 -/
inductive ListedDonor where
  | foreignCitizen | overseasChinese | hongKong | macao | taiwan | other

inductive DonationKind where
  | unpaidBlood | stemCells | other

def receivesEqualTreatment (inCity : Bool) (person : ListedDonor) (donation : DonationKind) : Bool :=
  inCity && (match person with | .other => false | _ => true) &&
    (match donation with | .other => false | _ => true)

theorem localDonationRequired (person : ListedDonor) (donation : DonationKind) :
    receivesEqualTreatment false person donation = false := rfl

example : receivesEqualTreatment true .taiwan .unpaidBlood = true := by decide
example : receivesEqualTreatment true .foreignCitizen .other = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市献血条例».Extra2

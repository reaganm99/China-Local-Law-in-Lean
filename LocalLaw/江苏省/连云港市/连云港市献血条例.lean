import Std

/- 《连云港市献血条例》
连云港市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市献血条例»

/- 原文
第八条　市、县（区）人民政府应当根据本行政区域医疗水平、临床用血需求、人口数量和结构等情况，制定和下达年度献血计划，动员和组织公民献血，并加强监督考核，对年度献血计划完成情况进行通报。
-/

/- 市、县（区）人民政府年度献血计划管理。市、县（区）人民政府既应制定和下达年度计划，又应动员组织献血、监督考核并通报计划完成情况。 -/
def annualPlanDutiesComplete (formulated issued mobilizedAndOrganized supervisedAndAssessed
    completionAnnounced : Bool) : Bool :=
  formulated && issued && mobilizedAndOrganized && supervisedAndAssessed && completionAnnounced

theorem omitting_notice_leaves_plan_duties_incomplete :
    annualPlanDutiesComplete true true true true false = false := rfl

example : annualPlanDutiesComplete true true true true true = true := rfl
example : annualPlanDutiesComplete true false true true true = false := rfl

/- 原文
第三十一条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，可以凭相关证件免费游览政府投资主办的公园、旅游风景区等场所，到政府举办的医疗机构就诊免交普通门诊诊察费，免费乘坐城市公共交通工具。
民政部门、红十字会和慈善总会应当根据相关规定，对在本市献血的献血者、造血干细胞的捐献者、无偿献血服务的志愿者因病致贫的，开展关爱和救助活动。
-/

/- 获奖个人持证免费游览。在本省获得本条列举奖项的个人，凭相关证件可以免费游览政府投资主办的公园、旅游风景区等场所。 -/
inductive RecognizedDonationAward where
  | nationalDonationContribution | stemCellDonation | lifetimeVolunteerService | other
  deriving DecidableEq

def eligibleForFreeAdmission (award : RecognizedDonationAward)
    (awardedInProvince hasCredential governmentInvestedAndRunVenue : Bool) : Bool :=
  decide (award ≠ .other) && awardedInProvince && hasCredential && governmentInvestedAndRunVenue

theorem out_of_province_award_does_not_qualify_for_free_admission
    (award : RecognizedDonationAward) :
    eligibleForFreeAdmission award false true true = false := by
  cases award <;> rfl

example : eligibleForFreeAdmission .nationalDonationContribution true true true = true := rfl
example : eligibleForFreeAdmission .stemCellDonation true false true = false := rfl
example : eligibleForFreeAdmission .lifetimeVolunteerService true true false = false := rfl
example : eligibleForFreeAdmission .other true true true = false := rfl

end LocalLaw.«江苏省».«连云港市».«连云港市献血条例»


/- 《连云港市献血条例》
连云港市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市献血条例».Extra7

/- 原文
第七条　本市加强与其他城市的献血工作合作，推动信息互联互通和血液互调互补，强化在献血宣传动员、血液质量管理、输血医学研究、血液应急保障等方面的协同。
-/

/- 城市间宣传动员协作。本市与其他城市合作时加强献血宣传动员方面的协同。 -/
def jointPublicity (intercityCooperation coordinatedPublicity : Bool) : Bool :=
  intercityCooperation && coordinatedPublicity

theorem jointPublicityRequiresCooperation {intercityCooperation coordinatedPublicity : Bool}
    (h : jointPublicity intercityCooperation coordinatedPublicity = true) :
    intercityCooperation = true ∧ coordinatedPublicity = true := by
  cases intercityCooperation <;> cases coordinatedPublicity <;> simp_all [jointPublicity]
example : jointPublicity true true = true := by decide
example : jointPublicity false true = false := by decide

/- 原文
第十条　公民直接到市红十字中心血站（以下简称血站）及其设置的采血点或者流动采血车献血，其献血量可以计入所在单位或者村（居）民委员年度献血计划的完成数内。
-/

/- 年度计划计入资格。公民直接在血站、血站设立的采血点或流动采血车献血，献血量可以计入所在单位或村居民委员会年度计划完成数。 -/
inductive DirectDonationSite where
  | bloodStation | stationCollectionPoint | stationMobileVehicle | other

inductive AnnualPlanOwner where
  | affiliatedEmployer | affiliatedVillageCommittee | affiliatedResidentsCommittee | other

def annualPlanCreditAvailable (site : DirectDonationSite) (owner : AnnualPlanOwner) : Bool :=
  match site, owner with
  | .other, _ | _, .other => false
  | _, _ => true

theorem mobileSiteCountsForAffiliatedBodies :
    annualPlanCreditAvailable .stationMobileVehicle .affiliatedEmployer = true ∧
    annualPlanCreditAvailable .stationMobileVehicle .affiliatedVillageCommittee = true ∧
    annualPlanCreditAvailable .stationMobileVehicle .affiliatedResidentsCommittee = true := by decide
example : annualPlanCreditAvailable .bloodStation .affiliatedEmployer = true := by decide
example : annualPlanCreditAvailable .other .affiliatedEmployer = false := by decide

/- 原文
第十一条　血站应当向献血者颁发国务院卫生健康部门制作的纸质或者电子《无偿献血证》，并可以发放献血纪念品或者给予适当补贴。
-/

/- 证件颁发和可选纪念品或补贴。血站应向献血者颁发国务院卫生健康部门制作的纸质或电子无偿献血证，可以另发纪念品或给予适当补贴。 -/
def certificateDutyMet (departmentPaper departmentElectronic : Bool) : Bool :=
  departmentPaper || departmentElectronic

def optionalRecognitionGiven (souvenir appropriateSubsidy : Bool) : Bool :=
  souvenir || appropriateSubsidy

theorem optionalRecognitionDoesNotReplaceCertificate {souvenir appropriateSubsidy : Bool}
    (_ : optionalRecognitionGiven souvenir appropriateSubsidy = true) :
    certificateDutyMet false false = false := by decide
example : certificateDutyMet false true = true := by decide
example : certificateDutyMet false false = false := by decide

/- 原文
第二十一条　血站应当向社会公开采血点服务时间、地址、联系方式、投诉举报受理方式及其程序，每月公布采血量、供血量、免交临床用血费用数额等信息。
-/

/- 血站对社会的信息公开。血站应公开采血点服务时间、地址、联系方式、投诉举报受理方式及程序，并且每月公布原文列出的三项统计。 -/
structure PublicDisclosures where
  hours : Bool
  address : Bool
  contact : Bool
  complaintChannel : Bool
  complaintProcedure : Bool
  monthlyCollectionTotal : Bool
  monthlySupplyTotal : Bool
  monthlyWaivedFees : Bool

def listedDisclosuresComplete (disclosures : PublicDisclosures) : Bool :=
  disclosures.hours && disclosures.address && disclosures.contact &&
    disclosures.complaintChannel && disclosures.complaintProcedure &&
    disclosures.monthlyCollectionTotal && disclosures.monthlySupplyTotal &&
    disclosures.monthlyWaivedFees

theorem requiredDisclosuresIncludeComplaintProcedure {disclosures : PublicDisclosures}
    (h : listedDisclosuresComplete disclosures = true) :
    disclosures.complaintProcedure = true ∧ disclosures.monthlyWaivedFees = true := by
  simp [listedDisclosuresComplete] at h
  exact ⟨h.1.1.1.2, h.2⟩
example : listedDisclosuresComplete ⟨true,true,true,true,true,true,true,true⟩ = true := by decide
example : listedDisclosuresComplete ⟨true,true,true,true,false,true,true,true⟩ = false := by decide

/- 原文
第二十六条　无偿献血的血液必须用于临床，不得买卖。血站、医疗机构不得将无偿献血的血液出售给单采血浆站或者血液制品生产单位。
医疗机构不得接受单采血浆站或者血液制品生产单位提供的血液及其成分。
-/

/- 无偿献血血液不得买卖。无偿献血血液买卖受禁止，包括血站或医疗机构向两种明列机构出售。 -/
inductive BloodTransaction where
  | purchase | sale | other

def prohibitedBloodTransaction (unpaidDonation : Bool) (transaction : BloodTransaction) : Bool :=
  match transaction with
  | .purchase | .sale => unpaidDonation
  | .other => false

theorem unpaidBloodSalesAreProhibited :
    prohibitedBloodTransaction true .sale = true ∧
    prohibitedBloodTransaction true .purchase = true := by decide
example : prohibitedBloodTransaction true .purchase = true := by decide
example : prohibitedBloodTransaction true .other = false := by decide

/- 原文
第二十七条　医疗临床用血除按照国家统一制定的收费标准收取血液采集、储存、分离、检验等费用外，不得收取其他任何费用。
-/

/- 医疗临床用血收费限制。医疗临床用血仅可按国家统一收费标准收取规定的费用，其他费用不得收取。 -/
def clinicalBloodFeeCollectible (coveredByNationalSchedule compliesWithAmount : Bool) : Bool :=
  coveredByNationalSchedule && compliesWithAmount

theorem uncoveredFeeCannotBeCollected (compliesWithAmount : Bool) :
    clinicalBloodFeeCollectible false compliesWithAmount = false := by cases compliesWithAmount <;> decide
example : clinicalBloodFeeCollectible true true = true := by decide
example : clinicalBloodFeeCollectible true false = false := by decide

/- 原文
第二十九条　符合下列情形之一的，由市、县（区）人民政府和红十字会按照有关规定给予表彰、奖励：
（一）无偿献血量累计一千毫升以上或者捐献造血干细胞的个人；
（二）超额完成年度献血计划的单位；
（三）在献血宣传、教育、组织、动员工作中成绩显著的单位和个人；
（四）在采供血、医疗临床用血工作中成绩显著的单位和个人；
（五）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
（六）对献血事业捐赠或者做出特殊贡献的单位和个人；
（七）其他对献血事业做出突出贡献的单位和个人。
-/

/- 表彰奖励的部分行政和公益事由。建模单位超额完成年度计划、宣传教育组织动员成绩显著、捐赠或特殊贡献和其他突出贡献。由有关市县区政府和红十字会按规定表彰奖励。 -/
def modeledAwardGround (organization aboveAnnualPlan outstandingOutreach donation
    specialContribution otherOutstandingContribution : Bool) : Bool :=
  (organization && aboveAnnualPlan) || outstandingOutreach || donation ||
    specialContribution || otherOutstandingContribution

theorem planGroundRequiresAnOrganization (organization : Bool) :
    modeledAwardGround organization true false false false false = organization := by
  cases organization <;> decide
example : modeledAwardGround true true false false false false = true := by decide
example : modeledAwardGround false true false false false false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市献血条例».Extra7
